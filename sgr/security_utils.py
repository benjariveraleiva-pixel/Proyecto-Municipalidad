"""
Utilidades de Seguridad Institucional y Cumplimiento Legal SGR
Ilustre Municipalidad de La Serena

Marco Legal de Referencia:
- Ley N° 19.628 y Ley N° 21.719 / Ley N° 21.855 (Protección de Datos Personales y Derechos ARCOPB)
- Ley N° 21.663 (Ley Marco de Ciberseguridad - ANCI / CSIRT Nacional)
- Ley N° 21.180 y Decreto Supremo N° 7/2023 (Transformación Digital y Norma Técnica de Seguridad)
- Ley N° 21.459 (Delitos Informáticos)
"""

import hashlib
import os
import re
import uuid
from django.core.cache import cache
from django.core.exceptions import ValidationError


MAGIC_BYTES_MAP = {
    '.pdf': (b'%PDF-',),
    '.jpg': (b'\xff\xd8\xff',),
    '.jpeg': (b'\xff\xd8\xff',),
    '.png': (b'\x89PNG\r\n\x1a\n',),
    '.docx': (b'PK\x03\x04', b'PK\x05\x06'),
    '.xlsx': (b'PK\x03\x04', b'PK\x05\x06'),
    '.doc': (b'\xd0\xcf\x11\xe0\xa1\xb1\x1a\xe1',),
    '.xls': (b'\xd0\xcf\x11\xe0\xa1\xb1\x1a\xe1',),
}

EXTENSIONES_EVIDENCIA = ('.jpg', '.jpeg', '.png', '.pdf', '.doc', '.docx', '.xls', '.xlsx')
EXTENSIONES_PDF = ('.pdf',)


def obtener_ip_cliente(request):
    """Obtiene la dirección IP real del cliente (compatible con proxy inverso Nginx)."""
    if not request:
        return None
    x_forwarded = request.META.get('HTTP_X_FORWARDED_FOR', '').strip()
    if x_forwarded:
        ip = x_forwarded.split(',')[0].strip()
    else:
        ip = (request.META.get('REMOTE_ADDR') or '').strip()
    if not ip:
        return None
    return ip[:45]


def obtener_user_agent(request):
    """Obtiene el User-Agent del navegador truncado de forma segura."""
    if not request:
        return ''
    return (request.META.get('HTTP_USER_AGENT') or '')[:255]


def registrar_evento_auditoria(request, modulo, accion, detalle, usuario=None, nivel='INFO'):
    """
    Registra un evento forense inmutable en BitacoraAuditoria incluyendo IP de origen,
    User-Agent y nivel de severidad (Ley N° 21.663 / Ley N° 21.459).
    """
    from .models import BitacoraAuditoria

    if usuario is None and request is not None and getattr(request, 'user', None) and request.user.is_authenticated:
        usuario = getattr(request.user, 'funcionario', None)

    return BitacoraAuditoria.objects.create(
        usuario=usuario,
        modulo=modulo[:80],
        accion=accion[:120],
        detalle=detalle,
        ip_origen=obtener_ip_cliente(request),
        user_agent=obtener_user_agent(request),
        nivel=nivel,
    )


MAX_INTENTOS_IP = 10
VENTANA_BLOQUEO_IP_SEG = 900  # 15 minutos


def ip_esta_bloqueada(ip):
    if not ip:
        return False
    return bool(cache.get(f'sgr_ip_lock:{ip}'))


def registrar_fallo_ip(ip):
    if not ip:
        return False
    key_cnt = f'sgr_ip_fail:{ip}'
    key_lock = f'sgr_ip_lock:{ip}'
    actual = cache.get(key_cnt, 0) + 1
    cache.set(key_cnt, actual, VENTANA_BLOQUEO_IP_SEG)
    if actual >= MAX_INTENTOS_IP:
        cache.set(key_lock, True, VENTANA_BLOQUEO_IP_SEG)
        return True
    return False


def limpiar_fallos_ip(ip):
    if not ip:
        return
    cache.delete(f'sgr_ip_fail:{ip}')
    cache.delete(f'sgr_ip_lock:{ip}')


CLAVES_PROHIBIDAS = {
    'muni2026', 'municipalidad', 'laserena2026', '12345678', '1234567890',
    'password123', 'admin12345', 'qwerty1234', 'sgr2026!'
}


def validar_fortaleza_clave(clave):
    errores = []
    if not clave or len(clave) < 10:
        errores.append("Debe tener al menos 10 caracteres.")
    if not re.search(r'[A-ZÁÉÍÓÚÑ]', clave or ''):
        errores.append("Debe incluir al menos una letra mayúscula.")
    if not re.search(r'[a-záéíóúñ]', clave or ''):
        errores.append("Debe incluir al menos una letra minúscula.")
    if not re.search(r'\d', clave or ''):
        errores.append("Debe incluir al menos un número.")
    if not re.search(r'[^A-Za-z0-9ÁÉÍÓÚáéíóúÑñ\s]', clave or ''):
        errores.append("Debe incluir al menos un símbolo especial (ej: ! @ # $ % * _ -).")
    if (clave or '').strip().lower() in CLAVES_PROHIBIDAS:
        errores.append("No puede utilizar una contraseña genérica o de demostración.")
    return errores


