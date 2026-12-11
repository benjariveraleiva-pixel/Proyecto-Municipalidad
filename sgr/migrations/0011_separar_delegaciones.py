# Generated to separate combined municipal delegations into individual sectors
# (Avenida del Mar, La Pampa, La Antena, La Florida — never two sectors merged)

import re
from django.db import migrations


def _siguiente_codigo(Model, prefijo):
    existentes = set(Model.objects.values_list('codigo', flat=True))
    n = Model.objects.count() + 1
    while f"{prefijo}-{n:03d}" in existentes:
        n += 1
    return f"{prefijo}-{n:03d}"


def separar_delegaciones_combinadas(apps, schema_editor):
    Delegacion = apps.get_model('sgr', 'Delegacion')
    Territorio = apps.get_model('sgr', 'Territorio')
    Funcionario = apps.get_model('sgr', 'Funcionario')
    JuntaVecinos = apps.get_model('sgr', 'JuntaVecinos')
    Hito = apps.get_model('sgr', 'Hito')
    Actividad = apps.get_model('sgr', 'Actividad')
    GestionSocial = apps.get_model('sgr', 'GestionSocial')
    TuboCarta = apps.get_model('sgr', 'TuboCarta')

    pares = [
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

    usuarios_demo_fijos = {'admin', 'delegado', 'funcionario', 'verificador', 'supervisor', 'admin_sgr'}

    for par in pares:
        # 1. Buscar la delegación combinada (exacta o que contenga ambos sectores)
        del_combo = Delegacion.objects.filter(nombre__iexact=par['combinada']).first()
        if not del_combo:
            for d in Delegacion.objects.all():
                nom_low = (d.nombre or '').lower()
                if par['primera_nombre'].lower() in nom_low and par['segunda_nombre'].lower() in nom_low:
                    del_combo = d
                    break

        if not del_combo:
            continue

        nombre_original_combo = del_combo.nombre
        kw = par['keyword_segunda'].lower()

        # 2. Crear o recuperar la segunda delegación independiente (La Pampa / La Florida)
        del_segunda = Delegacion.objects.filter(nombre__iexact=par['segunda_nombre']).first()
        if not del_segunda:
            del_segunda = Delegacion.objects.create(
                codigo=_siguiente_codigo(Delegacion, 'DEL'),
                nombre=par['segunda_nombre'],
                direccion=par['segunda_dir'],
                activa=True,
            )

        # 3. Renombrar la delegación combinada a la primera (o fusionar si ya existía)
        del_primera = Delegacion.objects.filter(
            nombre__iexact=par['primera_nombre']
        ).exclude(pk=del_combo.pk).first()

        fusionar_y_borrar_combo = del_primera is not None
        if not del_primera:
            del_combo.nombre = par['primera_nombre']
            if not del_combo.direccion or kw in del_combo.direccion.lower():
                del_combo.direccion = par['primera_dir']
            del_combo.save(update_fields=['nombre', 'direccion'])
            del_primera = del_combo

        # 4. Separar los territorios correspondientes hacia la segunda delegación
        for t in Territorio.objects.filter(delegacion_id=del_combo.pk):
            if kw in (t.nombre or '').lower():
                t.delegacion_id = del_segunda.pk
                t.save(update_fields=['delegacion'])
            elif fusionar_y_borrar_combo:
                t.delegacion_id = del_primera.pk
                t.save(update_fields=['delegacion'])

        # Asegurar que la segunda delegación cuente con al menos un territorio activo
        if not Territorio.objects.filter(delegacion_id=del_segunda.pk).exists():
            Territorio.objects.create(
                codigo=_siguiente_codigo(Territorio, 'TER'),
                nombre=par['segunda_nombre'],
                descripcion=f"Territorio del sector {par['segunda_nombre']}",
                delegacion_id=del_segunda.pk,
                activo=True,
            )

        territorios_segunda_ids = set(
            Territorio.objects.filter(delegacion_id=del_segunda.pk).values_list('pk', flat=True)
        )

        # 5. Sincronizar Juntas de Vecinos e Hitos según su territorio real
        for j in JuntaVecinos.objects.filter(delegacion_id=del_combo.pk):
            if j.territorio_id in territorios_segunda_ids or kw in (j.nombre or '').lower():
                j.delegacion_id = del_segunda.pk
                j.save(update_fields=['delegacion'])
            elif fusionar_y_borrar_combo:
                j.delegacion_id = del_primera.pk
                j.save(update_fields=['delegacion'])

        for h in Hito.objects.filter(delegacion_id=del_combo.pk):
            if h.territorio_id in territorios_segunda_ids or kw in (h.nombre or '').lower():
                h.delegacion_id = del_segunda.pk
                h.save(update_fields=['delegacion'])
            elif fusionar_y_borrar_combo:
                h.delegacion_id = del_primera.pk
                h.save(update_fields=['delegacion'])

        # 6. Redistribuir funcionarios según mayoría de actividades/casos en el segundo sector
        funcs_combo = list(
            Funcionario.objects.filter(delegacion_id=del_combo.pk).select_related('user').order_by('id')
        )
        movidos_a_segunda = 0
        candidatos_secundarios = []

        for f in funcs_combo:
            username_low = (f.user.username or '').lower() if f.user_id else ''
            es_demo = username_low in usuarios_demo_fijos or (f.user_id and f.user.is_superuser)

            acts_f = list(
                Actividad.objects.filter(funcionario_autor_id=f.pk).values_list('territorio_id', flat=True)
            ) + list(
                GestionSocial.objects.filter(asistente_social_id=f.pk).values_list('territorio_id', flat=True)
            )
            en_segunda = sum(1 for tid in acts_f if tid in territorios_segunda_ids)
            en_primera = len(acts_f) - en_segunda

            if not es_demo and en_segunda > en_primera:
                f.delegacion_id = del_segunda.pk
                f.save(update_fields=['delegacion'])
                movidos_a_segunda += 1
            else:
                if fusionar_y_borrar_combo:
                    f.delegacion_id = del_primera.pk
                    f.save(update_fields=['delegacion'])
                if not es_demo:
                    candidatos_secundarios.append(f)

        # Si nadie tuvo mayoría estricta en la segunda delegación, mover al último funcionario no-demo
        if movidos_a_segunda == 0 and candidatos_secundarios and not Funcionario.objects.filter(delegacion_id=del_segunda.pk).exists():
            if len(funcs_combo) > 1:
                f_mover = candidatos_secundarios[-1]
                f_mover.delegacion_id = del_segunda.pk
                f_mover.save(update_fields=['delegacion'])

        # 7. Actualizar cartas del Tubo y limpiar referencias al nombre antiguo combinado
        for c in TuboCarta.objects.filter(delegacion_id=del_combo.pk).select_related('responsable_seguimiento'):
            texto_carta = f"{c.remitente} {c.destinatario} {c.asunto} {c.materia}".lower()
            resp_en_segunda = bool(
                c.responsable_seguimiento_id and c.responsable_seguimiento.delegacion_id == del_segunda.pk
            )
            va_a_segunda = (kw in texto_carta) or resp_en_segunda
            nueva_del = del_segunda if va_a_segunda else del_primera

            c.delegacion_id = nueva_del.pk
            if c.destinatario and nombre_original_combo.lower() in c.destinatario.lower():
                c.destinatario = re.sub(
                    re.escape(nombre_original_combo),
                    nueva_del.nombre,
                    c.destinatario,
                    flags=re.IGNORECASE,
                )
            c.save(update_fields=['delegacion', 'destinatario'])

        # 8. Si hubo fusión contra una delegación preexistente, eliminar la antigua combinada
        if fusionar_y_borrar_combo:
            del_combo.delete()

    # Limpieza final de consistencia: toda JJVV e Hito debe coincidir con la delegación de su territorio
    for j in JuntaVecinos.objects.select_related('territorio').all():
        if j.territorio_id and j.delegacion_id != j.territorio.delegacion_id:
            j.delegacion_id = j.territorio.delegacion_id
            j.save(update_fields=['delegacion'])

    for h in Hito.objects.select_related('territorio').all():
        if h.territorio_id and h.delegacion_id != h.territorio.delegacion_id:
            h.delegacion_id = h.territorio.delegacion_id
            h.save(update_fields=['delegacion'])


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0010_terminos_y_auditoria'),
    ]

    operations = [
        migrations.RunPython(separar_delegaciones_combinadas, migrations.RunPython.noop),
    ]
