from django.urls import reverse, NoReverseMatch


def _safe_reverse(name):
    try:
        return reverse(name)
    except NoReverseMatch:
        return '/'


def tour_context(request):
    """
    Inyecta la configuración del Tour Virtual Progresivo y del Centro de Ayuda
    por niveles en todas las vistas autenticadas que extienden de base.html.
    """
    if not getattr(request, 'user', None) or not request.user.is_authenticated:
        return {'sgr_tour_config': None}

    user = request.user
    func = getattr(user, 'funcionario', None)

    if func:
        nombre = func.nombre_completo
        rol = 'Desarrollador / Administrador' if user.is_superuser and not func.roles.exists() else func.etiqueta_roles
        cargo = func.cargo.nombre
        delegacion = 'Todas las Delegaciones' if (user.is_superuser or func.es_admin) else func.delegacion.nombre
        vistos = func.tutoriales_vistos if isinstance(func.tutoriales_vistos, dict) else {}
        permisos = {
            'is_superuser': bool(user.is_superuser),
            'es_admin': bool(func.es_admin),
            'es_solo_funcionario': bool(func.es_solo_funcionario),
            'puede_asignar_metas': bool(user.is_superuser or func.puede_asignar_metas),
            'puede_operar_flujos': bool(user.is_superuser or func.puede_operar_flujos),
            'puede_verificar': bool(user.is_superuser or func.puede_verificar),
            'puede_ver_reportes': bool(user.is_superuser or func.puede_ver_reportes),
            'puede_gestionar_usuarios': bool(user.is_superuser or func.puede_gestionar_usuarios),
        }
    else:
        nombre = user.get_full_name().strip() or user.username
        rol = 'Desarrollador / Superusuario' if user.is_superuser else 'Usuario SGR'
        cargo = 'Administrador de Plataforma' if user.is_superuser else 'Usuario'
        delegacion = 'Todas las Delegaciones'
        vistos = request.session.get('sgr_tutoriales_vistos', {})
        if not isinstance(vistos, dict):
            vistos = {}
        permisos = {
            'is_superuser': bool(user.is_superuser),
            'es_admin': bool(user.is_superuser),
            'es_solo_funcionario': False,
            'puede_asignar_metas': bool(user.is_superuser),
            'puede_operar_flujos': bool(user.is_superuser),
            'puede_verificar': bool(user.is_superuser),
            'puede_ver_reportes': bool(user.is_superuser),
            'puede_gestionar_usuarios': bool(user.is_superuser),
        }

    resolver = getattr(request, 'resolver_match', None)
    url_name = resolver.url_name if resolver else ''

    rutas = {
        'dashboard_inicio': _safe_reverse('dashboard_inicio'),
        'dashboard_cumplimiento': _safe_reverse('dashboard_cumplimiento'),
        'dashboard_aprobadas': _safe_reverse('dashboard_aprobadas'),
        'dashboard_pendientes': _safe_reverse('dashboard_pendientes'),
        'dashboard_vencidos': _safe_reverse('dashboard_vencidos'),
        'asignacion_metas': _safe_reverse('asignacion_metas'),
        'actividades_list': _safe_reverse('actividades_list'),
        'seguimiento_list': _safe_reverse('seguimiento_list'),
        'tubo_compromisos': _safe_reverse('tubo_compromisos'),
        'tubo_cartas': _safe_reverse('tubo_cartas'),
        'gestiones_sociales': _safe_reverse('gestiones_sociales'),
        'hitos_list': _safe_reverse('hitos_list'),
        'bandeja_verificacion': _safe_reverse('bandeja_verificacion'),
        'reportes_bitacora': _safe_reverse('reportes_bitacora'),
        'vecinos_list': _safe_reverse('vecinos_list'),
        'juntas_list': _safe_reverse('juntas_list'),
        'funcionarios_list': _safe_reverse('funcionarios_list'),
        'admin_sgr_home': _safe_reverse('admin_sgr_home'),
    }

    return {
        'sgr_tour_config': {
            'usuario': {
                'nombre': nombre,
                'rol': rol,
                'cargo': cargo,
                'delegacion': delegacion,
            },
            'permisos': permisos,
            'url_name': url_name,
            'vistos': vistos,
            'endpoints': {
                'marcar': _safe_reverse('api_tutorial_marcar'),
                'reiniciar': _safe_reverse('api_tutorial_reiniciar'),
            },
            'rutas': rutas,
        }
    }
