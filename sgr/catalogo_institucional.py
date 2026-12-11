"""
Catálogo Institucional Oficial en Código — SGR Ilustre Municipalidad de La Serena.

Define directamente en el código fuente las opciones estructurales del sistema:
- Roles institucionales del SGR (4 roles)
- Cargos oficiales de la Coordinación de Delegaciones Municipales (9 cargos)
- Delegaciones Municipales reales de La Serena, estrictamente separadas (7 delegaciones)
- Territorios / sectores reales correspondientes a cada delegación (66 territorios)

Se sincroniza automáticamente mediante migración (0012) y señal post_migrate,
garantizando integridad referencial con la base de datos sin duplicar registros
ni perder datos históricos en entornos locales ni en producción AWS.
"""

import re


ROLES_OFICIALES = [
    (
        'ADMIN',
        'Administrador',
        'Gestión global de delegaciones, metas, verificación, reportes ejecutivos, auditoría y alta de cuentas.',
    ),
    (
        'DELEGADO',
        'Delegado o Supervisor',
        'Supervisión territorial de su delegación, asignación de metas (<=100%), reasignación en Tubo y programación de hitos.',
    ),
    (
        'FUNCIONARIO',
        'Funcionario',
        'Registro de actividades propias, seguimiento en 5 etapas, carga de evidencias, Tubo de Cartas, Gestiones Sociales y alta en directorios.',
    ),
    (
        'VERIFICADOR',
        'Verificador',
        'Auditoría independiente de evidencias por etapa (SHA-256) y dictamen final con cierre en Etapa 5.',
    ),
]


CARGOS_OFICIALES = [
    {
        'nombre': 'Delegado Municipal',
        'descripcion': 'Representante territorial de la alcaldía encargado de coordinar la gestión y metas de la delegación.',
        'aliases': (),
    },
    {
        'nombre': 'Gestor Social',
        'descripcion': 'Atención social ciudadana, visitas domiciliarias, informes sociales y seguimiento de casos DIDECO.',
        'aliases': (),
    },
    {
        'nombre': 'Apoyo Administrativo',
        'descripcion': 'Registro de atenciones diarias, ingreso de correspondencia y cartas PDF, y soporte operativo territorial.',
        'aliases': (),
    },
    {
        'nombre': 'Encargado de Organizaciones Comunitarias',
        'descripcion': 'Catastro de Juntas de Vecinos y dirigentes, vinculación comunitaria y levantamiento territorial.',
        'aliases': ('Territorial Organizaciones Comunitarias',),
    },
    {
        'nombre': 'Gestor de Compras y Proyectos',
        'descripcion': 'Apoyo a proyectos territoriales, insumos operativos y seguimiento de requerimientos con unidades técnicas.',
        'aliases': (),
    },
    {
        'nombre': 'Gestión y Planificación',
        'descripcion': 'Consolidación de indicadores SGR, ponderaciones trimestrales y seguimiento de cumplimiento ponderado.',
        'aliases': (),
    },
    {
        'nombre': 'Coordinador de Servicios Comunitarios',
        'descripcion': 'Coordinación de operativos en terreno, mantención comunitaria y derivaciones con áreas de apoyo.',
        'aliases': (),
    },
    {
        'nombre': 'Verificador de Control de Gestión',
        'descripcion': 'Revisión independiente de evidencias por etapa, verificación SHA-256 y dictamen de ponderación.',
        'aliases': (),
    },
    {
        'nombre': 'Administrador Municipal SGR',
        'descripcion': 'Administración funcional de la Coordinación de Delegaciones, control de acceso y supervisión global.',
        'aliases': (),
    },
]


