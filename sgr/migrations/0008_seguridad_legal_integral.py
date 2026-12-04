# Generated for SGR Legal & Cybersecurity Compliance (Ley 19.628, 21.719, 21.663, 21.180, DS 7/2023)

from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0007_tubocarta_tipo_documento_asunto_archivo_pdf'),
    ]

    operations = [
        migrations.AddField(
            model_name='bitacoraauditoria',
            name='ip_origen',
            field=models.GenericIPAddressField(blank=True, null=True),
        ),
        migrations.AddField(
            model_name='bitacoraauditoria',
            name='nivel',
            field=models.CharField(choices=[('INFO', 'Informativo'), ('ADVERTENCIA', 'Advertencia'), ('ALERTA', 'Alerta de Seguridad'), ('CRITICO', 'Incidente Crítico')], default='INFO', max_length=15),
        ),
        migrations.AddField(
            model_name='bitacoraauditoria',
            name='user_agent',
            field=models.CharField(blank=True, default='', max_length=255),
        ),
        migrations.AddField(
            model_name='evidencia',
            name='hash_sha256',
            field=models.CharField(blank=True, default='', editable=False, max_length=64),
        ),
        migrations.AddField(
            model_name='funcionario',
            name='acepto_confidencialidad',
            field=models.BooleanField(default=False, editable=False),
        ),
        migrations.AddField(
            model_name='funcionario',
            name='codigo_mfa',
            field=models.CharField(blank=True, editable=False, max_length=6, null=True),
        ),
        migrations.AddField(
            model_name='funcionario',
            name='codigo_mfa_expiracion',
            field=models.DateTimeField(blank=True, editable=False, null=True),
        ),
        migrations.AddField(
            model_name='funcionario',
            name='fecha_confidencialidad',
            field=models.DateTimeField(blank=True, editable=False, null=True),
        ),
        migrations.AddField(
            model_name='funcionario',
            name='mfa_habilitado',
            field=models.BooleanField(default=False, verbose_name='Doble Factor (MFA por Correo)'),
        ),
        migrations.AddField(
            model_name='tubocarta',
            name='hash_sha256',
            field=models.CharField(blank=True, default='', editable=False, max_length=64),
        ),
        migrations.AddField(
            model_name='vecino',
            name='anonimizado',
            field=models.BooleanField(default=False, editable=False),
        ),
        migrations.AddField(
            model_name='vecino',
            name='bloqueo_datos',
            field=models.BooleanField(default=False, verbose_name='Datos bloqueados temporalmente (Derecho de Bloqueo ARCOPB)'),
        ),
        migrations.AddField(
            model_name='vecino',
            name='consentimiento_datos',
            field=models.BooleanField(default=True, verbose_name='Constancia de licitud y aviso de privacidad (Ley 19.628 / 21.719)'),
        ),
        migrations.AddField(
            model_name='vecino',
            name='fecha_anonimizacion',
            field=models.DateTimeField(blank=True, editable=False, null=True),
        ),
        migrations.AddField(
            model_name='vecino',
            name='fecha_consentimiento',
            field=models.DateTimeField(blank=True, null=True),
        ),
    ]