def calcular_sha256_archivo(file_obj):
    if not file_obj:
        return ''
    hasher = hashlib.sha256()
    pos = None
    try:
        pos = file_obj.tell()
    except Exception:
        pos = None

    try:
        if hasattr(file_obj, 'seek'):
            file_obj.seek(0)
        if hasattr(file_obj, 'chunks'):
            for chunk in file_obj.chunks():
                hasher.update(chunk)
        else:
            while True:
                bloque = file_obj.read(65536)
                if not bloque:
                    break
                hasher.update(bloque)
        return hasher.hexdigest()
    except Exception:
        return ''
    finally:
        if pos is not None and hasattr(file_obj, 'seek'):
            try:
                file_obj.seek(pos)
            except Exception:
                pass


def verificar_integridad_campo_archivo(file_field, hash_guardado):
    if not file_field or not getattr(file_field, 'name', ''):
        return {'estado': 'ARCHIVO_FALTANTE', 'coincide': False, 'hash_actual': '', 'hash_guardado': hash_guardado or ''}

    try:
        ruta = file_field.path
    except Exception:
        ruta = None

    if not ruta or not os.path.isfile(ruta):
        return {'estado': 'ARCHIVO_FALTANTE', 'coincide': False, 'hash_actual': '', 'hash_guardado': hash_guardado or ''}

    hasher = hashlib.sha256()
    with open(ruta, 'rb') as fh:
        for bloque in iter(lambda: fh.read(65536), b''):
            hasher.update(bloque)
    hash_actual = hasher.hexdigest()

    if not hash_guardado:
        return {'estado': 'SIN_HASH', 'coincide': True, 'hash_actual': hash_actual, 'hash_guardado': ''}

    coincide = (hash_actual.lower() == hash_guardado.lower())
    return {
        'estado': 'INTEGRO' if coincide else 'ALTERADO',
        'coincide': coincide,
        'hash_actual': hash_actual,
        'hash_guardado': hash_guardado,
    }


def validar_archivo_seguro(archivo, extensiones_permitidas=EXTENSIONES_EVIDENCIA, max_mb=15):
    if not archivo:
        return archivo

    nombre_orig = getattr(archivo, 'name', '') or ''
    ext = os.path.splitext(nombre_orig)[1].lower()
    if ext not in extensiones_permitidas:
        lista_str = ', '.join(e.upper().lstrip('.') for e in extensiones_permitidas)
        raise ValidationError(f"Formato no permitido ({ext or 'sin extensión'}). Solo se aceptan: {lista_str}.")

    tamano = getattr(archivo, 'size', 0)
    if tamano <= 0:
        raise ValidationError("El archivo seleccionado está vacío (0 bytes) y no es válido.")

    max_bytes = max_mb * 1024 * 1024
    if tamano > max_bytes:
        raise ValidationError(f"El archivo supera el límite máximo permitido de {max_mb} MB.")

    firmas = MAGIC_BYTES_MAP.get(ext)
    if firmas:
        pos = None
        try:
            pos = archivo.tell()
            archivo.seek(0)
            cabecera = archivo.read(16)
        except Exception:
            cabecera = b''
        finally:
            if pos is not None:
                try:
                    archivo.seek(pos)
                except Exception:
                    pass
        if not cabecera or not any(cabecera.startswith(f) for f in firmas):
            raise ValidationError(
                f"El contenido binario del archivo no corresponde a un documento {ext.upper().lstrip('.')} legítimo."
            )

    return archivo


def sanitizar_nombre_archivo_uuid(file_field, prefijo='doc'):
    if not file_field or not getattr(file_field, 'name', ''):
        return
    base = os.path.basename(file_field.name)
    if re.match(rf'^{re.escape(prefijo)}_[0-9a-f]{{32}}\.[a-z0-9]+$', base):
        return
    ext = os.path.splitext(base)[1].lower()
    if not re.match(r'^\.[a-z0-9]{2,5}$', ext):
        ext = '.bin'
    file_field.name = f"{prefijo}_{uuid.uuid4().hex}{ext}"


def sanear_celda_csv(valor):
    if valor is None:
        return ''
    texto = str(valor)
    if texto and texto[0] in ('=', '+', '-', '@', '\t', '\r'):
        return "'" + texto
    return texto


def sanear_fila_csv(fila):
    return [sanear_celda_csv(celda) for celda in fila]
