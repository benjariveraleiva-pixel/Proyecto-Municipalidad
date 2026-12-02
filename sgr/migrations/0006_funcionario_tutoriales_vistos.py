# Generated manually for SGR Virtual Tour Onboarding

from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0005_actividad_entidad_reparacion_and_more'),
    ]

    operations = [
        migrations.AddField(
            model_name='funcionario',
            name='tutoriales_vistos',
            field=models.JSONField(blank=True, default=dict, editable=False),
        ),
    ]
