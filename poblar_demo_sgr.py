# -*- coding: utf-8 -*-
"""
Script de carga de datos ficticios de demostracion para el SGR
Ilustre Municipalidad de La Serena (Proyecto Integrado)

Uso (dentro de la carpeta Proyecto-Municipalidad con el venv activado):
    python poblar_demo_sgr.py

Requisitos previos:
- Base de datos limpia conservando unicamente el superusuario 'admin_sgr'.
- Migraciones 0001 a 0008 aplicadas (python manage.py migrate).
"""

import io
import os
import sys
from datetime import date, datetime, timedelta
from decimal import Decimal

import django

# Configurar entorno Django
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
if BASE_DIR not in sys.path:
    sys.path.insert(0, BASE_DIR)
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "config.settings")
django.setup()

from django.contrib.auth.models import User
from django.core.files.base import ContentFile
from django.utils import timezone
from PIL import Image, ImageDraw

from sgr.models import (
    Actividad,
    AsignacionMeta,
    BitacoraAuditoria,
    Cargo,
    Delegacion,
    Evidencia,
    Funcionario,
    GestionSocial,
    HistorialTubo,
    Hito,
    JuntaVecinos,
    Meta,
    ParticipacionJunta,
    Rol,
    SubtipoAtencion,
    Territorio,
    TipoAtencion,
    Trimestre,
    TuboCarta,
    Vecino,
)

CLAVE_DEMO = "SgrMuni2026!"


# ==============================================================================
# UTILIDADES: RUT VALIDO (MOD 11), PNG REAL Y PDF REAL (PARA SHA-256 EN VIVO)
# ==============================================================================

def rut_chileno(numero: int) -> str:
    s = str(numero)
    factores = [2, 3, 4, 5, 6, 7]
    suma = sum(int(d) * factores[i % 6] for i, d in enumerate(reversed(s)))
    resto = 11 - (suma % 11)
    dv = "0" if resto == 11 else ("K" if resto == 10 else str(resto))
    cuerpo = f"{numero:,}".replace(",", ".")
    return f"{cuerpo}-{dv}"


def crear_png_evidencia(codigo: str, etapa: str, territorio: str, titulo: str, detalle: str) -> ContentFile:
    img = Image.new("RGB", (820, 480), color=(250, 246, 247))
    draw = ImageDraw.Draw(img)
    color_hdr = (140, 20, 35) if etapa == "PROBLEMA" else (21, 128, 61)
    draw.rectangle([0, 0, 820, 88], fill=color_hdr)
    draw.rectangle([24, 112, 796, 448], fill=(255, 255, 255), outline=color_hdr, width=3)

    etiqueta = "EVIDENCIA DEL PROBLEMA (ANTES)" if etapa == "PROBLEMA" else "EVIDENCIA DE TERMINO (DESPUES)"
    draw.text((28, 18), "ILUSTRE MUNICIPALIDAD DE LA SERENA - SGR", fill=(255, 255, 255))
    draw.text((28, 50), f"REGISTRO FOTOGRAFICO DE TERRENO | {etiqueta}", fill=(253, 230, 138))

    draw.text((46, 138), f"Actividad: {codigo}  |  Territorio: {territorio}", fill=(92, 11, 22))
    draw.text((46, 174), f"Asunto: {titulo[:74]}", fill=(30, 41, 59))
    draw.line([(46, 206), (770, 206)], fill=(203, 213, 225), width=2)

    texto_limpio = detalle.replace("\n", " ")
    y = 228
    for i in range(0, min(len(texto_limpio), 280), 70):
        draw.text((46, y), texto_limpio[i : i + 70], fill=(51, 65, 85))
        y += 28

    draw.text((46, 392), "Verificacion digital: Sello criptografico SHA-256 calculado al subir archivo.", fill=(100, 116, 139))
    draw.text((46, 416), "Imagen ficticia generada para demostracion academica - Ley N 21.180 / DS N 7", fill=(148, 163, 184))

    buf = io.BytesIO()
    img.save(buf, format="PNG")
    return ContentFile(buf.getvalue(), name=f"evidencia_{etapa.lower()}.png")


def crear_pdf_oficio(numero_carta: str, fecha_str: str, delegacion: str, remitente: str, destinatario: str, asunto: str, cuerpo: str) -> ContentFile:
    mapa = {
        "á": "\\341", "é": "\\351", "í": "\\355", "ó": "\\363", "ú": "\\372",
        "Á": "\\301", "É": "\\311", "Í": "\\315", "Ó": "\\323", "Ú": "\\332",
        "ñ": "\\361", "Ñ": "\\321", "°": "\\260", "¿": "\\277", "¡": "\\241",
        "ü": "\\374", "Ü": "\\334",
    }

    def esc(txt: str) -> str:
        res = []
        for ch in txt:
            if ch in ("\\", "(", ")"):
                res.append("\\" + ch)
            elif ch in mapa:
                res.append(mapa[ch])
            elif 32 <= ord(ch) < 127:
                res.append(ch)
            else:
                res.append(" ")
        return "".join(res)

    lineas_cuerpo = []
    palabras = cuerpo.split()
    linea_actual = ""
    for p in palabras:
        if len(linea_actual) + len(p) + 1 <= 78:
            linea_actual = f"{linea_actual} {p}".strip()
        else:
            lineas_cuerpo.append(linea_actual)
            linea_actual = p
    if linea_actual:
        lineas_cuerpo.append(linea_actual)

    cmds = [
        "BT",
        "/F2 13 Tf",
        "54 756 Td",
        f"({esc('ILUSTRE MUNICIPALIDAD DE LA SERENA')}) Tj",
        "0 -17 Td",
        "/F1 9 Tf",
        f"({esc('Coordinacion de Delegaciones Municipales - Sistema de Gestion de Resultados (SGR)')}) Tj",
        "0 -28 Td",
        "/F2 12 Tf",
        f"({esc(f'OFICIO / CARTA CIUDADANA N° {numero_carta}')}) Tj",
        "0 -22 Td",
        "/F1 10 Tf",
        f"({esc(f'Fecha de Ingreso: {fecha_str}   |   Delegacion: {delegacion}')}) Tj",
        "0 -16 Td",
        f"({esc(f'Remitente: {remitente}')}) Tj",
        "0 -16 Td",
        f"({esc(f'Destinatario: {destinatario}')}) Tj",
        "0 -20 Td",
        "/F2 10 Tf",
        f"({esc(f'MATERIA: {asunto}')}) Tj",
        "0 -22 Td",
        "/F1 10 Tf",
    ]
    for ln in lineas_cuerpo:
        cmds.append(f"({esc(ln)}) Tj")
        cmds.append("0 -15 Td")

    cmds.extend([
        "0 -24 Td",
        "/F1 9 Tf",
        f"({esc('Documento oficial de demostracion ficticia - Resguardado con integridad SHA-256 en el SGR.')}) Tj",
        "ET",
    ])
    stream = "\n".join(cmds).encode("latin-1")

    objs = [
        b"1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n",
        b"2 0 obj\n<< /Type /Pages /Kids [3 0 R] /Count 1 >>\nendobj\n",
        b"3 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Resources << /Font << /F1 4 0 R /F2 5 0 R >> >> /Contents 6 0 R >>\nendobj\n",
        b"4 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>\nendobj\n",
        b"5 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>\nendobj\n",
        f"6 0 obj\n<< /Length {len(stream)} >>\nstream\n".encode("ascii") + stream + b"\nendstream\nendobj\n",
    ]

    buf = io.BytesIO()
    buf.write(b"%PDF-1.4\n")
    offsets = [0]
    for obj in objs:
        offsets.append(buf.tell())
        buf.write(obj)
    xref_pos = buf.tell()
    buf.write(f"xref\n0 {len(offsets)}\n".encode("ascii"))
    buf.write(b"0000000000 65535 f \n")
    for off in offsets[1:]:
        buf.write(f"{off:010d} 00000 n \n".encode("ascii"))
    buf.write(f"trailer\n<< /Size {len(offsets)} /Root 1 0 R >>\nstartxref\n{xref_pos}\n%%EOF\n".encode("ascii"))
    return ContentFile(buf.getvalue(), name=f"oficio_{numero_carta.lower()}.pdf")


