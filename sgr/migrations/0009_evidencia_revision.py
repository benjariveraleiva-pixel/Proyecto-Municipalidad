# Generated for SGR Per-Stage Evidence Verification & Historical Backfill

from django.db import migrations, models
import django.db.models.deletion


def aprobar_evidencias_historicas(apps, schema_editor):
    Evidencia = apps.get_model('sgr', 'Evidencia')
    evidencias_cerradas = Evidencia.objects.filter(
        actividad__estado_verificacion__in=['APROBADA_PONDERA', 'APROBADA_NO_PONDERA']
    ).select_related('actividad')
    for ev in evidencias_cerradas:
        ev.estado_revision = 'APROBADA'
        ev.revisado_por_id = ev.actividad.verificado_por_id
        ev.fecha_revision = ev.actividad.fecha_verificacion
        ev.save(update_fields=['estado_revision', 'revisado_por', 'fecha_revision'])


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0008_seguridad_legal_integral'),
    ]

    operations = [
        migrations.AddField(
            model_name='evidencia',
            name='estado_revision',
            field=models.CharField(
                choices=[
                    ('PENDIENTE', 'Pendiente de Revisión'),
                    ('APROBADA', 'Aprobada'),
                    ('OBSERVADA', 'Solicita Antecedentes'),
                    ('RECHAZADA', 'Rechazada'),
                ],
                default='PENDIENTE',
                max_length=25,
            ),
        ),
        migrations.AddField(
            model_name='evidencia',
            name='fecha_revision',
            field=models.DateTimeField(blank=True, null=True),
        ),
        migrations.AddField(
            model_name='evidencia',
            name='observacion_revision',
            field=models.TextField(blank=True, default=''),
        ),
        migrations.AddField(
            model_name='evidencia',
            name='revisado_por',
            field=models.ForeignKey(
                blank=True,
                null=True,
                on_delete=django.db.models.deletion.SET_NULL,
                related_name='evidencias_revisadas',
                to='sgr.funcionario',
            ),
        ),
        migrations.RunPython(aprobar_evidencias_historicas, migrations.RunPython.noop),
    ]
