"""
Motor de Correos Institucionales HTML del SGR — Ilustre Municipalidad de La Serena.
Envía todos los correos del sistema en formato limpio multipart/alternative
(texto plano + HTML/CSS puro con la identidad visual exacta de la página web SGR),
sin imágenes incrustadas ni archivos adjuntos que generen chips o iconos de descarga en Gmail.
"""

import re
import smtplib
from email.message import EmailMessage

from decouple import config
from django.template.loader import render_to_string
from django.utils import timezone


TEMAS_CORREO = {
    'activacion': {
        'topbar_pill': 'Activación de Cuenta',
        'etiqueta': 'Alta de Funcionario',
        'card_accent': '#A51C30',
        'banner_bg': '#FFF5F6',
        'banner_border': '#F1D0D5',
        'banner_accent': '#A51C30',
        'banner_text': '#4A0810',
        'banner_titulo': 'Bienvenido/a al SGR',
    },
    'recuperacion': {
        'topbar_pill': 'Seguridad de Acceso',
        'etiqueta': 'Recuperación de Contraseña',
        'card_accent': '#A51C30',
        'banner_bg': '#EFF6FF',
        'banner_border': '#BFDBFE',
        'banner_accent': '#1D4ED8',
        'banner_text': '#1E3A8A',
        'banner_titulo': 'Restablecimiento de Clave',
    },
    'mfa': {
        'topbar_pill': 'Doble Factor (MFA)',
        'etiqueta': 'Verificación en Dos Pasos',
        'card_accent': '#D97706',
        'banner_bg': '#FFFBEB',
        'banner_border': '#FDE68A',
        'banner_accent': '#B45309',
        'banner_text': '#78350F',
        'banner_titulo': 'Control de Acceso (Ley N° 21.663)',
    },
    'alerta': {
        'topbar_pill': 'Alerta de Seguridad',
        'etiqueta': 'Ciberseguridad ANCI',
        'card_accent': '#DC2626',
        'banner_bg': '#FEF2F2',
        'banner_border': '#FECACA',
        'banner_accent': '#DC2626',
        'banner_text': '#7F1D1D',
        'banner_titulo': 'Aviso Preventivo de Seguridad',
    },
    'exito': {
        'topbar_pill': 'Confirmación',
        'etiqueta': 'Operación Exitosa',
        'card_accent': '#15803D',
        'banner_bg': '#F0FDF4',
        'banner_border': '#BBF7D0',
        'banner_accent': '#15803D',
        'banner_text': '#14532D',
        'banner_titulo': 'Actualización Confirmada',
    },
    'info': {
        'topbar_pill': 'Notificación SGR',
        'etiqueta': 'Comunicación Oficial',
        'card_accent': '#A51C30',
        'banner_bg': '#FFF5F6',
        'banner_border': '#F1D0D5',
        'banner_accent': '#6B0F1A',
        'banner_text': '#334155',
        'banner_titulo': 'Información Institucional',
    },
}


def _detectar_tipo_automatico(asunto, cuerpo):
    texto = f"{asunto} {cuerpo}".lower()
    if any(k in texto for k in ('alerta', 'bloquead', 'fuerza bruta', 'incidente', 'anomal', 'crític', 'critic', 'sospech')):
        return 'alerta'
    if any(k in texto for k in ('mfa', 'dos pasos', '2fa')):
        return 'mfa'
    if any(k in texto for k in ('recuperación', 'recuperacion', 'restablecer')):
        return 'recuperacion'
    if any(k in texto for k in ('activación', 'activacion', 'temporal de un solo uso', 'se ha creado su cuenta')):
        return 'activacion'
    if any(k in texto for k in ('confirmación', 'confirmacion', 'actualizada exitosamente', 'activada con éxito')):
        return 'exito'
    return 'info'


