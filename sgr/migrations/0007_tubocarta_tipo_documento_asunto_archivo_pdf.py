# Generated for SGR TuboCarta PDF/Escrita enhancement

from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0006_funcionario_tutoriales_vistos'),
    ]

    operations = [
        migrations.AddField(
            model_name='tubocarta',
            name='archivo_pdf',
            field=models.FileField(blank=True, null=True, upload_to='cartas_pdf/%Y/%m/', verbose_name='Archivo PDF de la Carta'),
        ),
        migrations.AddField(
            model_name='tubocarta',
            name='asunto',
            field=models.CharField(blank=True, default='', max_length=200, verbose_name='Asunto / Motivo'),
        ),
        migrations.AddField(
            model_name='tubocarta',
            name='tipo_documento',
            field=models.CharField(choices=[('ESCRITA', 'Carta Escrita (Texto)'), ('PDF', 'Documento PDF Adjunto')], default='ESCRITA', max_length=10, verbose_name='Formato de la Carta'),
        ),
        migrations.AlterField(
            model_name='tubocarta',
            name='materia',
            field=models.TextField(blank=True, default='', verbose_name='Contenido / Cuerpo de la Carta'),
        ),
    ]