# 7 Delegaciones Municipales reales de La Serena (cada sector estrictamente por separado)
DELEGACIONES_OFICIALES = [
    {
        'nombre': 'Centro',
        'direccion': 'Prat 451, Centro, La Serena',
        'aliases': (),
        'territorios': [
            {'nombre': 'Casco Histórico'},
            {'nombre': 'Sector Universitario'},
            {'nombre': 'Barrio Almagro'},
            {'nombre': 'Santa Lucía'},
            {'nombre': 'Parque Pedro de Valdivia'},
            {'nombre': 'La Recova'},
            {'nombre': 'Colina El Pino'},
            {'nombre': 'Pedro Pablo Muñoz'},
        ],
    },
    {
        'nombre': 'Las Compañías',
        'direccion': 'Esmeralda 2422, Las Compañías, La Serena',
        'aliases': ('Compañías',),
        'territorios': [
            {'nombre': 'Las Compañías Centro'},
            {'nombre': 'Las Compañías Alta'},
            {'nombre': 'Las Compañías Baja'},
            {'nombre': 'El Olivar', 'aliases': ('El Olivar / La Varilla',)},
            {'nombre': 'La Varilla'},
            {'nombre': 'Juan Pablo II'},
            {'nombre': 'Villa Lambert'},
            {'nombre': 'Villa Alemana'},
            {'nombre': 'San Juan'},
            {'nombre': 'Población Minas'},
            {'nombre': 'Chacarillas'},
            {'nombre': 'Villa San Bartolomé'},
        ],
    },
    {
        'nombre': 'Avenida del Mar',
        'direccion': 'Av. del Mar 2500, La Serena',
        'aliases': (),
        'territorios': [
            {'nombre': 'Avenida del Mar'},
            {'nombre': 'El Faro Monumental'},
            {'nombre': 'Cuatro Esquinas'},
            {'nombre': 'Puertas del Mar'},
            {'nombre': 'Caleta San Pedro'},
            {'nombre': 'Serena Golf'},
            {'nombre': 'Vegas Norte'},
            {'nombre': 'Vegas Sur'},
        ],
    },
    {
        'nombre': 'La Pampa',
        'direccion': 'Av. Balmaceda Sector La Pampa, La Serena',
        'aliases': (),
        'territorios': [
            {'nombre': 'La Pampa'},
            {'nombre': 'El Milagro I y II'},
            {'nombre': 'San Joaquín'},
            {'nombre': 'Serena Oriente'},
            {'nombre': 'Cerro Grande'},
            {'nombre': 'Portal del Elqui'},
            {'nombre': 'Vista Hermosa'},
            {'nombre': 'Villa El Parque'},
        ],
    },
    {
        'nombre': 'La Antena',
        'direccion': 'Sector La Antena, La Serena',
        'aliases': (),
        'territorios': [
            {'nombre': 'La Antena'},
            {'nombre': 'Población 17 de Septiembre'},
            {'nombre': 'Juan XXIII'},
            {'nombre': 'Villa El Indio'},
            {'nombre': 'La Arboleda'},
            {'nombre': 'San Francisco'},
            {'nombre': 'Coll / Parque Coll'},
        ],
    },
    {
        'nombre': 'La Florida',
        'direccion': 'Sector La Florida, La Serena',
        'aliases': (),
        'territorios': [
            {'nombre': 'La Florida'},
            {'nombre': 'Ceres'},
            {'nombre': 'Alfalfares'},
            {'nombre': 'El Rosario'},
            {'nombre': 'Valle del Elqui (Acceso Ruta 41)'},
            {'nombre': 'Aeródromo La Florida'},
        ],
    },
    {
        'nombre': 'Rural',
        'direccion': 'Ruta D-205, Algarrobito, La Serena',
        'aliases': ('Sector Rural', 'Delegación Rural'),
        'territorios': [
            {'nombre': 'Algarrobito'},
            {'nombre': 'Altovalsol'},
            {'nombre': 'Bellavista'},
            {'nombre': 'Coquimbito'},
            {'nombre': 'El Romero'},
            {'nombre': 'Gabriela Mistral'},
            {'nombre': 'Islón'},
            {'nombre': 'Lambert', 'aliases': ('Pueblo de Lambert',)},
            {'nombre': 'Las Rojas'},
            {'nombre': 'Pelícana'},
            {'nombre': 'Quebrada de Talca'},
            {'nombre': 'Saturno'},
            {'nombre': 'Santa Gracia'},
            {'nombre': 'Condoriaco'},
            {'nombre': 'Almirante Latorre'},
            {'nombre': 'El Arrayán Costero'},
            {'nombre': 'Punta de Teatinos'},
        ],
    },
]


PARES_COMBINADOS_LEGADO = [
    {
        'combinada': 'Avenida del Mar y La Pampa',
        'primera_nombre': 'Avenida del Mar',
        'primera_dir': 'Av. del Mar 2500, La Serena',
        'segunda_nombre': 'La Pampa',
        'segunda_dir': 'Av. Balmaceda Sector La Pampa, La Serena',
        'keyword_segunda': 'pampa',
    },
    {
        'combinada': 'La Antena y La Florida',
        'primera_nombre': 'La Antena',
        'primera_dir': 'Sector La Antena, La Serena',
        'segunda_nombre': 'La Florida',
        'segunda_dir': 'Sector La Florida, La Serena',
        'keyword_segunda': 'florida',
    },
]


