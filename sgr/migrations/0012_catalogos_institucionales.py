# Generated to synchronize code-defined institutional catalogs
# (7 real delegations of La Serena, 66 territories, official cargos and 4 system roles)

from django.db import migrations


def aplicar_catalogos_institucionales(apps, schema_editor):
    from sgr.catalogo_institucional import sincronizar_catalogos_institucionales
    sincronizar_catalogos_institucionales(apps=apps, using=schema_editor.connection.alias)


class Migration(migrations.Migration):

    dependencies = [
        ('sgr', '0011_separar_delegaciones'),
    ]

    operations = [
        migrations.RunPython(aplicar_catalogos_institucionales, migrations.RunPython.noop),
    ]