def main():
    print("=" * 72)
    print("  POBLADO DE DATOS FICTICIOS DE DEMOSTRACION - SGR LA SERENA")
    print("=" * 72)

    super_user = User.objects.filter(username="admin_sgr").first()
    if not super_user:
        print("[ERROR] No se encontro el superusuario 'admin_sgr'. Operacion cancelada.")
        sys.exit(1)

    if Delegacion.objects.exists() or Actividad.objects.exists():
        print("[AVISO] La base de datos ya contiene registros. Vacia las tablas primero para evitar duplicados.")
        sys.exit(1)

    # --------------------------------------------------------------------------
    # 1. DELEGACIONES Y TERRITORIOS (4 Delegaciones, 8 Territorios)
    # --------------------------------------------------------------------------
    delegaciones_cfg = [
        ("Centro", "Arturo Prat 451, Centro, La Serena", [
            ("Casco Histórico", "Sector céntrico, Plaza de Armas, comercio y edificios patrimoniales."),
            ("Sector Universitario", "Entorno Campus Andrés Bello, Colina El Pino y barrios residenciales aledaños."),
        ]),
        ("Las Compañías", "Av. Esmeralda 2450, Las Compañías, La Serena", [
            ("Las Compañías Centro", "Eje Av. Islón, Av. Viña del Mar, parque Espejo del Sol y centro cívico."),
            ("Compañía Alta", "Sector alto de Las Compañías, poblaciones Juan XXIII y Villa Lambert."),
        ]),
        ("Avenida del Mar y La Pampa", "Av. Cuatro Esquinas 1490, La Pampa, La Serena", [
            ("Avenida del Mar", "Borde costero, Av. Pacífico, Faro Monumental y balneario comunal."),
            ("La Pampa", "Sector residencial entre Av. Cuatro Esquinas, Balmaceda y Huanhualí."),
        ]),
        ("La Antena y La Florida", "Av. Colo Colo 1820, La Antena, La Serena", [
            ("La Antena", "Sector tradicional La Antena, poblaciones 17 de Septiembre y Coll."),
            ("La Florida", "Sector oriente hacia Ruta 41, aeródromo La Florida y villas nuevas."),
        ]),
    ]

    delegaciones = {}
    territorios = {}
    lista_territorios = []
    for nom_del, dir_del, ters in delegaciones_cfg:
        d = Delegacion.objects.create(nombre=nom_del, direccion=dir_del, activa=True)
        delegaciones[nom_del] = d
        for nom_ter, desc_ter in ters:
            t = Territorio.objects.create(nombre=nom_ter, descripcion=desc_ter, delegacion=d, activo=True)
            territorios[nom_ter] = t
            lista_territorios.append(t)

    print(f"[OK] Delegaciones: {Delegacion.objects.count()} | Territorios: {Territorio.objects.count()}")

    # --------------------------------------------------------------------------
    # 2. CARGOS Y ROLES
    # --------------------------------------------------------------------------
    cargos_cfg = [
        ("Administrador Municipal SGR", "Coordinación general del sistema, parámetros y seguridad."),
        ("Delegado Municipal", "Representante territorial de la alcaldía y jefatura de delegación."),
        ("Gestor Social", "Atención de casos sociales, visitas domiciliarias e informes DIDECO."),
        ("Apoyo Administrativo", "Registro de atenciones, ingreso de cartas y soporte operativo."),
        ("Encargado de Organizaciones Comunitarias", "Vinculación con Juntas de Vecinos y dirigentes sociales."),
        ("Profesional de Gestión y Planificación", "Seguimiento de matriz SGR, metas e indicadores trimestrales."),
        ("Verificador de Control de Gestión", "Revisión independiente de evidencias y aprobación de metas."),
    ]
    cargos = {}
    for nom_c, desc_c in cargos_cfg:
        cargos[nom_c] = Cargo.objects.create(nombre=nom_c, descripcion=desc_c, activo=True)

    roles_cfg = [
        ("ADMIN", "Control total de configuración, usuarios, ARCOPB y monitoreo ANCI."),
        ("DELEGADO", "Gestión de delegación, asignación de metas, Tubo e hitos."),
        ("FUNCIONARIO", "Registro de actividades, evidencias, seguimiento y gestiones sociales."),
        ("VERIFICADOR", "Auditoría de evidencias, verificación SHA-256 y aprobación de metas."),
    ]
    roles = {}
    for cod_r, perm_r in roles_cfg:
        roles[cod_r] = Rol.objects.create(nombre=cod_r, permisos=perm_r, activo=True)

    print(f"[OK] Cargos: {Cargo.objects.count()} | Roles: {Rol.objects.count()}")

    # --------------------------------------------------------------------------
    # 3. FUNCIONARIOS: admin_sgr + 4 USUARIOS DEMO + 8 USUARIOS GENERICOS
    # --------------------------------------------------------------------------
    # Vincular perfil Funcionario al superusuario existente 'admin_sgr'
    f_super = Funcionario.objects.create(
        user=super_user,
        rut=rut_chileno(11100001),
        nombres="Superusuario",
        apellidos="Sistema SGR",
        correo=super_user.email or "admin_sgr@muni-demo.cl",
        telefono="+56 9 5550 0000",
        cargo=cargos["Administrador Municipal SGR"],
        delegacion=delegaciones["Centro"],
        estado="ACTIVO",
        debe_cambiar_clave=False,
        acepto_confidencialidad=True,
        fecha_confidencialidad=timezone.now(),
    )
    f_super.roles.add(roles["ADMIN"])

    # 4 Usuarios principales de demostracion (cada uno en una Delegacion distinta)
    usuarios_cfg = [
        # (username, nombres, apellidos, correo, telefono, cargo, delegacion, [roles], num_rut)
        ("admin", "Administrador", "Demostración", "admin.demo@muni-demo.cl", "+56 9 5550 0101",
         "Administrador Municipal SGR", "Centro", ["ADMIN"], 14100101),
        ("delegado", "Delegado", "Demostración", "delegado.demo@muni-demo.cl", "+56 9 5550 0102",
         "Delegado Municipal", "Las Compañías", ["DELEGADO"], 15200202),
        ("funcionario", "Funcionario", "Demostración", "funcionario.demo@muni-demo.cl", "+56 9 5550 0103",
         "Apoyo Administrativo", "Avenida del Mar y La Pampa", ["FUNCIONARIO"], 16300303),
        ("supervisor", "Supervisor", "Verificador", "supervisor.demo@muni-demo.cl", "+56 9 5550 0104",
         "Verificador de Control de Gestión", "La Antena y La Florida", ["VERIFICADOR"], 17400404),

        # 8 Usuarios genericos ficticios (2 por cada delegacion)
        ("camila.rojas", "Camila", "Rojas Muñoz", "camila.rojas@muni-demo.cl", "+56 9 5550 0201",
         "Gestor Social", "Centro", ["FUNCIONARIO"], 18111201),
        ("rodrigo.silva", "Rodrigo", "Silva Contreras", "rodrigo.silva@muni-demo.cl", "+56 9 5550 0202",
         "Delegado Municipal", "Centro", ["DELEGADO"], 15882302),
        ("matias.fuentes", "Matías", "Fuentes Araya", "matias.fuentes@muni-demo.cl", "+56 9 5550 0203",
         "Apoyo Administrativo", "Las Compañías", ["FUNCIONARIO"], 19223403),
        ("valentina.paredes", "Valentina", "Paredes Cortés", "valentina.paredes@muni-demo.cl", "+56 9 5550 0204",
         "Gestor Social", "Las Compañías", ["FUNCIONARIO"], 18774504),
        ("sebastian.morales", "Sebastián", "Morales Herrera", "sebastian.morales@muni-demo.cl", "+56 9 5550 0205",
         "Delegado Municipal", "Avenida del Mar y La Pampa", ["DELEGADO"], 16445605),
        ("javiera.pizarro", "Javiera", "Pizarro Vega", "javiera.pizarro@muni-demo.cl", "+56 9 5550 0206",
         "Encargado de Organizaciones Comunitarias", "Avenida del Mar y La Pampa", ["FUNCIONARIO"], 19556706),
        ("felipe.castillo", "Felipe", "Castillo Núñez", "felipe.castillo@muni-demo.cl", "+56 9 5550 0207",
         "Delegado Municipal", "La Antena y La Florida", ["DELEGADO"], 15997807),
        ("constanza.tapia", "Constanza", "Tapia Olivares", "constanza.tapia@muni-demo.cl", "+56 9 5550 0208",
         "Gestor Social", "La Antena y La Florida", ["FUNCIONARIO"], 18338908),
    ]

    funcs = {"admin_sgr": f_super}
    for uname, nom, ape, mail, tel, nom_cargo, nom_del, lista_roles, nrut in usuarios_cfg:
        u = User.objects.create_user(
            username=uname,
            email=mail,
            password=CLAVE_DEMO,
            first_name=nom,
            last_name=ape,
            is_staff=(uname == "admin"),
        )
        f = Funcionario.objects.create(
            user=u,
            rut=rut_chileno(nrut),
            nombres=nom,
            apellidos=ape,
            correo=mail,
            telefono=tel,
            cargo=cargos[nom_cargo],
            delegacion=delegaciones[nom_del],
            estado="ACTIVO",
            debe_cambiar_clave=False,
            mfa_habilitado=False,
            acepto_confidencialidad=True,
            fecha_confidencialidad=timezone.now(),
        )
        for cod_r in lista_roles:
            f.roles.add(roles[cod_r])
        funcs[uname] = f

    print(f"[OK] Funcionarios creados: {Funcionario.objects.count()} (incluye admin_sgr + 4 demo + 8 genéricos)")

    # --------------------------------------------------------------------------
    # 4. TRIMESTRES, METAS, TIPOS Y SUBTIPOS DE ATENCION
    # --------------------------------------------------------------------------
    t3 = Trimestre.objects.create(
        nombre="Trimestre 3 - 2026",
        anio=2026,
        numero=3,
        fecha_inicio=date(2026, 7, 1),
        fecha_termino=date(2026, 9, 30),
        estado="CERRADO",
    )
    t4 = Trimestre.objects.create(
        nombre="Trimestre 4 - 2026",
        anio=2026,
        numero=4,
        fecha_inicio=date(2026, 10, 1),
        fecha_termino=date(2026, 12, 31),
        estado="ABIERTO",
    )

    metas_cfg = [
        ("Realizar atenciones telefónicas y presenciales durante el trimestre",
         "Registro y resolución oportuna de consultas ciudadanas en oficina y línea telefónica.",
         "Operativa", "Atenciones"),
        ("Resolver requerimientos territoriales y mantención de espacios públicos",
         "Levantamiento, derivación y verificación en terreno de alumbrado, baches y áreas verdes.",
         "Territorial", "Operativos"),
        ("Ejecutar visitas domiciliarias y seguimiento de gestiones sociales",
         "Atención integral a familias vulnerables con informe social y entrega de beneficios.",
         "Social", "Casos Sociales"),
        ("Coordinar acciones con Juntas de Vecinos y organizaciones comunitarias",
         "Reuniones territoriales, asesoría a directivas y ejecución de hitos comunitarios.",
         "Comunitaria", "Gestiones JJVV"),
        ("Tramitar y responder cartas y oficios ciudadanos dentro de plazo",
         "Recepción, derivación a unidades técnicas y pronunciamiento formal de oficios.",
         "Documental", "Oficios"),
    ]
    metas = []
    for nom_m, desc_m, tipo_m, uni_m in metas_cfg:
        metas.append(Meta.objects.create(
            nombre=nom_m, descripcion=desc_m, tipo=tipo_m,
            unidad_medida=uni_m, requiere_evidencia=True, activa=True,
        ))

    tipos_cfg = {
        "Infraestructura y Espacios Públicos": ["Reposición de luminarias LED", "Bacheo y reparación de veredas", "Mantención de plazas y áreas verdes"],
        "Asistencia Social (DIDECO)": ["Evaluación de Registro Social de Hogares", "Entrega de canasta o ayuda paliativa", "Orientación a adultos mayores"],
        "Seguridad y Tránsito Vecinal": ["Demarcación de pasos peatonales", "Retiro de microbasurales", "Instalación de señalética vial"],
        "Organizaciones Comunitarias": ["Asesoría a directiva de JJVV", "Postulación a subvención municipal", "Coordinación de operativo vecinal"],
    }
    for nom_t, subs in tipos_cfg.items():
        ta = TipoAtencion.objects.create(nombre=nom_t, descripcion=f"Categoría municipal: {nom_t}", activo=True)
        for nom_s in subs:
            SubtipoAtencion.objects.create(tipo_atencion=ta, nombre=nom_s, activo=True)

    print(f"[OK] Trimestres: {Trimestre.objects.count()} | Metas: {Meta.objects.count()} | Tipos Atención: {TipoAtencion.objects.count()}")

    # --------------------------------------------------------------------------
    # 5. ASIGNACION DE METAS (T4 2026) — Sumas <= 100%, variedad de semáforo
    # --------------------------------------------------------------------------
    # Formato: (username, idx_meta, objetivo, ponderacion, observacion)
    asignaciones_cfg = [
        # Usuarios demo principales
        ("admin", 0, 5, Decimal("50.00"), "Coordinación de atenciones escaladas a nivel comunal."),
        ("admin", 4, 4, Decimal("30.00"), "Control global de cartas y oficios críticos."),

        ("delegado", 1, 4, Decimal("45.00"), "Supervisión de operativos en Las Compañías."),
        ("delegado", 3, 4, Decimal("35.00"), "Coordinación con directivas de JJVV de la delegación."),
        # (Deja 20% disponible para probar asignación de meta en vivo con 'delegado')

        ("funcionario", 0, 3, Decimal("40.00"), "Atenciones ciudadanas de Av. del Mar y La Pampa."),
        ("funcionario", 1, 3, Decimal("40.00"), "Resolución de requerimientos en terreno y espacios públicos."),
        ("funcionario", 4, 3, Decimal("20.00"), "Seguimiento de solicitudes y oficios de la delegación."),

        # Usuarios genéricos (para semáforo Verde, Amarillo y Rojo en Dashboard)
        ("camila.rojas", 2, 3, Decimal("60.00"), "Casos sociales prioritarios en Centro."),
        ("camila.rojas", 0, 4, Decimal("40.00"), "Atención presencial en oficina central."),

        ("rodrigo.silva", 1, 6, Decimal("50.00"), "Mantención del Casco Histórico y Sector Universitario."),
        ("rodrigo.silva", 3, 5, Decimal("30.00"), "Mesas de trabajo con comercio y vecinos del Centro."),

        ("matias.fuentes", 0, 4, Decimal("50.00"), "Atención de público en delegación Las Compañías."),
        ("matias.fuentes", 1, 4, Decimal("50.00"), "Apoyo en levantamiento de problemas en terreno."),

        ("valentina.paredes", 2, 3, Decimal("60.00"), "Seguimiento social territorial en Compañía Alta."),
        ("valentina.paredes", 3, 3, Decimal("40.00"), "Trabajo con clubes de adulto mayor y JJVV."),

        ("sebastian.morales", 1, 4, Decimal("55.00"), "Operativos borde costero Avenida del Mar."),
        ("sebastian.morales", 3, 4, Decimal("35.00"), "Coordinación vecinal sector La Pampa."),

        ("javiera.pizarro", 3, 4, Decimal("60.00"), "Fortalecimiento de organizaciones comunitarias."),
        ("javiera.pizarro", 0, 4, Decimal("40.00"), "Orientación a dirigentes vecinales."),

        ("felipe.castillo", 1, 4, Decimal("50.00"), "Supervisión de obras menores en La Antena y La Florida."),
        ("felipe.castillo", 4, 4, Decimal("30.00"), "Gestión de oficios y cartas de la delegación."),

        ("constanza.tapia", 2, 5, Decimal("60.00"), "Visitas domiciliarias e informes en La Florida."),
        ("constanza.tapia", 0, 5, Decimal("40.00"), "Atención ciudadana en delegación La Antena."),
    ]

    asig_map = {}  # (username, idx_meta) -> AsignacionMeta
    for uname, idx_m, obj, pond, obs in asignaciones_cfg:
        am = AsignacionMeta(
            funcionario=funcs[uname],
            meta=metas[idx_m],
            trimestre=t4,
            cantidad_objetivo=obj,
            ponderacion=pond,
            observacion=obs,
            activa=True,
        )
        am.full_clean()
        am.save()
        asig_map[(uname, idx_m)] = am

    print(f"[OK] Asignaciones de Meta T4-2026: {AsignacionMeta.objects.count()}")

    # --------------------------------------------------------------------------
    # 6. VECINOS (5 POR TERRITORIO = 40 VECINOS FICTICIOS REALISTAS)
    # --------------------------------------------------------------------------
    vecinos_por_territorio = {
        "Casco Histórico": [
            ("Elena", "Vargas Morales", "Calle Arturo Prat 612, Depto. 204"),
            ("Patricio", "Gutiérrez Soto", "Av. Balmaceda 485"),
            ("María José", "Araya Pizarro", "Calle Gregorio Cordovez 320"),
            ("Héctor", "Molina Castillo", "Calle Los Carrera 540"),
            ("Claudia", "Riquelme Díaz", "Calle O'Higgins 415"),
        ],
        "Sector Universitario": [
            ("Tomás", "Espinoza Rojas", "Av. Raúl Bitrán 1320"),
            ("Francisca", "Salazar Núñez", "Pasaje Colina El Pino 445"),
            ("Cristián", "Paredes Vega", "Calle Benavente 1180"),
            ("Daniela", "Cortés Fuentes", "Av. Cisternas 1640"),
            ("Ignacio", "Valenzuela Tapia", "Pasaje Los Lúcumos 218"),
        ],
        "Las Compañías Centro": [
            ("Rosa", "Campos Herrera", "Av. Viña del Mar 2840"),
            ("Luis", "Alvarado Muñoz", "Av. Islón 3120"),
            ("Carolina", "Bustos Olivares", "Calle Gaspar Marín 1945"),
            ("Mauricio", "Leiva Carvajal", "Pasaje Las Rosas 612"),
            ("Andrea", "Navarro Gallardo", "Calle Alejandro Flores 2210"),
        ],
        "Compañía Alta": [
            ("Jorge", "Peña Santander", "Calle Monjitas Oriente 3450"),
            ("Marcela", "Toro Sepúlveda", "Pasaje Los Aromos 1125"),
            ("Raúl", "Zúñiga Barraza", "Calle México 2980"),
            ("Verónica", "Pinto Echeverría", "Pasaje Juan XXIII 418"),
            ("Esteban", "Lagos Cárdenas", "Av. La Paz 3610"),
        ],
        "Avenida del Mar": [
            ("Sofía", "Méndez Aguilera", "Av. del Mar 2400, Torre B"),
            ("Andrés", "Reyes Figueroa", "Av. Pacífico 3150"),
            ("Paula", "Cifuentes Bravo", "Calle Los Nísperos 780"),
            ("Gabriel", "Herrera Donoso", "Av. Francisco de Aguirre 195"),
            ("Natalia", "Urrutia Gómez", "Pasaje Peñuelas Norte 410"),
        ],
        "La Pampa": [
            ("Carlos", "Miranda Astudillo", "Av. Cuatro Esquinas 1850"),
            ("Patricia", "Oyarzún Flores", "Calle Huanhualí 1245"),
            ("Ricardo", "Sánchez Jara", "Av. Gabriel González Videla 2630"),
            ("Lorena", "Cáceres Rivera", "Pasaje Los Perales 532"),
            ("Víctor", "Palma Quezada", "Calle Larraín Alcalde 2190"),
        ],
        "La Antena": [
            ("Mónica", "Cordero Castillo", "Av. Colo Colo 2140"),
            ("Fernando", "Acuña Vergara", "Calle 18 de Septiembre 1420"),
            ("Isabel", "Guerra Morales", "Pasaje Arauco 685"),
            ("Sergio", "Carrasco Ibáñez", "Calle Pedro Pablo Muñoz 2315"),
            ("Yolanda", "Poblete Ramos", "Pasaje El Arrayán 390"),
        ],
        "La Florida": [
            ("Alejandro", "Vidal Montecinos", "Av. Panorámica 4120"),
            ("Beatriz", "Ortiz Henríquez", "Calle Las Lilas 1580"),
            ("Eduardo", "Romero Bustamante", "Pasaje Valle del Elqui 745"),
            ("Karina", "Medina Sandoval", "Calle Araucaria 3290"),
            ("Óscar", "Yáñez Cabrera", "Av. Arauco Oriente 4410"),
        ],
    }

    vecinos_por_ter_obj = {}
    rut_base = 12340100
    tel_seq = 1001
    for nom_ter, lista_v in vecinos_por_territorio.items():
        t_obj = territorios[nom_ter]
        vecinos_por_ter_obj[nom_ter] = []
        for idx_v, (nom, ape, direc) in enumerate(lista_v):
            rut_base += 137
            correo_slug = f"{nom.lower().split()[0]}.{ape.lower().split()[0]}.{tel_seq}@vecino-demo.cl"
            for a, b in [("á", "a"), ("é", "e"), ("í", "i"), ("ó", "o"), ("ú", "u"), ("ñ", "n")]:
                correo_slug = correo_slug.replace(a, b)
            # Dejar 1 vecino con bloqueo ARCOPB activo (el 5to de Casco Historico) para demostrar el filtro
            es_bloqueado = (nom_ter == "Casco Histórico" and idx_v == 4)
            v = Vecino.objects.create(
                rut=rut_chileno(rut_base),
                nombres=nom,
                apellidos=ape,
                telefono=f"+56 9 5551 {tel_seq}",
                correo=correo_slug,
                direccion=direc,
                territorio=t_obj,
                activo=True,
                consentimiento_datos=True,
                bloqueo_datos=es_bloqueado,
            )
            vecinos_por_ter_obj[nom_ter].append(v)
            tel_seq += 1

    print(f"[OK] Vecinos creados: {Vecino.objects.count()} (5 por cada uno de los 8 territorios)")

    # --------------------------------------------------------------------------
    # 7. JUNTAS DE VECINOS (2 POR TERRITORIO = 16) Y PARTICIPACIONES (32)
    # --------------------------------------------------------------------------
    jjvv_cfg = {
        "Casco Histórico": [
            ("JJVV Plaza de Armas y Centro", "Calle Prat 510, Sede Social", date(1998, 5, 14)),
            ("JJVV Barrio Patrimonial Santa Lucía", "Calle Almagro 680", date(2005, 8, 22)),
        ],
        "Sector Universitario": [
            ("JJVV Colina El Pino", "Pasaje Los Estudiantes 310", date(2003, 3, 19)),
            ("JJVV Villa Cisternas Norte", "Av. Cisternas 1710", date(2011, 11, 8)),
        ],
        "Las Compañías Centro": [
            ("JJVV Espejo del Sol", "Av. Viña del Mar 2910", date(2001, 4, 10)),
            ("JJVV Villa La Pradera", "Av. Islón 3340", date(2008, 9, 15)),
        ],
        "Compañía Alta": [
            ("JJVV Avenida Monjitas Oriente", "Calle Monjitas Oriente 3510", date(2004, 6, 25)),
            ("JJVV Población Juan XXIII", "Pasaje Juan XXIII 500", date(1996, 10, 3)),
        ],
        "Avenida del Mar": [
            ("JJVV Borde Costero El Faro", "Av. Francisco de Aguirre 240", date(2007, 1, 20)),
            ("JJVV Residentes Av. Pacífico", "Av. Pacífico 3280", date(2014, 7, 11)),
        ],
        "La Pampa": [
            ("JJVV Cuatro Esquinas Sur", "Av. Cuatro Esquinas 1920", date(2002, 12, 4)),
            ("JJVV Jardines de La Pampa", "Calle Huanhualí 1380", date(2010, 5, 29)),
        ],
        "La Antena": [
            ("JJVV Población 17 de Septiembre", "Av. Colo Colo 2250", date(1995, 9, 17)),
            ("JJVV Villa Coll Oriente", "Calle Arauco 890", date(2006, 2, 14)),
        ],
        "La Florida": [
            ("JJVV Altos de La Florida", "Av. Panorámica 4250", date(2012, 8, 30)),
            ("JJVV Valle del Elqui Oriente", "Pasaje Valle del Elqui 810", date(2017, 4, 18)),
        ],
    }

    juntas_por_ter = {}
    for nom_ter, lista_j in jjvv_cfg.items():
        t_obj = territorios[nom_ter]
        juntas_por_ter[nom_ter] = []
        v_ter = vecinos_por_ter_obj[nom_ter]
        for idx_j, (nom_j, dir_j, f_const) in enumerate(lista_j):
            j = JuntaVecinos.objects.create(
                nombre=nom_j,
                direccion=dir_j,
                delegacion=t_obj.delegacion,
                territorio=t_obj,
                fecha_constitucion=f_const,
                activa=True,
            )
            juntas_por_ter[nom_ter].append(j)
            # Asociar 2 vecinos de ese territorio a la directiva
            v_pres = v_ter[idx_j * 2]
            v_sec = v_ter[idx_j * 2 + 1]
            ParticipacionJunta.objects.create(
                vecino=v_pres, junta=j, es_dirigente=True,
                cargo_directiva="Presidente/a", fecha_incorporacion=date(2023, 4, 10),
            )
            ParticipacionJunta.objects.create(
                vecino=v_sec, junta=j, es_dirigente=True,
                cargo_directiva="Secretario/a", fecha_incorporacion=date(2024, 3, 15),
            )

    print(f"[OK] Juntas de Vecinos: {JuntaVecinos.objects.count()} | Participaciones: {ParticipacionJunta.objects.count()}")

    # --------------------------------------------------------------------------
    # 8. HITOS PROGRAMADOS (2 POR TERRITORIO = 16 HITOS)
    # --------------------------------------------------------------------------
    hitos_cfg = [
        ("Casco Histórico", "Feria de Servicios Municipales en Plaza de Armas", "Atención en terreno de DIDECO, patentes y orientación vecinal.", "Trimestral", date(2026, 10, 15), date(2026, 10, 17), "FINALIZADO", ["rodrigo.silva", "camila.rojas"]),
        ("Casco Histórico", "Plan de Seguridad y Comercio Navideño Centro", "Rondas preventivas, ordenamiento peatonal y apoyo a locatarios.", "Anual", date(2026, 12, 1), date(2026, 12, 24), "EN_EJECUCION", ["rodrigo.silva", "admin"]),
        ("Sector Universitario", "Operativo de Limpieza y Poda Colina El Pino", "Despeje de luminarias y retiro de ramas en senderos peatonales.", "Semestral", date(2026, 11, 10), date(2026, 11, 14), "FINALIZADO", ["rodrigo.silva"]),
        ("Sector Universitario", "Jornada de Tenencia Responsable y Vacunación", "Atención veterinaria gratuita para mascotas del sector.", "Trimestral", date(2026, 12, 18), date(2026, 12, 19), "PROXIMO", ["camila.rojas", "rodrigo.silva"]),

        ("Las Compañías Centro", "Operativo Integral Plaza Espejo del Sol", "Reparación de juegos infantiles, luminarias y operativo social.", "Mensual", date(2026, 11, 5), date(2026, 11, 20), "FINALIZADO", ["delegado", "matias.fuentes"]),
        ("Las Compañías Centro", "Entrega de Juguetes y Fiesta Comunitaria de Navidad", "Coordinación con 14 JJVV para celebración infantil comunal.", "Anual", date(2026, 12, 10), date(2026, 12, 22), "PLANIFICADO", ["delegado", "valentina.paredes"]),
        ("Compañía Alta", "Fiscalización de Microbasurales y Retiro de Enseres", "Camiones tolva en cuadrantes críticos de Monjitas Oriente.", "Mensual", date(2026, 11, 18), date(2026, 11, 28), "VENCIDO", ["delegado", "matias.fuentes"]),
        ("Compañía Alta", "Mesa Territorial de Salud y Adulto Mayor", "Catastro de ayudas técnicas y derivaciones a CESFAM.", "Trimestral", date(2026, 12, 2), date(2026, 12, 16), "EN_EJECUCION", ["valentina.paredes", "delegado"]),

        ("Avenida del Mar", "Plan Verano Seguro Borde Costero 2026-2027", "Mantención de accesos inclusivos, duchas y señalética en playa.", "Anual", date(2026, 11, 25), date(2026, 12, 20), "EN_EJECUCION", ["sebastian.morales", "funcionario"]),
        ("Avenida del Mar", "Limpieza Comunitaria de Playa El Faro", "Voluntariado junto a vecinos y organizaciones ambientales.", "Trimestral", date(2026, 10, 22), date(2026, 10, 23), "FINALIZADO", ["funcionario", "javiera.pizarro"]),
        ("La Pampa", "Demarcación Vial Entorno Colegios La Pampa", "Pintado de pasos cebra y lomos de toro en Huanhualí.", "Semestral", date(2026, 11, 1), date(2026, 11, 15), "FINALIZADO", ["sebastian.morales", "funcionario"]),
        ("La Pampa", "Escuela de Dirigentes Vecinales La Pampa", "Capacitación en rendición de fondos y postulación de proyectos.", "Anual", date(2026, 12, 12), date(2026, 12, 14), "PROXIMO", ["javiera.pizarro", "sebastian.morales"]),

        ("La Antena", "Operativo de Bacheo y Veredas Av. Colo Colo", "Intervención conjunta con Dirección de Obras en puntos críticos.", "Trimestral", date(2026, 10, 28), date(2026, 11, 12), "FINALIZADO", ["felipe.castillo"]),
        ("La Antena", "Gobierno en Terreno Población 17 de Septiembre", "Módulos de subsidio de agua potable y Registro Social.", "Mensual", date(2026, 12, 11), date(2026, 12, 12), "PROXIMO", ["constanza.tapia", "felipe.castillo"]),
        ("La Florida", "Mejoramiento de Iluminación Peatonal Ruta 41", "Catastro y reposición de postes apagados en paraderos.", "Trimestral", date(2026, 11, 15), date(2026, 11, 30), "VENCIDO", ["felipe.castillo"]),
        ("La Florida", "Encuentro Deportivo y Cultural Villas de La Florida", "Actividad familiar en multicancha comunitaria.", "Anual", date(2026, 12, 19), date(2026, 12, 20), "PLANIFICADO", ["felipe.castillo", "constanza.tapia"]),
    ]

    hitos_por_ter = {}
    for nom_ter, nom_h, desc_h, per_h, f_ini, f_fin, est_h, resp_list in hitos_cfg:
        t_obj = territorios[nom_ter]
        h = Hito.objects.create(
            nombre=nom_h,
            descripcion=desc_h,
            periodicidad=per_h,
            fecha_inicio=f_ini,
            fecha_termino=f_fin,
            delegacion=t_obj.delegacion,
            territorio=t_obj,
            estado=est_h,
        )
        for u_r in resp_list:
            h.responsables.add(funcs[u_r])
        hitos_por_ter.setdefault(nom_ter, []).append(h)

    print(f"[OK] Hitos programados: {Hito.objects.count()} (2 por territorio)")

    # --------------------------------------------------------------------------
    # 9. ACTIVIDADES (6 POR TERRITORIO = 48 ACTIVIDADES) + EVIDENCIAS SHA-256
    # --------------------------------------------------------------------------
    # Cada territorio tiene 6 actividades con variedad de fechas, estados de
    # verificacion, etapas (1..5), Tubo (Cerrado, En Proceso, Pendiente, Vencido)
    # y evidencias reales PNG (Antes / Despues) selladas en SHA-256.
    #
    # Tupla: (territorio, autor_u, meta_idx, resp_u, fecha_act, tipo_act, desc,
    #         origen, es_junta, idx_sol, etapa, ingresa_tubo, area_apoyo,
    #         fecha_comp, est_tubo, est_verif, obs_verif, con_ev_prob, con_ev_term)

    actividades_cfg = [
        # === 1. CASCO HISTÓRICO (Centro) — 6 actividades ===
        ("Casco Histórico", "camila.rojas", 0, "camila.rojas", date(2026, 10, 8),
         "Atención presencial por subsidio de agua potable",
         "Orientación y recepción de antecedentes para postulación a subsidio de agua potable en oficina central.",
         "EXTERNO", False, 0, 5, True, "DIDECO", date(2026, 10, 20), "CERRADO",
         "APROBADA_PONDERA", "Documentación completa y ficha validada.", True, True),

        ("Casco Histórico", "camila.rojas", 0, "camila.rojas", date(2026, 10, 19),
         "Atención telefónica por reclamo de aseo urbano",
         "Coordinación con unidad de aseo por retraso en retiro de residuos domiciliarios en calle Cordovez.",
         "EXTERNO", False, 2, 5, True, "Dirección de Aseo y Ornato", date(2026, 10, 28), "CERRADO",
         "APROBADA_PONDERA", "Respaldo fotográfico conforme, suma a la meta.", True, True),

        ("Casco Histórico", "camila.rojas", 2, "camila.rojas", date(2026, 11, 4),
         "Visita domiciliaria de evaluación socioeconómica",
         "Visita en terreno a familia adulto mayor de calle Los Carrera para emisión de informe social.",
         "TERRENO", False, 3, 5, False, "DIDECO", None, "NO_APLICA",
         "APROBADA_PONDERA", "Informe social validado sin observaciones.", True, True),

        ("Casco Histórico", "rodrigo.silva", 1, "rodrigo.silva", date(2026, 11, 12),
         "Reposición de luminaria patrimonial en calle Prat",
         "Se detectan 3 faroles apagados en acceso poniente a Plaza de Armas; derivados a Alumbrado Público.",
         "TERRENO", True, 0, 4, True, "Alumbrado Público", date(2026, 12, 12), "REALIZADO",
         "PENDIENTE", "", True, True),

        ("Casco Histórico", "admin", 0, "admin", date(2026, 11, 20),
         "Coordinación de accesibilidad universal en vereda Balmaceda",
         "Requerimiento vecinal por baldosa suelta frente a centro médico; en proceso de reparación con DOM.",
         "EXTERNO", False, 1, 3, True, "Dirección de Obras", date(2026, 11, 29), "EN_PROCESO",
         "PENDIENTE", "", True, False),  # Queda VENCIDO en Tubo

        ("Casco Histórico", "rodrigo.silva", 3, "rodrigo.silva", date(2026, 11, 28),
         "Reunión de seguridad con JJVV Barrio Santa Lucía",
         "Levantamiento de actas y mapa de puntos oscuros junto a la directiva del barrio patrimonial.",
         "TERRENO", True, 1, 5, True, "Seguridad Ciudadana", date(2026, 12, 3), "CERRADO",
         "APROBADA_PONDERA", "Acta firmada y listado de asistencia conformes.", True, True),

        # === 2. SECTOR UNIVERSITARIO (Centro) — 6 actividades ===
        ("Sector Universitario", "camila.rojas", 2, "camila.rojas", date(2026, 10, 12),
         "Seguimiento social a beca de apoyo estudiantil",
         "Revisión de antecedentes y derivación de vecino del sector Colina El Pino a programa municipal.",
         "EXTERNO", False, 0, 5, False, "DIDECO", None, "NO_APLICA",
         "APROBADA_PONDERA", "Verificado correctamente.", True, True),

        ("Sector Universitario", "camila.rojas", 2, "camila.rojas", date(2026, 10, 26),
         "Entrega de ayuda paliativa a familia en situación de emergencia",
         "Visita de verificación y entrega de canasta familiar y frazadas tras anegamiento en vivienda.",
         "TERRENO", False, 1, 5, True, "Emergencias / DIDECO", date(2026, 11, 2), "CERRADO",
         "APROBADA_PONDERA", "Acta de entrega firmada y evidencia completa.", True, True),

        ("Sector Universitario", "camila.rojas", 0, "camila.rojas", date(2026, 11, 9),
         "Atención telefónica por poda de árboles en Av. Cisternas",
         "Solicitud de despeje de ramas que obstruyen señalética de tránsito y luminarias peatonales.",
         "EXTERNO", False, 3, 5, True, "Parques y Jardines", date(2026, 11, 22), "CERRADO",
         "APROBADA_PONDERA", "Respaldo de poda completada conforme.", True, True),

        ("Sector Universitario", "rodrigo.silva", 1, "rodrigo.silva", date(2026, 11, 18),
         "Reparación de reja perimetral en multicancha Colina El Pino",
         "Inspección técnica de malla rota y derivación a cuadrilla de Operaciones Municipales.",
         "TERRENO", True, 0, 2, True, "Operaciones Municipales", date(2026, 12, 15), "EN_PROCESO",
         "SOLICITUD_ANTECEDENTES", "Se solicita adjuntar cotización o registro de derivación a Operaciones.", True, False),

        ("Sector Universitario", "admin", 4, "admin", date(2026, 11, 24),
         "Respuesta formal a oficio de JJVV Villa Cisternas Norte",
         "Elaboración y despacho de respuesta por solicitud de lomo de toro en pasaje Los Lúcumos.",
         "INTERNO", True, 1, 5, True, "Dirección de Tránsito", date(2026, 12, 1), "CERRADO",
         "APROBADA_PONDERA", "Oficio de respuesta timbrado y verificado.", True, True),

        ("Sector Universitario", "rodrigo.silva", 1, "rodrigo.silva", date(2026, 12, 1),
         "Catastro de baches en calle Benavente",
         "Registro inicial de deterioro de calzada frente a paradero universitario; pendiente visita técnica.",
         "EXTERNO", False, 2, 1, True, "Dirección de Obras", date(2026, 12, 18), "PENDIENTE",
         "PENDIENTE", "", False, False),

        # === 3. LAS COMPAÑÍAS CENTRO (Las Compañías — delegación de 'delegado') — 6 actividades ===
        ("Las Compañías Centro", "delegado", 1, "delegado", date(2026, 10, 7),
         "Reposición de 6 luminarias LED en Av. Viña del Mar",
         "Recorrido nocturno con directiva vecinal y reposición ejecutada por cuadrilla eléctrica municipal.",
         "TERRENO", True, 0, 5, True, "Alumbrado Público", date(2026, 10, 25), "CERRADO",
         "APROBADA_PONDERA", "Evidencia nocturna antes y después verificada.", True, True),

        ("Las Compañías Centro", "delegado", 3, "delegado", date(2026, 10, 21),
         "Asamblea territorial con JJVV Espejo del Sol",
         "Presentación de cartera de proyectos 2026 y levantamiento de prioridades del barrio.",
         "TERRENO", True, 0, 5, True, "OOCC", date(2026, 10, 30), "CERRADO",
         "APROBADA_PONDERA", "Lista de asistencia y registro fotográfico válidos.", True, True),

        ("Las Compañías Centro", "matias.fuentes", 0, "matias.fuentes", date(2026, 11, 3),
         "Atención presencial por certificación de residencia y becas",
         "Atención a vecina de Av. Islón con derivación a plataforma de becas municipales.",
         "EXTERNO", False, 0, 5, False, "DIDECO", None, "NO_APLICA",
         "APROBADA_PONDERA", "Atención registrada en plazo y con respaldo.", True, True),

        ("Las Compañías Centro", "matias.fuentes", 1, "matias.fuentes", date(2026, 11, 14),
         "Limpieza de sumideros de aguas lluvias en Gaspar Marín",
         "Retiro de sedimentos y basura acumulada en rejillas antes de mantención preventiva.",
         "TERRENO", False, 2, 5, True, "DISERCO", date(2026, 11, 24), "CERRADO",
         "APROBADA_PONDERA", "Trabajo verificado en terreno.", True, True),

        ("Las Compañías Centro", "delegado", 1, "matias.fuentes", date(2026, 11, 21),
         "Reparación de juegos infantiles en Plaza La Pradera",
         "Cambio de cadenas de columpios y pintura de estructura metálica; trabajo terminado listo para revisión.",
         "TERRENO", True, 1, 4, True, "Operaciones Municipales", date(2026, 12, 10), "REALIZADO",
         "PENDIENTE", "", True, True),  # Lista en Etapa 4 para aprobar en vivo!

        ("Las Compañías Centro", "matias.fuentes", 0, "delegado", date(2026, 11, 26),
         "Reclamo por vehículo abandonado en pasaje Las Rosas",
         "Derivado a Inspección Municipal para notificación y retiro con grúa; compromiso vencido por falta de stock de grúa.",
         "EXTERNO", False, 3, 3, True, "Inspección Municipal", date(2026, 12, 1), "EN_PROCESO",
         "PENDIENTE", "", True, False),  # Queda VENCIDO en Tubo

        # === 4. COMPAÑÍA ALTA (Las Compañías — delegación de 'delegado') — 6 actividades ===
        ("Compañía Alta", "delegado", 3, "delegado", date(2026, 10, 14),
         "Reunión de coordinación con JJVV Monjitas Oriente",
         "Planificación de operativo de bacheo y demarcación de cruce escolar en Av. Monjitas.",
         "TERRENO", True, 0, 5, True, "Dirección de Tránsito", date(2026, 10, 29), "CERRADO",
         "APROBADA_PONDERA", "Compromisos documentados y validados.", True, True),

        ("Compañía Alta", "valentina.paredes", 2, "valentina.paredes", date(2026, 10, 24),
         "Visita domiciliaria por postulación a catre clínico",
         "Evaluación en terreno de adulto mayor postrado en Población Juan XXIII.",
         "TERRENO", False, 3, 5, False, "DIDECO / Salud", None, "NO_APLICA",
         "APROBADA_PONDERA", "Informe social completo y firmado.", True, True),

        ("Compañía Alta", "valentina.paredes", 2, "valentina.paredes", date(2026, 11, 6),
         "Entrega de materiales de mejora habitacional básica",
         "Apoyo en techumbre preventiva para familia priorizada en calle México.",
         "TERRENO", False, 2, 5, True, "DIDECO", date(2026, 11, 18), "CERRADO",
         "APROBADA_PONDERA", "Evidencia de instalación final conforme.", True, True),

        ("Compañía Alta", "valentina.paredes", 3, "valentina.paredes", date(2026, 11, 15),
         "Taller de prevención de estafas a adultos mayores",
         "Jornada comunitaria en sede Juan XXIII con participación de 35 vecinos.",
         "TERRENO", True, 1, 5, False, "Seguridad Pública", None, "NO_APLICA",
         "APROBADA_PONDERA", "Actividad comunitaria aprobada.", True, True),

        ("Compañía Alta", "delegado", 1, "delegado", date(2026, 11, 23),
         "Retiro de microbasural en quebrada cercana a Av. La Paz",
         "Se ejecutó retiro con maquinaria municipal y se instaló letrero de prohibición de botar escombros.",
         "TERRENO", False, 4, 5, True, "Dirección de Aseo", date(2026, 12, 2), "CERRADO",
         "APROBADA_PONDERA", "Comparativa Antes/Después clara y verificada.", True, True),

        ("Compañía Alta", "matias.fuentes", 1, "matias.fuentes", date(2026, 11, 29),
         "Solicitud duplicada de poda en pasaje Los Aromos",
         "Registro cerrado sin ponderación por corresponder a una solicitud ya atendida en operativo previo.",
         "EXTERNO", False, 1, 2, False, "Parques y Jardines", None, "NO_APLICA",
         "APROBADA_NO_PONDERA", "Gestión realizada correctamente pero no pondera por corresponder a repaso.", True, False),

        # === 5. AVENIDA DEL MAR (delegación de 'funcionario') — 6 actividades ===
        ("Avenida del Mar", "funcionario", 0, "funcionario", date(2026, 10, 6),
         "Atención a vecina por permiso de feria costumbrista",
         "Orientación presencial sobre requisitos sanitarios y plazos de postulación temporada verano.",
         "EXTERNO", False, 0, 5, False, "Patentes Comerciales", None, "NO_APLICA",
         "APROBADA_PONDERA", "Registro completo, suma a meta de atenciones.", True, True),

        ("Avenida del Mar", "funcionario", 0, "funcionario", date(2026, 10, 18),
         "Atención telefónica por mantención de duchas en sector El Faro",
         "Ingreso y seguimiento de reparación de llaves de paso en acceso peatonal del balneario.",
         "EXTERNO", False, 1, 5, True, "Operaciones Borde Costero", date(2026, 10, 28), "CERRADO",
         "APROBADA_PONDERA", "Reparación confirmada con respaldo fotográfico.", True, True),

        ("Avenida del Mar", "funcionario", 1, "funcionario", date(2026, 11, 2),
         "Reposición de señalética de evacuación tsunami en Av. Pacífico",
         "Instalación de 4 letreros reflectantes de vía de evacuación junto a equipo de Emergencias.",
         "TERRENO", True, 1, 5, True, "Gestión de Riesgos", date(2026, 11, 16), "CERRADO",
         "APROBADA_PONDERA", "Evidencias antes y después impecables.", True, True),

        ("Avenida del Mar", "sebastian.morales", 1, "sebastian.morales", date(2026, 11, 11),
         "Nivelación de pasarela inclusiva en acceso playa",
         "Mantención de rampla de madera para personas con movilidad reducida frente a sector Cuatro Esquinas.",
         "TERRENO", True, 0, 5, True, "Dirección de Obras", date(2026, 11, 25), "CERRADO",
         "APROBADA_PONDERA", "Cumple estándar de accesibilidad.", True, True),

        ("Avenida del Mar", "funcionario", 1, "funcionario", date(2026, 11, 27),
         "Reparación de luminarias ornamentales en Paseo El Faro",
         "Verificación en terreno del problema, derivación a Alumbrado Público y reposición completada. Lista para aprobación en demo.",
         "TERRENO", False, 3, 4, True, "Alumbrado Público", date(2026, 12, 12), "REALIZADO",
         "PENDIENTE", "", True, True),  # IDEAL PARA APROBAR EN VIVO CON 'supervisor'!

        ("Avenida del Mar", "funcionario", 4, "funcionario", date(2026, 11, 20),
         "Tramitación de oficio por estacionamientos reservados borde costero",
         "Derivado a Dirección de Tránsito para informe de factibilidad; compromiso requiere actualización urgente.",
         "INTERNO", True, 1, 3, True, "Dirección de Tránsito", date(2026, 11, 30), "EN_PROCESO",
         "PENDIENTE", "", True, False),  # Queda VENCIDO en Tubo

        # === 6. LA PAMPA (delegación de 'funcionario') — 6 actividades ===
        ("La Pampa", "funcionario", 0, "funcionario", date(2026, 10, 15),
         "Atención presencial por poda de árbol peligroso en Huanhualí",
         "Recepción de solicitud de vecina y coordinación de cuadrilla de Parques y Jardines.",
         "EXTERNO", False, 1, 5, True, "Parques y Jardines", date(2026, 10, 29), "CERRADO",
         "APROBADA_PONDERA", "Aprobada y pondera.", True, True),

        ("La Pampa", "funcionario", 0, "funcionario", date(2026, 11, 8),
         "Atención telefónica por luminaria intermitente en Cuatro Esquinas",
         "Ingreso y cierre exitoso tras cambio de fotocelda por equipo eléctrico municipal.",
         "EXTERNO", False, 0, 5, True, "Alumbrado Público", date(2026, 11, 19), "CERRADO",
         "APROBADA_PONDERA", "Sobrecumplimiento válido (demuestra tope 120% en meta 4/3).", True, True),

        ("La Pampa", "funcionario", 1, "funcionario", date(2026, 11, 17),
         "Demarcación de paso peatonal en Larraín Alcalde",
         "Pintura termoplástica en cruce escolar solicitada por vecinos del sector.",
         "TERRENO", False, 4, 5, True, "Dirección de Tránsito", date(2026, 11, 28), "CERRADO",
         "APROBADA_PONDERA", "Verificación conforme.", True, True),

        ("La Pampa", "javiera.pizarro", 3, "javiera.pizarro", date(2026, 10, 27),
         "Asesoría de personalidad jurídica a JJVV Jardines de La Pampa",
         "Revisión de estatutos y preparación de renovación de directiva ante Secretaría Municipal.",
         "EXTERNO", True, 1, 5, False, "Secretaría Municipal", None, "NO_APLICA",
         "APROBADA_PONDERA", "Respaldo de acta válido.", True, True),

        ("La Pampa", "javiera.pizarro", 3, "javiera.pizarro", date(2026, 11, 19),
         "Coordinación de plaza activa en JJVV Cuatro Esquinas Sur",
         "Gestión de equipamiento deportivo y difusión vecinal; actividad completada.",
         "TERRENO", True, 0, 5, False, "Deportes", None, "NO_APLICA",
         "APROBADA_PONDERA", "Evidencia fotográfica aprobada.", True, True),

        ("La Pampa", "sebastian.morales", 3, "sebastian.morales", date(2026, 12, 2),
         "Mesa de seguridad vecinal sector Los Perales",
         "Reunión programada con Carabineros y vecinos para instalación de cámaras comunitarias.",
         "TERRENO", False, 3, 2, True, "Seguridad Ciudadana", date(2026, 12, 16), "PENDIENTE",
         "PENDIENTE", "", True, False),

        # === 7. LA ANTENA (delegación de 'supervisor') — 6 actividades ===
        ("La Antena", "felipe.castillo", 1, "felipe.castillo", date(2026, 10, 10),
         "Bacheo de calzada en Av. Colo Colo altura 2100",
         "Sellado de eventos críticos en vía estructurante con cuadrilla de Vialidad.",
         "TERRENO", True, 0, 5, True, "Dirección de Obras", date(2026, 10, 26), "CERRADO",
         "APROBADA_PONDERA", "Aprobada y pondera.", True, True),

        ("La Antena", "felipe.castillo", 1, "felipe.castillo", date(2026, 11, 5),
         "Reposición de basureros antivandálicos en calle 18 de Septiembre",
         "Instalación de 8 contenedores metálicos en paraderos de locomoción colectiva.",
         "TERRENO", False, 1, 5, True, "Aseo y Ornato", date(2026, 11, 18), "CERRADO",
         "APROBADA_PONDERA", "Respaldo de instalación validado.", True, True),

        ("La Antena", "constanza.tapia", 2, "constanza.tapia", date(2026, 10, 29),
         "Visita domiciliaria a familia damnificada por incendio menor",
         "Levantamiento de ficha FIBE y gestión urgente de ayuda social municipal.",
         "TERRENO", False, 2, 5, True, "Emergencias / DIDECO", date(2026, 11, 4), "CERRADO",
         "APROBADA_PONDERA", "Informe social y entrega validados.", True, True),

        ("La Antena", "felipe.castillo", 4, "felipe.castillo", date(2026, 11, 16),
         "Gestión de oficio por cierre perimetral de sitio eriazo",
         "Notificación al propietario e inspección conjunta con Dirección de Obras.",
         "INTERNO", True, 1, 4, True, "Inspección Municipal", date(2026, 12, 11), "REALIZADO",
         "PENDIENTE", "", True, True),

        ("La Antena", "constanza.tapia", 0, "constanza.tapia", date(2026, 11, 25),
         "Atención presencial sin respaldo adjunto de beneficiario",
         "Ingreso rechazado por falta de firma en ficha de atención ciudadana; debe reingresarse corregido.",
         "EXTERNO", False, 3, 2, False, "DIDECO", None, "NO_APLICA",
         "RECHAZADA", "Falta comprobante firmado por el solicitante según protocolo SGR.", True, False),

        ("La Antena", "felipe.castillo", 1, "felipe.castillo", date(2026, 11, 22),
         "Reparación de señalética Pare derribada en Pedro Pablo Muñoz",
         "Derivado a Dirección de Tránsito; plazo vencido en espera de reposición de poste.",
         "EXTERNO", False, 3, 3, True, "Dirección de Tránsito", date(2026, 12, 1), "EN_PROCESO",
         "PENDIENTE", "", True, False),  # Queda VENCIDO en Tubo

        # === 8. LA FLORIDA (delegación de 'supervisor') — 6 actividades ===
        ("La Florida", "felipe.castillo", 1, "felipe.castillo", date(2026, 10, 16),
         "Mejoramiento de paradero en Av. Panorámica",
         "Reparación de techumbre, banca metálica y pintura preventiva en paradero de locomoción.",
         "TERRENO", True, 0, 5, True, "Operaciones Municipales", date(2026, 10, 31), "CERRADO",
         "APROBADA_PONDERA", "Trabajo terminado conforme.", True, True),

        ("La Florida", "constanza.tapia", 2, "constanza.tapia", date(2026, 11, 7),
         "Seguimiento social de pensión garantizada y ayudas técnicas",
         "Orientación domiciliaria a vecina de calle Las Lilas y derivación a Oficina del Adulto Mayor.",
         "TERRENO", False, 1, 5, False, "Oficina Adulto Mayor", None, "NO_APLICA",
         "APROBADA_PONDERA", "Verificado correctamente.", True, True),

        ("La Florida", "felipe.castillo", 4, "felipe.castillo", date(2026, 11, 13),
         "Respuesta a oficio por tránsito de camiones en calle Araucaria",
         "Coordinación con Tránsito para restricción horaria y señalización de tonelaje máximo.",
         "INTERNO", True, 1, 5, True, "Dirección de Tránsito", date(2026, 11, 27), "CERRADO",
         "APROBADA_PONDERA", "Oficio despachado y cerrado.", True, True),

        ("La Florida", "constanza.tapia", 0, "constanza.tapia", date(2026, 11, 26),
         "Atención telefónica por operativo veterinario en Valle del Elqui",
         "Inscripción de 18 vecinos del sector para jornada de esterilización municipal.",
         "EXTERNO", False, 2, 4, False, "Centro Veterinario Municipal", None, "NO_APLICA",
         "PENDIENTE", "", True, True),

        ("La Florida", "felipe.castillo", 1, "felipe.castillo", date(2026, 12, 2),
         "Revisión de riego tecnificado en área verde Av. Arauco Oriente",
         "Detección de fuga en matriz de riego de plaza comunitaria; derivado a Parques y Jardines.",
         "TERRENO", False, 4, 3, True, "Parques y Jardines", date(2026, 12, 14), "EN_PROCESO",
         "PENDIENTE", "", True, False),

        ("La Florida", "constanza.tapia", 0, "constanza.tapia", date(2026, 10, 20),
         "Registro anulado por error de digitación de territorio",
         "Anulada por ingreso duplicado en otra delegación; no afecta indicadores.",
         "INTERNO", False, 3, 1, False, "DIDECO", None, "NO_APLICA",
         "ANULADA", "Anulada por solicitud del funcionario ante duplicidad.", False, False),
    ]

    actividades_creadas = []
    for item in actividades_cfg:
        (
            nom_ter, autor_u, meta_idx, resp_u, f_act, tipo_act, desc,
            origen, es_junta, idx_sol, etapa, ing_tubo, area_ap,
            f_comp, est_tubo, est_verif, obs_verif, ev_prob, ev_term,
        ) = item
        t_obj = territorios[nom_ter]
        h_list = hitos_por_ter.get(nom_ter, [])
        h_obj = h_list[0] if (h_list and etapa >= 3) else None

        if es_junta:
            j_obj = juntas_por_ter[nom_ter][idx_sol]
            v_obj = None
            t_sol = "JUNTA"
            s_nom = j_obj.nombre
            s_rut = ""
            s_tel = ""
        else:
            v_obj = vecinos_por_ter_obj[nom_ter][idx_sol]
            j_obj = None
            t_sol = "VECINO"
            s_nom = v_obj.nombre_completo
            s_rut = v_obj.rut
            s_tel = v_obj.telefono

        act = Actividad(
            fecha_actividad=f_act,
            funcionario_autor=funcs[autor_u],
            meta_asignada=asig_map[(autor_u, meta_idx)],
            hito=h_obj,
            tipo_actividad=tipo_act,
            descripcion=desc,
            origen=origen,
            tipo_solicitante=t_sol,
            vecino_solicitante=v_obj,
            junta_solicitante=j_obj,
            solicitante_nombre=s_nom,
            solicitante_rut=s_rut,
            solicitante_telefono=s_tel,
            territorio=t_obj,
            etapa_seguimiento=etapa,
            fecha_etapa_2=(f_act + timedelta(days=1)) if etapa >= 2 else None,
            obs_etapa_2="Verificación inicial realizada en terreno con registro de respaldo." if etapa >= 2 else "",
            fecha_etapa_3=(f_act + timedelta(days=3)) if etapa >= 3 else None,
            entidad_reparacion=area_ap if etapa >= 3 else "",
            obs_etapa_3=f"Derivado formalmente a {area_ap} para ejecución técnica." if etapa >= 3 else "",
            fecha_etapa_4=(f_act + timedelta(days=6)) if etapa >= 4 else None,
            obs_etapa_4="Trabajo revisado en terreno con conformidad de solicitante." if etapa >= 4 else "",
            fecha_etapa_5=(f_act + timedelta(days=8)) if etapa == 5 else None,
            obs_etapa_5="Actividad aprobada y cerrada por control de verificación." if etapa == 5 else "",
            ingresa_al_tubo=ing_tubo,
            responsable_tubo=funcs[resp_u],
            area_apoyo=area_ap,
            fecha_compromiso=f_comp,
            estado_tubo=est_tubo,
            avances_observaciones=f"Seguimiento activo coordinado con {area_ap}." if ing_tubo else "",
            fecha_cierre=(f_act + timedelta(days=8)) if est_tubo == "CERRADO" else None,
            estado_verificacion=est_verif,
            observacion_verificador=obs_verif,
            verificado_por=funcs["supervisor"] if est_verif != "PENDIENTE" else None,
            fecha_verificacion=timezone.now() - timedelta(days=2) if est_verif != "PENDIENTE" else None,
        )
        act.save()
        actividades_creadas.append(act)

        if ev_prob:
            ev1 = Evidencia(
                actividad=act,
                archivo=crear_png_evidencia(act.codigo, "PROBLEMA", nom_ter, tipo_act, desc),
                etapa="PROBLEMA",
                tipo_archivo="Fotografía PNG",
                autor=funcs[autor_u],
                observacion="Respaldo fotográfico inicial levantado en terreno.",
            )
            ev1.save()

        if ev_term:
            ev2 = Evidencia(
                actividad=act,
                archivo=crear_png_evidencia(act.codigo, "TERMINADO", nom_ter, tipo_act, f"Trabajo finalizado: {desc}"),
                etapa="TERMINADO",
                tipo_archivo="Fotografía PNG",
                autor=funcs[autor_u],
                observacion="Respaldo fotográfico de término y conformidad vecinal.",
            )
            ev2.save()

    print(f"[OK] Actividades: {Actividad.objects.count()} (6 por territorio) | Evidencias SHA-256: {Evidencia.objects.count()}")

    # --------------------------------------------------------------------------
    # 10. TUBO DE CARTAS Y OFICIOS (4 POR DELEGACION = 16; 8 ESCRITAS + 8 PDF)
    # --------------------------------------------------------------------------
    cartas_cfg = [
        # (num, fecha, rem, dest, tel, tipo_doc, asunto, materia, del_nom, resp_u, area, f_comp, est, pron)
        ("OF-2026-101", date(2026, 10, 14), "JJVV Plaza de Armas y Centro", "Delegación Centro", "+56 9 5552 1001", "PDF",
         "Solicitud de reforzamiento de iluminación peatonal en calle Cordovez",
         "Por medio del presente oficio solicitamos evaluar la reposición de luminarias ornamentales en tramo Cordovez entre Cienfuegos y Balmaceda para mejorar la seguridad nocturna de residentes y locatarios.",
         "Centro", "rodrigo.silva", "Alumbrado Público", date(2026, 10, 30), "FINALIZADA", "Luminarias repuestas y verificadas el 28/10/2026."),

        ("OF-2026-102", date(2026, 11, 5), "Agrupación de Comerciantes Casco Histórico", "Coordinación de Delegaciones", "+56 9 5552 1002", "ESCRITA",
         "Propuesta de horarios de carga y descarga durante diciembre",
         "Solicitamos coordinar franja horaria matutina de abastecimiento comercial durante el plan navideño para evitar congestión peatonal en calle Arturo Prat.",
         "Centro", "admin", "Dirección de Tránsito", date(2026, 12, 8), "APROBADA", "Aprobada franja horaria entre 07:00 y 09:30 hrs."),

        ("OF-2026-103", date(2026, 11, 21), "JJVV Colina El Pino", "Delegación Centro", "+56 9 5552 1003", "PDF",
         "Petición de poda preventiva y limpieza de quebrada universitaria",
         "Solicitamos programación de cuadrilla de Parques y Jardines para despeje de vegetación seca colindante al acceso peatonal universitario previo a la temporada estival.",
         "Centro", "rodrigo.silva", "Parques y Jardines", date(2026, 12, 14), "EN_PROCESO", "En calendario de cuadrilla para segunda semana de diciembre."),

        ("OF-2026-104", date(2026, 12, 2), "Comité de Adelanto Barrio Santa Lucía", "Delegación Centro", "+56 9 5552 1004", "ESCRITA",
         "Solicitud de instalación de señalética de zona escolar",
         "Pedimos evaluar demarcación y señalización vertical preventiva frente al jardín infantil ubicado en calle Almagro.",
         "Centro", "camila.rojas", "Dirección de Tránsito", date(2026, 12, 19), "INGRESADA", ""),

        ("OF-2026-201", date(2026, 10, 18), "JJVV Avenida Monjitas Oriente", "Delegación Las Compañías", "+56 9 5552 2001", "PDF",
         "Solicitud de bacheo urgente y resaltos en Av. Monjitas Oriente",
         "En representación de los vecinos de Avenida Monjitas Oriente solicitamos intervención vial para reparar baches que afectan el tránsito de locomoción colectiva y vehículos particulares.",
         "Las Compañías", "delegado", "Dirección de Obras", date(2026, 11, 15), "FINALIZADA", "Bacheo ejecutado y recepcionado conforme."),

        ("OF-2026-202", date(2026, 11, 9), "Club de Adulto Mayor Renacer de Las Compañías", "Delegación Las Compañías", "+56 9 5552 2002", "ESCRITA",
         "Solicitud de bus municipal para jornada recreativa",
         "Solicitamos disponibilidad de traslado municipal para 38 socios del club de adulto mayor con destino a encuentro comunal en el Parque Pedro de Valdivia.",
         "Las Compañías", "valentina.paredes", "Movilización Municipal", date(2026, 12, 10), "APROBADA", "Traslado confirmado para el 15 de diciembre a las 09:00 hrs."),

        ("OF-2026-203", date(2026, 11, 24), "JJVV Espejo del Sol", "Delegación Las Compañías", "+56 9 5552 2003", "PDF",
         "Autorización de uso de plaza para feria navideña vecinal",
         "Adjuntamos listado de 25 emprendedores locales residentes en Las Compañías Centro solicitando permiso temporal para feria navideña comunitaria entre el 15 y 23 de diciembre.",
         "Las Compañías", "delegado", "Rentas y Patentes", date(2026, 12, 11), "DERIVADA", "Derivado a Rentas y Patentes para visación de puestos."),

        ("OF-2026-204", date(2026, 12, 1), "JJVV Población Juan XXIII", "Delegación Las Compañías", "+56 9 5552 2004", "ESCRITA",
         "Solicitud de retiro de escombros en pasaje interior",
         "Requerimos apoyo con camión tolva para retiro de restos de poda y enseres voluminosos acumulados tras limpieza comunitaria.",
         "Las Compañías", "matias.fuentes", "Dirección de Aseo", date(2026, 12, 16), "INGRESADA", ""),

        ("OF-2026-301", date(2026, 10, 22), "JJVV Borde Costero El Faro", "Delegación Av. del Mar y La Pampa", "+56 9 5552 3001", "PDF",
         "Propuesta de reforzamiento de salvavidas y señalética estival",
         "Remitimos observaciones vecinales respecto a los puntos de mayor afluencia turística entre El Faro y Cuatro Esquinas para el Plan Verano Seguro 2026-2027.",
         "Avenida del Mar y La Pampa", "sebastian.morales", "Delegación Borde Costero", date(2026, 11, 20), "FINALIZADA", "Observaciones incorporadas en plan oficial de verano."),

        ("OF-2026-302", date(2026, 11, 12), "JJVV Jardines de La Pampa", "Delegación Av. del Mar y La Pampa", "+56 9 5552 3002", "PDF",
         "Solicitud de demarcación de pasos peatonales en calle Huanhualí",
         "Solicitamos priorizar el repintado de cruces peatonales y señalética de velocidad reducida en entorno de establecimientos educacionales de La Pampa.",
         "Avenida del Mar y La Pampa", "funcionario", "Dirección de Tránsito", date(2026, 12, 12), "EN_PROCESO", "Cuadrilla de Tránsito programada para ejecución esta semana."),

        ("OF-2026-303", date(2026, 11, 26), "Comunidad Edificio Pacífico Sur", "Delegación Av. del Mar y La Pampa", "+56 9 5552 3003", "ESCRITA",
         "Reclamo por ruidos molestos nocturnos en Av. Pacífico",
         "Solicitamos fiscalización coordinada con Seguridad Ciudadana durante los fines de semana por música a alto volumen en estacionamientos costeros.",
         "Avenida del Mar y La Pampa", "funcionario", "Seguridad Ciudadana", date(2026, 12, 14), "DERIVADA", "Incluido en ruta de patrullaje preventivo nocturno."),

        ("OF-2026-304", date(2026, 12, 3), "JJVV Cuatro Esquinas Sur", "Delegación Av. del Mar y La Pampa", "+56 9 5552 3004", "ESCRITA",
         "Invitación a inauguración de sede vecinal remodelada",
         "Extendemos formal invitación a la Delegación para participar en la ceremonia de reapertura de nuestra sede social este 18 de diciembre.",
         "Avenida del Mar y La Pampa", "javiera.pizarro", "OOCC", date(2026, 12, 15), "INGRESADA", ""),

        ("OF-2026-401", date(2026, 10, 25), "JJVV Población 17 de Septiembre", "Delegación La Antena y La Florida", "+56 9 5552 4001", "PDF",
         "Solicitud de reposición de bancas y máquinas de ejercicio",
         "Acompañamos catastro fotográfico de la plaza vecinal solicitando recambio de cuatro bancas y mantención de máquinas de ejercicios biosaludables.",
         "La Antena y La Florida", "felipe.castillo", "Operaciones Municipales", date(2026, 11, 25), "FINALIZADA", "Bancas instaladas y máquinas lubricadas el 22/11/2026."),

        ("OF-2026-402", date(2026, 11, 14), "JJVV Altos de La Florida", "Delegación La Antena y La Florida", "+56 9 5552 4002", "PDF",
         "Petición de aumento de frecuencia de camión recolector en sector oriente",
         "Debido al crecimiento habitacional de villas nuevas de La Florida solicitamos reforzar el recorrido de aseo domiciliario los días miércoles y sábado.",
         "La Antena y La Florida", "felipe.castillo", "Dirección de Aseo", date(2026, 12, 13), "EN_PROCESO", "En evaluación de ruta con empresa concesionaria."),

        ("OF-2026-403", date(2026, 11, 27), "Club Deportivo La Antena Unido", "Delegación La Antena y La Florida", "+56 9 5552 4003", "ESCRITA",
         "Solicitud de subvención para iluminación de cancha barrial",
         "Consultamos bases 2026-2027 para postular a fondos de mejoramiento de torres de iluminación deportiva para entrenamientos juveniles.",
         "La Antena y La Florida", "constanza.tapia", "SECPLAN / Deportes", date(2026, 12, 18), "DERIVADA", "Derivado a Deportes para entrega de bases técnicas."),

        ("OF-2026-404", date(2026, 12, 2), "JJVV Valle del Elqui Oriente", "Delegación La Antena y La Florida", "+56 9 5552 4004", "ESCRITA",
         "Solicitud de operativo de vacunación y microchip para mascotas",
         "Solicitamos agendar visita del equipo veterinario municipal para el mes de diciembre en nuestra sede vecinal.",
         "La Antena y La Florida", "constanza.tapia", "Centro Veterinario", date(2026, 12, 20), "INGRESADA", ""),
    ]

    cartas_creadas = []
    for (num, f_ing, rem, dest, tel, t_doc, asu, mat, d_nom, resp_u, area, f_comp, est, pron) in cartas_cfg:
        carta = TuboCarta(
            numero_carta=num,
            fecha_ingreso=f_ing,
            remitente=rem,
            destinatario=dest,
            telefono=tel,
            tipo_documento=t_doc,
            asunto=asu,
            materia=mat,
            delegacion=delegaciones[d_nom],
            responsable_seguimiento=funcs[resp_u],
            area_derivada=area,
            fecha_respuesta_compromiso=f_comp,
            estado=est,
            pronunciamiento=pron,
            observaciones="Registro ingresado bajo protocolo documental del SGR.",
            fecha_cierre=(f_ing + timedelta(days=14)) if est == "FINALIZADA" else None,
        )
        if t_doc == "PDF":
            carta.archivo_pdf = crear_pdf_oficio(
                num, f_ing.strftime("%d/%m/%Y"), d_nom, rem, dest, asu, mat
            )
        carta.save()
        cartas_creadas.append(carta)

    print(f"[OK] Cartas en Tubo: {TuboCarta.objects.count()} (8 Escritas + 8 PDF con SHA-256)")

    # --------------------------------------------------------------------------
    # 11. GESTIONES SOCIALES (2 POR TERRITORIO = 16 CASOS EN LAS 3 ETAPAS)
    # --------------------------------------------------------------------------
    gestiones_cfg = [
        ("Casco Histórico", 0, "camila.rojas", date(2026, 10, 10), "Solicitud de subsidio de agua potable y orientación adulto mayor.", date(2026, 10, 13), date(2026, 10, 17), date(2026, 10, 22), "BENEFICIO_ENTREGADO", "Subsidio tramitado y beneficio activo."),
        ("Casco Histórico", 2, "camila.rojas", date(2026, 11, 22), "Apoyo alimentario temporal por cesantía jefe de hogar.", date(2026, 11, 25), date(2026, 11, 29), None, "INFORME_EMITIDO", "Informe remitido a bodega DIDECO para entrega."),

        ("Sector Universitario", 0, "camila.rojas", date(2026, 10, 18), "Evaluación socioeconómica para beca municipal de educación superior.", date(2026, 10, 21), date(2026, 10, 25), date(2026, 11, 2), "BENEFICIO_ENTREGADO", "Beca adjudicada y notificada."),
        ("Sector Universitario", 3, "camila.rojas", date(2026, 11, 29), "Orientación por actualización de Registro Social de Hogares.", date(2026, 12, 2), None, None, "VISITA_REALIZADA", "Pendiente emisión de informe social."),

        ("Las Compañías Centro", 0, "valentina.paredes", date(2026, 10, 15), "Solicitud de ayuda técnica (bastón ortopédico) para adulto mayor.", date(2026, 10, 18), date(2026, 10, 23), date(2026, 10, 29), "BENEFICIO_ENTREGADO", "Ayuda técnica entregada en domicilio."),
        ("Las Compañías Centro", 3, "valentina.paredes", date(2026, 12, 1), "Solicitud de apoyo habitacional por filtración de techumbre.", None, None, None, "INGRESADA", "Visita domiciliaria agendada para próxima semana."),

        ("Compañía Alta", 2, "valentina.paredes", date(2026, 10, 26), "Evaluación social por catre clínico y pañales adulto mayor.", date(2026, 10, 29), date(2026, 11, 3), date(2026, 11, 10), "BENEFICIO_ENTREGADO", "Beneficio entregado con acta de conformidad."),
        ("Compañía Alta", 4, "valentina.paredes", date(2026, 11, 18), "Postulación a bono de apoyo escolar extraordinario.", date(2026, 11, 21), date(2026, 11, 26), None, "RECHAZADA", "No califica por tramo vigente en Registro Social de Hogares."),

        ("Avenida del Mar", 1, "funcionario", date(2026, 10, 20), "Orientación de subsidio de arriendo para adulto mayor residente.", date(2026, 10, 24), date(2026, 10, 29), date(2026, 11, 5), "BENEFICIO_ENTREGADO", "Derivación exitosa a SERVIU con informe municipal."),
        ("Avenida del Mar", 2, "funcionario", date(2026, 11, 25), "Solicitud de evaluación social por gasto médico catastrófico.", date(2026, 11, 28), None, None, "VISITA_REALIZADA", "Recopilando boletas médicas para informe."),

        ("La Pampa", 1, "javiera.pizarro", date(2026, 11, 2), "Apoyo de canasta familiar de emergencia por enfermedad laboral.", date(2026, 11, 5), date(2026, 11, 9), date(2026, 11, 14), "BENEFICIO_ENTREGADO", "Entrega confirmada en delegación."),
        ("La Pampa", 4, "funcionario", date(2026, 12, 2), "Solicitud de orientación para programa habitacional familiar.", None, None, None, "INGRESADA", "Caso ingresado, pendiente coordinación de visita."),

        ("La Antena", 2, "constanza.tapia", date(2026, 10, 29), "Asistencia de emergencia tras amago de incendio domiciliario.", date(2026, 10, 30), date(2026, 11, 1), date(2026, 11, 4), "BENEFICIO_ENTREGADO", "Entrega de enseres básicos y mercadería completada."),
        ("La Antena", 4, "constanza.tapia", date(2026, 11, 20), "Evaluación para entrega de silla de ruedas estándar.", date(2026, 11, 24), date(2026, 11, 28), None, "INFORME_EMITIDO", "A la espera de despacho desde bodega central."),

        ("La Florida", 1, "constanza.tapia", date(2026, 11, 7), "Orientación de Pensión Garantizada Universal y ayudas técnicas.", date(2026, 11, 10), date(2026, 11, 14), date(2026, 11, 19), "BENEFICIO_ENTREGADO", "Gestión concluida satisfactoriamente."),
        ("La Florida", 3, "constanza.tapia", date(2026, 11, 30), "Solicitud de apoyo social por gastos de calefacción y salud.", date(2026, 12, 3), None, None, "VISITA_REALIZADA", "Visita domiciliaria efectuada, preparando informe."),
    ]

    for nom_ter, idx_v, asis_u, f_ing, req, f_vis, f_inf, f_ben, est_g, obs_g in gestiones_cfg:
        GestionSocial.objects.create(
            fecha_ingreso=f_ing,
            vecino=vecinos_por_ter_obj[nom_ter][idx_v],
            territorio=territorios[nom_ter],
            asistente_social=funcs[asis_u],
            requerimiento=req,
            fecha_visita=f_vis,
            fecha_informe=f_inf,
            fecha_beneficio=f_ben,
            estado=est_g,
            observaciones=obs_g,
        )

    print(f"[OK] Gestiones Sociales: {GestionSocial.objects.count()} (2 por territorio)")

    # --------------------------------------------------------------------------
    # 12. HISTORIAL DEL TUBO (REASIGNACIONES Y TRANSICIONES REALISTAS)
    # --------------------------------------------------------------------------
    act_tubo = [a for a in actividades_creadas if a.ingresa_al_tubo]
    movimientos_tubo = [
        (act_tubo[0], None, "PENDIENTE", "EN_PROCESO", "camila.rojas", "camila.rojas", "rodrigo.silva", "Se inicia tramitación con DIDECO."),
        (act_tubo[0], None, "EN_PROCESO", "CERRADO", "camila.rojas", "camila.rojas", "supervisor", "Actividad aprobada y ponderada en Etapa 5."),
        (act_tubo[2], None, "PENDIENTE", "REALIZADO", "rodrigo.silva", "rodrigo.silva", "rodrigo.silva", "Alumbrado Público informa luminarias operativas."),
        (act_tubo[6], None, "PENDIENTE", "EN_PROCESO", "delegado", "matias.fuentes", "delegado", "Reasignado a Apoyo Administrativo para seguimiento en terreno."),
        (act_tubo[7], None, "EN_PROCESO", "VENCIDO", "matias.fuentes", "delegado", "delegado", "Reasignado al Delegado para escalar gestión con Inspección Municipal."),
        (act_tubo[11], None, "PENDIENTE", "REALIZADO", "funcionario", "funcionario", "funcionario", "Cuadrilla eléctrica concluyó reposición; listo para verificación."),
        (act_tubo[12], None, "PENDIENTE", "EN_PROCESO", "sebastian.morales", "funcionario", "sebastian.morales", "Reasignado a funcionario de delegación para seguimiento de oficio en Tránsito."),
        (None, cartas_creadas[0], "INGRESADA", "FINALIZADA", "rodrigo.silva", "rodrigo.silva", "rodrigo.silva", "Oficio respondido y luminarias instaladas."),
        (None, cartas_creadas[4], "INGRESADA", "FINALIZADA", "delegado", "delegado", "delegado", "Bacheo en Av. Monjitas ejecutado y comunicado a la JJVV."),
        (None, cartas_creadas[6], "INGRESADA", "DERIVADA", "delegado", "delegado", "delegado", "Carta derivada a Rentas y Patentes para autorización."),
        (None, cartas_creadas[9], "INGRESADA", "EN_PROCESO", "sebastian.morales", "funcionario", "sebastian.morales", "Derivada a funcionario territorial para seguimiento con Tránsito."),
        (None, cartas_creadas[12], "INGRESADA", "FINALIZADA", "felipe.castillo", "felipe.castillo", "felipe.castillo", "Instalación de bancas concluida y notificada a la directiva."),
    ]
    for a_obj, c_obj, e_ant, e_nvo, r_ant, r_nvo, aut, mot in movimientos_tubo:
        HistorialTubo.objects.create(
            actividad=a_obj,
            carta=c_obj,
            estado_anterior=e_ant,
            estado_nuevo=e_nvo,
            responsable_anterior=funcs[r_ant],
            responsable_nuevo=funcs[r_nvo],
            autor=funcs[aut],
            motivo_observacion=mot,
        )

    print(f"[OK] Movimientos en HistorialTubo: {HistorialTubo.objects.count()}")

    # --------------------------------------------------------------------------
    # 13. BITACORA DE AUDITORIA FORENSE (INFO, ADVERTENCIA Y ALERTA ANCI)
    # --------------------------------------------------------------------------
    ua_demo = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36"
    eventos_bitacora = [
        ("admin", "Seguridad", "Inicio de Sesión Exitoso", "Acceso institucional validado correctamente.", "190.161.42.10", "INFO"),
        ("delegado", "Asignación de Metas", "Asignación Trimestral", "Asignación de metas T4-2026 en Delegación Las Compañías.", "190.161.42.14", "INFO"),
        ("funcionario", "Actividades", "Registro de Actividad", "Creación de actividad con respaldo fotográfico sellado en SHA-256.", "190.161.42.21", "INFO"),
        ("supervisor", "Verificación", "Aprobación de Actividad", "Validación de evidencias e integridad SHA-256 completada sin anomalías.", "190.161.42.33", "INFO"),
        ("admin", "Protección de Datos", "Bloqueo Temporal ARCOPB", "Se aplicó bloqueo temporal de datos a solicitud del titular (Ley 21.719).", "190.161.42.10", "INFO"),
        ("delegado", "Tubo de Cartas", "Carga de Oficio PDF", "Documento PDF validado por magic bytes y sellado con hash SHA-256.", "190.161.42.14", "INFO"),
        ("funcionario", "Gestiones Sociales", "Actualización de Etapa", "Registro de visita domiciliaria en módulo DIDECO.", "190.161.42.21", "INFO"),
        ("supervisor", "Verificación", "Solicitud de Antecedentes", "Se solicitaron antecedentes complementarios antes de ponderar actividad.", "190.161.42.33", "INFO"),
        (None, "Seguridad", "Intento Fallido de Login", "Credenciales incorrectas registradas para usuario inexistente 'externo_test'.", "181.43.112.88", "ADVERTENCIA"),
        (None, "Seguridad", "Intento Fallido de Login", "Segundo intento fallido consecutivo desde misma IP externa.", "181.43.112.88", "ADVERTENCIA"),
        ("funcionario", "Seguridad", "Acceso Denegado (IDOR)", "Intento bloqueado de consultar registro fuera de la delegación asignada.", "190.161.42.21", "ALERTA"),
        ("admin", "Seguridad", "Verificación de Integridad SHA-256", "Comprobación periódica de documentos en producción: 100% íntegros.", "190.161.42.10", "INFO"),
    ]
    for u_key, mod, acc, det, ip, niv in eventos_bitacora:
        BitacoraAuditoria.objects.create(
            usuario=funcs[u_key] if u_key else None,
            modulo=mod,
            accion=acc,
            detalle=det,
            ip_origen=ip,
            user_agent=ua_demo,
            nivel=niv,
        )

    print(f"[OK] Eventos en BitacoraAuditoria: {BitacoraAuditoria.objects.count()}")
    print("\n" + "=" * 72)
    print("  CARGA COMPLETADA EXITOSAMENTE")
    print("=" * 72)
    print(f"  Superusuario conservado : admin_sgr (conserva su clave original)")
    print(f"  Clave usuarios demo     : {CLAVE_DEMO}")
    print("  --------------------------------------------------------------------")
    print("  Usuario       | Rol          | Delegación")
    print("  --------------------------------------------------------------------")
    print("  admin         | ADMIN        | Centro (acceso global)")
    print("  delegado      | DELEGADO     | Las Compañías")
    print("  funcionario   | FUNCIONARIO  | Avenida del Mar y La Pampa")
    print("  supervisor    | VERIFICADOR  | La Antena y La Florida")
    print("=" * 72)


if __name__ == "__main__":
    main()