def _siguiente_codigo(Model, prefijo, ancho=3, using='default'):
    qs = Model.objects.using(using)
    existentes = set(qs.values_list('codigo', flat=True))
    n = qs.count() + 1
    while f"{prefijo}-{n:0{ancho}d}" in existentes:
        n += 1
    return f"{prefijo}-{n:0{ancho}d}"


def _separar_delegaciones_legado(apps_or_models, using='default'):
    Delegacion = apps_or_models['Delegacion']
    Territorio = apps_or_models['Territorio']
    Funcionario = apps_or_models['Funcionario']
    JuntaVecinos = apps_or_models['JuntaVecinos']
    Hito = apps_or_models['Hito']
    Actividad = apps_or_models['Actividad']
    GestionSocial = apps_or_models['GestionSocial']
    TuboCarta = apps_or_models['TuboCarta']

    usuarios_demo_fijos = {'admin', 'delegado', 'funcionario', 'verificador', 'supervisor', 'admin_sgr'}

    for par in PARES_COMBINADOS_LEGADO:
        del_combo = Delegacion.objects.using(using).filter(nombre__iexact=par['combinada']).first()
        if not del_combo:
            for d in Delegacion.objects.using(using).all():
                nom_low = (d.nombre or '').lower()
                if par['primera_nombre'].lower() in nom_low and par['segunda_nombre'].lower() in nom_low:
                    del_combo = d
                    break

        if not del_combo:
            continue

        nombre_original_combo = del_combo.nombre
        kw = par['keyword_segunda'].lower()

        del_segunda = Delegacion.objects.using(using).filter(nombre__iexact=par['segunda_nombre']).first()
        if not del_segunda:
            del_segunda = Delegacion.objects.using(using).create(
                codigo=_siguiente_codigo(Delegacion, 'DEL', 3, using=using),
                nombre=par['segunda_nombre'],
                direccion=par['segunda_dir'],
                activa=True,
            )

        del_primera = (
            Delegacion.objects.using(using)
            .filter(nombre__iexact=par['primera_nombre'])
            .exclude(pk=del_combo.pk)
            .first()
        )
        fusionar_y_borrar_combo = del_primera is not None
        if not del_primera:
            del_combo.nombre = par['primera_nombre']
            if not del_combo.direccion or kw in del_combo.direccion.lower():
                del_combo.direccion = par['primera_dir']
            del_combo.save(using=using, update_fields=['nombre', 'direccion'])
            del_primera = del_combo

        for t in Territorio.objects.using(using).filter(delegacion_id=del_combo.pk):
            if kw in (t.nombre or '').lower():
                t.delegacion_id = del_segunda.pk
                t.save(using=using, update_fields=['delegacion'])
            elif fusionar_y_borrar_combo:
                t.delegacion_id = del_primera.pk
                t.save(using=using, update_fields=['delegacion'])

        territorios_segunda_ids = set(
            Territorio.objects.using(using)
            .filter(delegacion_id=del_segunda.pk)
            .values_list('pk', flat=True)
        )

        for j in JuntaVecinos.objects.using(using).filter(delegacion_id=del_combo.pk):
            if j.territorio_id in territorios_segunda_ids or kw in (j.nombre or '').lower():
                j.delegacion_id = del_segunda.pk
                j.save(using=using, update_fields=['delegacion'])
            elif fusionar_y_borrar_combo:
                j.delegacion_id = del_primera.pk
                j.save(using=using, update_fields=['delegacion'])

        for h in Hito.objects.using(using).filter(delegacion_id=del_combo.pk):
            if h.territorio_id in territorios_segunda_ids or kw in (h.nombre or '').lower():
                h.delegacion_id = del_segunda.pk
                h.save(using=using, update_fields=['delegacion'])
            elif fusionar_y_borrar_combo:
                h.delegacion_id = del_primera.pk
                h.save(using=using, update_fields=['delegacion'])

        funcs_combo = list(
            Funcionario.objects.using(using)
            .filter(delegacion_id=del_combo.pk)
            .select_related('user')
            .order_by('id')
        )
        movidos_a_segunda = 0
        candidatos_secundarios = []
        for f in funcs_combo:
            username_low = (f.user.username or '').lower() if f.user_id else ''
            es_demo = username_low in usuarios_demo_fijos or (f.user_id and f.user.is_superuser)
            acts_f = list(
                Actividad.objects.using(using)
                .filter(funcionario_autor_id=f.pk)
                .values_list('territorio_id', flat=True)
            ) + list(
                GestionSocial.objects.using(using)
                .filter(asistente_social_id=f.pk)
                .values_list('territorio_id', flat=True)
            )
            en_segunda = sum(1 for tid in acts_f if tid in territorios_segunda_ids)
            en_primera = len(acts_f) - en_segunda
            if not es_demo and en_segunda > en_primera:
                f.delegacion_id = del_segunda.pk
                f.save(using=using, update_fields=['delegacion'])
                movidos_a_segunda += 1
            else:
                if fusionar_y_borrar_combo:
                    f.delegacion_id = del_primera.pk
                    f.save(using=using, update_fields=['delegacion'])
                if not es_demo:
                    candidatos_secundarios.append(f)

        if (
            movidos_a_segunda == 0
            and candidatos_secundarios
            and not Funcionario.objects.using(using).filter(delegacion_id=del_segunda.pk).exists()
            and len(funcs_combo) > 1
        ):
            f_mover = candidatos_secundarios[-1]
            f_mover.delegacion_id = del_segunda.pk
            f_mover.save(using=using, update_fields=['delegacion'])

        for c in TuboCarta.objects.using(using).filter(delegacion_id=del_combo.pk).select_related('responsable_seguimiento'):
            texto_carta = f"{c.remitente} {c.destinatario} {c.asunto} {c.materia}".lower()
            resp_en_segunda = bool(
                c.responsable_seguimiento_id and c.responsable_seguimiento.delegacion_id == del_segunda.pk
            )
            nueva_del = del_segunda if ((kw in texto_carta) or resp_en_segunda) else del_primera
            c.delegacion_id = nueva_del.pk
            if c.destinatario and nombre_original_combo.lower() in c.destinatario.lower():
                c.destinatario = re.sub(
                    re.escape(nombre_original_combo),
                    nueva_del.nombre,
                    c.destinatario,
                    flags=re.IGNORECASE,
                )
            c.save(using=using, update_fields=['delegacion', 'destinatario'])

        if fusionar_y_borrar_combo:
            del_combo.delete(using=using)