def _parsear_cuerpo_inteligente(asunto, cuerpo, tiene_codigo_externo=False):
    """
    Extrae saludo, código de 6 dígitos, vigencia y pares clave-valor sin duplicar líneas
    cuando esos datos ya se presentan en la tarjeta de código o en la tabla de detalles.
    """
    lineas_raw = [ln.strip() for ln in (cuerpo or '').splitlines()]
    saludo = ''
    codigo_destacado = ''
    vigencia_codigo = ''
    detalles = []
    parrafos = []

    firmas_omitir = (
        'coordinación de delegaciones',
        'ilustre municipalidad de la serena',
    )

    for ln in lineas_raw:
        if not ln:
            continue
        low = ln.lower()

        if not saludo and low.startswith('hola '):
            saludo = ln
            continue

        if any(low == f or low.startswith(f + ' ') for f in firmas_omitir):
            continue

        m_cod = re.search(r'(?:c[oó]digo[^:]*:\s*)(\d{6})\b', ln, re.IGNORECASE)
        if m_cod:
            if not codigo_destacado:
                codigo_destacado = m_cod.group(1)
            continue

        m_kv = re.match(
            r'^(Usuario|Contrase[ñn]a temporal[^:]*|Clave temporal[^:]*|Direcci[oó]n IP[^:]*|IP[^:]*|Delegaci[oó]n|Cargo|Cuenta|Fecha[^:]*)\s*:\s*(.+)$',
            ln,
            re.IGNORECASE,
        )
        if m_kv:
            etq = m_kv.group(1).strip()
            val = m_kv.group(2).strip()
            es_mono = any(k in etq.lower() for k in ('usuario', 'contrase', 'clave', 'ip', 'cuenta'))
            detalles.append({'etiqueta': etq, 'valor': val, 'mono': es_mono})
            continue

        m_vig = re.search(r'(expira en \d+\s*minutos?|vigencia de \d+\s*minutos?)', ln, re.IGNORECASE)
        if m_vig:
            m_mins = re.search(r'\d+\s*minutos?', m_vig.group(1), re.IGNORECASE)
            if not vigencia_codigo and m_mins:
                duracion = m_mins.group(0).lower()
                vigencia_codigo = f"Válido por {duracion} · Uso único"
            if tiene_codigo_externo or codigo_destacado:
                continue

        parrafos.append(ln)

    return saludo, parrafos, codigo_destacado, vigencia_codigo, detalles


