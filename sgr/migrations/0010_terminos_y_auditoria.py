# Generated for SGR Mandatory Terms & Conditions (Existing Users Backfill) and Full Audit Trail

from django.db import migrations, models
from django.utils import timezone


def marcar_terminos_existentes_y_bitacora(apps, schema_editor):
    Funcionario = apps.get_model('sgr', 'Funcionario')
    BitacoraAuditoria = apps.get_model('sgr', 'BitacoraAuditoria')
    ahora = timezone.now()

    # Todos los usuarios ya creados en el sistema se dan por aceptados en Términos y Condiciones
    for func in Funcionario.objects.filter(acepto_confidencialidad=False):
        func.acepto_confidencialidad = True
        if not func.fecha_confidencialidad:
            func.fecha_confidencialidad = ahora
        func.save(update_fields=['acepto_confidencialidad', 'fecha_confidencialidad'])

    # Asegurar fecha_confidencialidad para quienes ya tenían acepto_confidencialidad=True
    for func in Funcionario.objects.filter(acepto_confidencialidad=True, fecha_confidencialidad__isnull=True):
        func.fecha_confidencialidad = ahora
        func.save(update_fields=['fecha_confidencialidad'])

    # Completar actor_etiqueta en registros históricos de BitacoraAuditoria (sin disparar PermissionDenied usando update)
    for b in BitacoraAuditoria.objects.filter(actor_etiqueta='').select_related('usuario', 'usuario__user'):
        if b.usuario_id:
            u_obj = getattr(b.usuario, 'user', None)
            nom = f"{b.usuario.nombres} {b.usuario.apellidos}".strip()
            if u_obj and u_obj.is_superuser:
                etq = f"{nom} (Superusuario · @{u_obj.username})"
            else:
                etq = nom
        elif 'admin_sgr' in (b.detalle or '').lower() or 'admin desarrollador' in (b.modulo or '').lower() or 'superusuario' in (b.modulo or '').lower():
            etq = 'Superusuario (@admin_sgr)'
        else:
            etq = 'Sistema'
        BitacoraAuditoria.objects.filter(pk=b.pk).update(actor_etiqueta=etq[:160])


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0009_evidencia_revision'),
    ]

    operations = [
        migrations.AddField(
            model_name='bitacoraauditoria',
            name='actor_etiqueta',
            field=models.CharField(blank=True, default='', max_length=160),
        ),
        migrations.RunPython(marcar_terminos_existentes_y_bitacora, migrations.RunPython.noop),
    ]