def sincronizar_catalogos_institucionales(apps=None, using='default'):
    """
    Sincroniza de forma idempotente Roles, Cargos, Delegaciones y Territorios
    definidos en este módulo hacia la base de datos activa.
    """
    if apps is not None:
        modelos = {
            'Delegacion': apps.get_model('sgr', 'Delegacion'),
            'Territorio': apps.get_model('sgr', 'Territorio'),
            'Cargo': apps.get_model('sgr', 'Cargo'),
            'Rol': apps.get_model('sgr', 'Rol'),
            'Funcionario': apps.get_model('sgr', 'Funcionario'),
            'JuntaVecinos': apps.get_model('sgr', 'JuntaVecinos'),
            'Hito': apps.get_model('sgr', 'Hito'),
            'Actividad': apps.get_model('sgr', 'Actividad'),
            'GestionSocial': apps.get_model('sgr', 'GestionSocial'),
            'TuboCarta': apps.get_model('sgr', 'TuboCarta'),
        }
    else:
        from .models import (
            Delegacion, Territorio, Cargo, Rol, Funcionario,
            JuntaVecinos, Hito, Actividad, GestionSocial, TuboCarta,
        )
        modelos = {
            'Delegacion': Delegacion,
            'Territorio': Territorio,
            'Cargo': Cargo,
            'Rol': Rol,
            'Funcionario': Funcionario,
            'JuntaVecinos': JuntaVecinos,
            'Hito': Hito,
            'Actividad': Actividad,
            'GestionSocial': GestionSocial,
            'TuboCarta': TuboCarta,
        }

    Delegacion = modelos['Delegacion']
    Territorio = modelos['Territorio']
    Cargo = modelos['Cargo']
    Rol = modelos['Rol']
    JuntaVecinos = modelos['JuntaVecinos']
    Hito = modelos['Hito']

    # 1. Roles oficiales del sistema (4 roles fijos)
    for cod_rol, _etiqueta, desc_permisos in ROLES_OFICIALES:
        rol_obj = Rol.objects.using(using).filter(nombre=cod_rol).first()
        if not rol_obj:
            Rol.objects.using(using).create(
                codigo=_siguiente_codigo(Rol, 'ROL', 2, using=using),
                nombre=cod_rol,
                permisos=desc_permisos,
                activo=True,
            )
        else:
            cambios = []
            if not rol_obj.activo:
                rol_obj.activo = True
                cambios.append('activo')
            if not (rol_obj.permisos or '').strip():
                rol_obj.permisos = desc_permisos
                cambios.append('permisos')
            if cambios:
                rol_obj.save(using=using, update_fields=cambios)

    # 2. Cargos oficiales municipales (sin duplicar alias ya existentes)
    for cfg_cargo in CARGOS_OFICIALES:
        nombre_cargo = cfg_cargo['nombre']
        aliases = cfg_cargo.get('aliases', ())
        cargo_obj = Cargo.objects.using(using).filter(nombre__iexact=nombre_cargo).first()
        if not cargo_obj and aliases:
            for alias in aliases:
                cargo_obj = Cargo.objects.using(using).filter(nombre__iexact=alias).first()
                if cargo_obj:
                    break
        if not cargo_obj:
            Cargo.objects.using(using).create(
                codigo=_siguiente_codigo(Cargo, 'CAR', 3, using=using),
                nombre=nombre_cargo,
                descripcion=cfg_cargo.get('descripcion', ''),
                activo=True,
            )
        else:
            cambios = []
            if not cargo_obj.activo:
                cargo_obj.activo = True
                cambios.append('activo')
            if not (cargo_obj.descripcion or '').strip() and cfg_cargo.get('descripcion'):
                cargo_obj.descripcion = cfg_cargo['descripcion']
                cambios.append('descripcion')
            if cambios:
                cargo_obj.save(using=using, update_fields=cambios)

    # 3. Separar delegaciones combinadas heredadas (si aún existieran)
    _separar_delegaciones_legado(modelos, using=using)

    # 4. Delegaciones oficiales reales y todos sus territorios
    for cfg_del in DELEGACIONES_OFICIALES:
        nombre_del = cfg_del['nombre']
        dir_del = cfg_del['direccion']
        aliases_del = cfg_del.get('aliases', ())

        del_obj = Delegacion.objects.using(using).filter(nombre__iexact=nombre_del).first()
        if not del_obj and aliases_del:
            for alias in aliases_del:
                candidato = Delegacion.objects.using(using).filter(nombre__iexact=alias).first()
                if candidato:
                    candidato.nombre = nombre_del
                    if not (candidato.direccion or '').strip():
                        candidato.direccion = dir_del
                    candidato.activa = True
                    candidato.save(using=using, update_fields=['nombre', 'direccion', 'activa'])
                    del_obj = candidato
                    break

        if not del_obj:
            del_obj = Delegacion.objects.using(using).create(
                codigo=_siguiente_codigo(Delegacion, 'DEL', 3, using=using),
                nombre=nombre_del,
                direccion=dir_del,
                activa=True,
            )
        else:
            cambios = []
            if not del_obj.activa:
                del_obj.activa = True
                cambios.append('activa')
            if not (del_obj.direccion or '').strip():
                del_obj.direccion = dir_del
                cambios.append('direccion')
            if cambios:
                del_obj.save(using=using, update_fields=cambios)

        for cfg_ter in cfg_del['territorios']:
            nom_ter = cfg_ter['nombre']
            aliases_ter = cfg_ter.get('aliases', ())
            ter_obj = Territorio.objects.using(using).filter(
                delegacion_id=del_obj.pk,
                nombre__iexact=nom_ter,
            ).first()
            if not ter_obj and aliases_ter:
                for alias_t in aliases_ter:
                    ter_obj = Territorio.objects.using(using).filter(
                        delegacion_id=del_obj.pk,
                        nombre__iexact=alias_t,
                    ).first()
                    if ter_obj:
                        break
            if not ter_obj:
                Territorio.objects.using(using).create(
                    codigo=_siguiente_codigo(Territorio, 'TER', 3, using=using),
                    nombre=nom_ter,
                    descripcion=f"Sector territorial {nom_ter} — Delegación {nombre_del}",
                    delegacion_id=del_obj.pk,
                    activo=True,
                )
            elif not ter_obj.activo:
                ter_obj.activo = True
                ter_obj.save(using=using, update_fields=['activo'])

    # 5. Consistencia final de delegaciones en JJVV e Hitos según su territorio
    for j in JuntaVecinos.objects.using(using).select_related('territorio').all():
        if j.territorio_id and j.delegacion_id != j.territorio.delegacion_id:
            j.delegacion_id = j.territorio.delegacion_id
            j.save(using=using, update_fields=['delegacion'])

    for h in Hito.objects.using(using).select_related('territorio').all():
        if h.territorio_id and h.delegacion_id != h.territorio.delegacion_id:
            h.delegacion_id = h.territorio.delegacion_id
            h.save(using=using, update_fields=['delegacion'])
