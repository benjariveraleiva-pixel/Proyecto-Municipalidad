from django.apps import AppConfig
from django.db.models.signals import post_migrate


def _sincronizar_catalogos_post_migrate(sender, **kwargs):
    if getattr(sender, 'name', None) != 'sgr':
        return
    apps = kwargs.get('apps')
    using = kwargs.get('using', 'default')
    try:
        from .catalogo_institucional import sincronizar_catalogos_institucionales
        sincronizar_catalogos_institucionales(apps=apps, using=using)
    except Exception:
        pass


class SgrConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'sgr'

    def ready(self):
        post_migrate.connect(_sincronizar_catalogos_post_migrate, sender=self)
