from django.shortcuts import redirect
from django.urls import reverse


class PrimerAccesoMiddleware:
    """
    Obliga a todo funcionario con credencial temporal (debe_cambiar_clave=True)
    a definir su contraseña definitiva antes de poder navegar por el SGR.
    """
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        if request.user.is_authenticated:
            func = getattr(request.user, 'funcionario', None)
            if func and func.debe_cambiar_clave:
                rutas_permitidas = [
                    reverse('cambiar_clave_obligatorio'),
                    reverse('logout'),
                    reverse('politica_privacidad'),
                ]
                if request.path not in rutas_permitidas and not request.path.startswith('/static/'):
                    return redirect('cambiar_clave_obligatorio')

        return self.get_response(request)


class SeguridadSesionNoCacheMiddleware:
    """
    Impide que el navegador almacene en caché páginas autenticadas del SGR,
    evitando que al cerrar la ventana o usar el botón 'Atrás' tras cerrar sesión
    se muestre información sensible almacenada en memoria del navegador.
    """
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        response = self.get_response(request)
        if getattr(request, 'user', None) and request.user.is_authenticated:
            if not request.path.startswith('/static/'):
                response['Cache-Control'] = 'no-store, no-cache, must-revalidate, max-age=0, private'
                response['Pragma'] = 'no-cache'
                response['Expires'] = '0'
        return response


class CabecerasSeguridadSGRMiddleware:
    """
    Inyecta cabeceras HTTP de endurecimiento OWASP y Norma Técnica DS N° 7/2023:
    - Content-Security-Policy (anti-XSS permitiendo recursos institucionales y CDNs verificados)
    - X-Content-Type-Options: nosniff (anti MIME-sniffing)
    - Referrer-Policy: strict-origin-when-cross-origin
    - Permissions-Policy (bloqueo de cámara, micrófono, geolocalización y pagos)
    """
    CSP_POLICY = (
        "default-src 'self'; "
        "script-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net; "
        "style-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net https://fonts.googleapis.com; "
        "font-src 'self' data: https://cdn.jsdelivr.net https://fonts.gstatic.com; "
        "img-src 'self' data: blob:; "
        "frame-src 'self' blob:; "
        "object-src 'self'; "
        "connect-src 'self' https://cdn.jsdelivr.net; "
        "frame-ancestors 'self'; "
        "base-uri 'self'; "
        "form-action 'self';"
    )

    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        response = self.get_response(request)
        response.setdefault('X-Content-Type-Options', 'nosniff')
        response.setdefault('Referrer-Policy', 'strict-origin-when-cross-origin')
        response.setdefault(
            'Permissions-Policy',
            'camera=(), microphone=(), geolocation=(), payment=(), usb=()'
        )
        content_type = (response.get('Content-Type') or '').lower()
        if 'text/html' in content_type:
            response.setdefault('Content-Security-Policy', self.CSP_POLICY)
        return response