def renderizar_correo_institucional_html(
    asunto,
    cuerpo,
    tipo=None,
    titulo=None,
    saludo=None,
    resumen_banner=None,
    codigo_destacado=None,
    etiqueta_codigo=None,
    vigencia_codigo=None,
    detalles=None,
    titulo_detalles=None,
    boton_texto=None,
    boton_url=None,
    nota_seguridad=None,
):
    tipo_final = tipo if tipo in TEMAS_CORREO else _detectar_tipo_automatico(asunto, cuerpo)
    tema = TEMAS_CORREO[tipo_final]

    s_auto, p_auto, c_auto, v_auto, d_auto = _parsear_cuerpo_inteligente(
        asunto, cuerpo, tiene_codigo_externo=bool(codigo_destacado)
    )

    url_base = config('SGR_BASE_URL', default='https://sgr-muni-ls.duckdns.org').rstrip('/')
    url_login = f"{url_base}/login/"
    url_privacidad = f"{url_base}/seguridad/politica-privacidad/"

    titulo_limpio = titulo or asunto.split('|')[0].strip() or 'Notificación del Sistema SGR'
    saludo_final = saludo if saludo is not None else s_auto
    codigo_final = codigo_destacado if codigo_destacado is not None else c_auto
    vigencia_final = vigencia_codigo if vigencia_codigo is not None else v_auto
    detalles_final = detalles if detalles is not None else d_auto

    if not nota_seguridad:
        if tipo_final in ('mfa', 'recuperacion', 'alerta'):
            nota_seguridad = (
                "Si usted no realizó esta acción o detecta actividad inusual en su cuenta institucional, "
                "cambie su contraseña de inmediato y comuníquese con la Coordinación de Delegaciones."
            )
        else:
            nota_seguridad = (
                "Nunca comparta sus contraseñas ni códigos temporales. Ningún funcionario le solicitará "
                "sus credenciales por teléfono o mensajería externa."
            )

    if resumen_banner is None:
        if tipo_final == 'alerta':
            resumen_banner = "Se activó una medida automática de protección en su cuenta institucional."
        elif tipo_final == 'mfa':
            resumen_banner = "Ingrese el código de verificación en la pantalla del SGR para autorizar su acceso."
        elif tipo_final == 'activacion':
            resumen_banner = "Su cuenta institucional fue creada. Use su credencial temporal en su primer ingreso para definir su clave definitiva."
        elif tipo_final == 'exito':
            resumen_banner = "Los cambios de seguridad de su cuenta se aplicaron correctamente."
        else:
            resumen_banner = ''

    fecha_envio = timezone.localtime(timezone.now()).strftime('%d/%m/%Y %H:%M hrs')
    preheader = f"{titulo_limpio} — {resumen_banner or (p_auto[0] if p_auto else 'Ilustre Municipalidad de La Serena')}"

    contexto = {
        'asunto': asunto,
        'preheader': preheader[:140],
        'tema': tema,
        'titulo': titulo_limpio,
        'saludo': saludo_final,
        'resumen_banner': resumen_banner,
        'parrafos': p_auto,
        'codigo_destacado': codigo_final,
        'etiqueta_codigo': etiqueta_codigo or (
            'Código MFA de Doble Factor' if tipo_final == 'mfa' else 'Código de Verificación de Un Solo Uso'
        ),
        'vigencia_codigo': vigencia_final,
        'detalles': detalles_final,
        'titulo_detalles': titulo_detalles or (
            'Credenciales de Primer Acceso' if tipo_final == 'activacion' else 'Detalles del Evento'
        ),
        'boton_texto': boton_texto or 'Ingresar a la Plataforma SGR',
        'boton_url': boton_url if boton_url is not None else url_login,
        'nota_seguridad': nota_seguridad,
        'fecha_envio': fecha_envio,
        'url_plataforma': url_base,
        'url_privacidad': url_privacidad,
    }

    return render_to_string('emails/correo_institucional.html', contexto)


def construir_mensaje_mime(remitente, destinatario, asunto, cuerpo, html_content):
    """
    Construye un correo estrictamente multipart/alternative (text/plain + text/html)
    con CERO archivos adjuntos y CERO recursos CID.
    """
    from_header = f"SGR Municipalidad de La Serena <{remitente}>" if remitente else "SGR Municipalidad de La Serena"

    msg = EmailMessage()
    msg['Subject'] = asunto
    msg['From'] = from_header
    msg['To'] = destinatario
    msg.set_content(cuerpo, charset='utf-8')
    msg.add_alternative(html_content, subtype='html', charset='utf-8')
    return msg


def enviar_correo_institucional_html(destinatario, asunto, cuerpo, **kwargs):
    """
    Envía el correo institucional HTML puro por SMTP TLS (puerto 587).
    Funciona de forma idéntica en WAMP local y en producción AWS.
    """
    remitente = config('EMAIL_HOST_USER', default='').strip()
    clave = config('EMAIL_HOST_PASSWORD', default='').strip()
    smtp_host = config('EMAIL_HOST', default='smtp.gmail.com').strip()
    smtp_port = config('EMAIL_PORT', default=587, cast=int)

    if not remitente or not clave:
        raise ValueError("Faltan las variables EMAIL_HOST_USER o EMAIL_HOST_PASSWORD en el archivo .env.")

    html_content = renderizar_correo_institucional_html(asunto, cuerpo, **kwargs)
    msg = construir_mensaje_mime(remitente, destinatario, asunto, cuerpo, html_content)

    with smtplib.SMTP(smtp_host, smtp_port, timeout=20) as server:
        server.ehlo()
        server.starttls()
        server.ehlo()
        server.login(remitente, clave)
        server.send_message(msg)
