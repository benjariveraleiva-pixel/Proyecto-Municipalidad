import os
from django import forms
from django.contrib.auth.models import User
from .security_utils import validar_archivo_seguro, EXTENSIONES_EVIDENCIA, EXTENSIONES_PDF
from .models import (
    AsignacionMeta, Actividad, TuboCarta, Vecino,
    JuntaVecinos, Hito, Funcionario, Rol, Evidencia,
    Delegacion, Territorio, Cargo
)


class AsignacionMetaForm(forms.ModelForm):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['funcionario'].queryset = Funcionario.objects.filter(user__is_superuser=False).order_by('nombres')

    class Meta:
        model = AsignacionMeta
        fields = ['funcionario', 'meta', 'trimestre', 'cantidad_objetivo', 'ponderacion', 'observacion', 'activa']
        widgets = {
            'funcionario': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'meta': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'trimestre': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'cantidad_objetivo': forms.NumberInput(attrs={'class': 'form-control form-control-sm', 'min': '1', 'placeholder': 'Ej: 45'}),
            'ponderacion': forms.NumberInput(attrs={'class': 'form-control form-control-sm', 'step': '0.5', 'min': '1', 'max': '100', 'placeholder': 'Ej: 25.0'}),
            'observacion': forms.Textarea(attrs={'class': 'form-control form-control-sm', 'rows': 2, 'placeholder': 'Observación opcional...'}),
            'activa': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
        }


class CompromisoTuboForm(forms.ModelForm):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['responsable_tubo'].queryset = Funcionario.objects.filter(estado='ACTIVO', user__is_superuser=False).order_by('nombres')
        self.fields['territorio'].queryset = Territorio.objects.filter(activo=True).select_related('delegacion').order_by('delegacion__nombre', 'nombre')

    class Meta:
        model = Actividad
        fields = [
            'fecha_actividad', 'meta_asignada', 'tipo_actividad', 'descripcion',
            'origen', 'solicitante_nombre', 'solicitante_rut', 'solicitante_telefono',
            'territorio', 'responsable_tubo', 'area_apoyo', 'fecha_compromiso'
        ]
        widgets = {
            'fecha_actividad': forms.DateInput(attrs={'type': 'date', 'class': 'form-control form-control-sm'}),
            'meta_asignada': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'tipo_actividad': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Salida a terreno / Solicitud JJVV'}),
            'descripcion': forms.Textarea(attrs={'class': 'form-control form-control-sm', 'rows': 2}),
            'origen': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'solicitante_nombre': forms.TextInput(attrs={'class': 'form-control form-control-sm'}),
            'solicitante_rut': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': '12.345.678-9'}),
            'solicitante_telefono': forms.TextInput(attrs={'class': 'form-control form-control-sm'}),
            'territorio': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'responsable_tubo': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'area_apoyo': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: DISERCO / Tránsito'}),
            'fecha_compromiso': forms.DateInput(attrs={'type': 'date', 'class': 'form-control form-control-sm'}),
        }

    def clean(self):
        cleaned = super().clean()
        f_act = cleaned.get('fecha_actividad')
        f_comp = cleaned.get('fecha_compromiso')
        if f_act and f_comp and f_comp < f_act:
            self.add_error(
                'fecha_compromiso',
                'La fecha de compromiso no puede ser anterior a la fecha de la actividad.'
            )
        return cleaned


class TuboCartaForm(forms.ModelForm):
    class Meta:
        model = TuboCarta
        fields = [
            'numero_carta', 'fecha_ingreso', 'remitente', 'destinatario',
            'telefono', 'tipo_documento', 'asunto', 'materia', 'archivo_pdf',
            'delegacion', 'responsable_seguimiento',
            'area_derivada', 'fecha_respuesta_compromiso'
        ]
        widgets = {
            'numero_carta': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: OF-2026-120'}),
            'fecha_ingreso': forms.DateInput(attrs={'type': 'date', 'class': 'form-control form-control-sm'}),
            'remitente': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Nombre o institución remitente'}),
            'destinatario': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Alcaldía / Delegación'}),
            'telefono': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: +56 9 1234 5678'}),
            'tipo_documento': forms.RadioSelect(),
            'asunto': forms.TextInput(attrs={
                'class': 'form-control form-control-sm',
                'placeholder': 'Ej: Solicitud de luminarias, requerimiento de poda, oficio de coordinación...'
            }),
            'materia': forms.Textarea(attrs={
                'class': 'form-control form-control-sm',
                'rows': 6,
                'placeholder': 'Redacte aquí el cuerpo completo de la carta u oficio...'
            }),
            'archivo_pdf': forms.ClearableFileInput(attrs={
                'class': 'form-control form-control-sm',
                'accept': '.pdf,application/pdf'
            }),
            'delegacion': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'responsable_seguimiento': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'area_derivada': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Operaciones / SECPLAN'}),
            'fecha_respuesta_compromiso': forms.DateInput(attrs={'type': 'date', 'class': 'form-control form-control-sm'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['delegacion'].queryset = Delegacion.objects.filter(activa=True).order_by('nombre')
        self.fields['responsable_seguimiento'].queryset = Funcionario.objects.filter(estado='ACTIVO', user__is_superuser=False).order_by('nombres')
        self.fields['asunto'].required = False
        self.fields['materia'].required = False
        self.fields['archivo_pdf'].required = False

    def clean(self):
        cleaned = super().clean()
        tipo = cleaned.get('tipo_documento') or 'ESCRITA'
        materia = (cleaned.get('materia') or '').strip()
        archivo = cleaned.get('archivo_pdf')

        if tipo == 'ESCRITA':
            if not materia:
                self.add_error(
                    'materia',
                    'Debe redactar el contenido de la carta cuando selecciona el formato Carta Escrita.'
                )
            cleaned['archivo_pdf'] = None
        elif tipo == 'PDF':
            if not archivo:
                self.add_error(
                    'archivo_pdf',
                    'Debe adjuntar un archivo PDF cuando selecciona el formato Documento PDF.'
                )
            else:
                try:
                    validar_archivo_seguro(archivo, extensiones_permitidas=EXTENSIONES_PDF, max_mb=15)
                except forms.ValidationError as exc:
                    self.add_error('archivo_pdf', exc)
            cleaned['materia'] = materia

        f_ing = cleaned.get('fecha_ingreso')
        f_resp = cleaned.get('fecha_respuesta_compromiso')
        if f_ing and f_resp and f_resp < f_ing:
            self.add_error(
                'fecha_respuesta_compromiso',
                'La fecha de respuesta comprometida no puede ser anterior a la fecha de ingreso.'
            )
        return cleaned


class VecinoForm(forms.ModelForm):
    class Meta:
        model = Vecino
        fields = [
            'rut', 'nombres', 'apellidos', 'telefono', 'correo', 'direccion',
            'territorio', 'activo', 'consentimiento_datos', 'bloqueo_datos'
        ]
        widgets = {
            'rut': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Ej: 12.345.678-9'}),
            'nombres': forms.TextInput(attrs={'class': 'form-control'}),
            'apellidos': forms.TextInput(attrs={'class': 'form-control'}),
            'telefono': forms.TextInput(attrs={'class': 'form-control', 'placeholder': '+569...'}),
            'correo': forms.EmailInput(attrs={'class': 'form-control', 'placeholder': 'Opcional (correo@ejemplo.cl)'}),
            'direccion': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Ej: Av. Francisco de Aguirre 450, La Serena', 'required': True}),
            'territorio': forms.Select(attrs={'class': 'form-select', 'data-sgr-live-select': 'true', 'data-placeholder': 'Buscar territorio o delegación...'}),
            'activo': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
            'consentimiento_datos': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
            'bloqueo_datos': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['territorio'].queryset = Territorio.objects.filter(activo=True).select_related('delegacion').order_by('delegacion__nombre', 'nombre')
        self.fields['correo'].required = False
        self.fields['correo'].label = "Correo (Opcional)"
        self.fields['direccion'].required = True
        self.fields['direccion'].label = "Dirección *"

    def clean_direccion(self):
        direccion = (self.cleaned_data.get('direccion') or '').strip()
        if not direccion:
            raise forms.ValidationError("La dirección del vecino es obligatoria.")
        return direccion


class JuntaVecinosForm(forms.ModelForm):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['delegacion'].queryset = Delegacion.objects.filter(activa=True).order_by('nombre')
        self.fields['territorio'].queryset = Territorio.objects.filter(activo=True).select_related('delegacion').order_by('delegacion__nombre', 'nombre')

    class Meta:
        model = JuntaVecinos
        fields = ['nombre', 'direccion', 'delegacion', 'territorio', 'fecha_constitucion', 'activa']
        widgets = {
            'nombre': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Ej: JJVV Las Violetas'}),
            'direccion': forms.TextInput(attrs={'class': 'form-control'}),
            'delegacion': forms.Select(attrs={'class': 'form-select', 'data-sgr-live-select': 'true', 'data-placeholder': 'Buscar delegación...'}),
            'territorio': forms.Select(attrs={'class': 'form-select', 'data-sgr-live-select': 'true', 'data-placeholder': 'Buscar territorio o delegación...'}),
            'fecha_constitucion': forms.DateInput(attrs={'type': 'date', 'class': 'form-control'}),
            'activa': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
        }


class HitoForm(forms.ModelForm):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['delegacion'].queryset = Delegacion.objects.filter(activa=True).order_by('nombre')
        self.fields['territorio'].queryset = Territorio.objects.filter(activo=True).select_related('delegacion').order_by('delegacion__nombre', 'nombre')
        self.fields['responsables'].queryset = Funcionario.objects.filter(estado='ACTIVO', user__is_superuser=False).order_by('nombres')

    class Meta:
        model = Hito
        fields = ['nombre', 'descripcion', 'periodicidad', 'fecha_inicio', 'fecha_termino', 'delegacion', 'territorio', 'responsables', 'estado']
        widgets = {
            'nombre': forms.TextInput(attrs={'class': 'form-control'}),
            'descripcion': forms.Textarea(attrs={'class': 'form-control', 'rows': 2}),
            'periodicidad': forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Ej: Anual'}),
            'fecha_inicio': forms.DateInput(attrs={'type': 'date', 'class': 'form-control'}),
            'fecha_termino': forms.DateInput(attrs={'type': 'date', 'class': 'form-control'}),
            'delegacion': forms.Select(attrs={'class': 'form-select', 'data-sgr-live-select': 'true', 'data-placeholder': 'Buscar delegación...'}),
            'territorio': forms.Select(attrs={'class': 'form-select', 'data-sgr-live-select': 'true', 'data-placeholder': 'Buscar territorio o delegación...'}),
            'responsables': forms.SelectMultiple(attrs={'class': 'form-select'}),
            'estado': forms.Select(attrs={'class': 'form-select'}),
        }

    def clean(self):
        cleaned = super().clean()
        f_ini = cleaned.get('fecha_inicio')
        f_fin = cleaned.get('fecha_termino')
        if f_ini and f_fin and f_fin < f_ini:
            self.add_error(
                'fecha_termino',
                'La fecha de término del hito no puede ser anterior a la fecha de inicio.'
            )
        return cleaned


class FuncionarioCreateForm(forms.ModelForm):
    username = forms.CharField(
        label="Nombre de Usuario Institucional",
        max_length=150,
        widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Ej: jperezo'})
    )
    roles = forms.ModelMultipleChoiceField(
        queryset=Rol.objects.filter(activo=True),
        widget=forms.SelectMultiple(attrs={'class': 'form-select', 'size': '4'}),
        help_text="Mantenga presionado Ctrl (o Cmd) para seleccionar múltiples roles."
    )

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['cargo'].queryset = Cargo.objects.filter(activo=True).order_by('nombre')
        self.fields['delegacion'].queryset = Delegacion.objects.filter(activa=True).order_by('nombre')
        self.fields['roles'].queryset = Rol.objects.filter(activo=True).order_by('nombre')

    class Meta:
        model = Funcionario
        fields = ['rut', 'nombres', 'apellidos', 'correo', 'telefono', 'cargo', 'delegacion', 'roles', 'mfa_habilitado']
        widgets = {
            'rut': forms.TextInput(attrs={'class': 'form-control', 'placeholder': '12.345.678-9'}),
            'nombres': forms.TextInput(attrs={'class': 'form-control'}),
            'apellidos': forms.TextInput(attrs={'class': 'form-control'}),
            'correo': forms.EmailInput(attrs={'class': 'form-control', 'placeholder': 'correo@laserena.cl'}),
            'telefono': forms.TextInput(attrs={'class': 'form-control'}),
            'cargo': forms.Select(attrs={'class': 'form-select'}),
            'delegacion': forms.Select(attrs={'class': 'form-select'}),
            'mfa_habilitado': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
        }

    def clean_username(self):
        username = self.cleaned_data.get('username')
        if User.objects.filter(username=username).exists():
            raise forms.ValidationError("Este nombre de usuario ya está en uso en el sistema.")
        return username

    def clean_correo(self):
        correo = self.cleaned_data.get('correo')
        if User.objects.filter(email=correo).exists() or Funcionario.objects.filter(correo=correo).exists():
            raise forms.ValidationError("Este correo institucional ya se encuentra registrado.")
        return correo


class FuncionarioUpdateForm(forms.ModelForm):
    roles = forms.ModelMultipleChoiceField(
        queryset=Rol.objects.filter(activo=True),
        widget=forms.SelectMultiple(attrs={'class': 'form-select', 'size': '4'}),
        help_text="Mantenga presionado Ctrl (o Cmd) para seleccionar múltiples roles."
    )

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['cargo'].queryset = Cargo.objects.filter(activo=True).order_by('nombre')
        self.fields['delegacion'].queryset = Delegacion.objects.filter(activa=True).order_by('nombre')
        self.fields['roles'].queryset = Rol.objects.filter(activo=True).order_by('nombre')

    class Meta:
        model = Funcionario
        fields = ['rut', 'nombres', 'apellidos', 'correo', 'telefono', 'cargo', 'delegacion', 'roles', 'estado', 'mfa_habilitado']
        widgets = {
            'rut': forms.TextInput(attrs={'class': 'form-control'}),
            'nombres': forms.TextInput(attrs={'class': 'form-control'}),
            'apellidos': forms.TextInput(attrs={'class': 'form-control'}),
            'correo': forms.EmailInput(attrs={'class': 'form-control'}),
            'telefono': forms.TextInput(attrs={'class': 'form-control'}),
            'cargo': forms.Select(attrs={'class': 'form-select'}),
            'delegacion': forms.Select(attrs={'class': 'form-select'}),
            'estado': forms.Select(attrs={'class': 'form-select'}),
            'mfa_habilitado': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
        }

    def clean_correo(self):
        correo = self.cleaned_data.get('correo')
        if Funcionario.objects.filter(correo=correo).exclude(pk=self.instance.pk).exists():
            raise forms.ValidationError("Este correo institucional ya está asignado a otro funcionario.")
        if User.objects.filter(email=correo).exclude(pk=self.instance.user_id).exists():
            raise forms.ValidationError("Este correo ya pertenece a otra cuenta de usuario.")
        return correo


class ActividadRegistroForm(forms.ModelForm):
    archivo_evidencia = forms.FileField(
        required=False,
        label="Adjuntar Evidencia del Problema (Foto o PDF)",
        widget=forms.ClearableFileInput(attrs={'class': 'form-control form-control-sm'})
    )
    observacion_evidencia = forms.CharField(
        required=False,
        label="Descripción del archivo adjunto",
        widget=forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Fotografía en terreno del problema / Acta'})
    )

    class Meta:
        model = Actividad
        fields = [
            'fecha_actividad', 'meta_asignada', 'hito', 'tipo_actividad',
            'origen', 'tipo_solicitante', 'vecino_solicitante', 'junta_solicitante',
            'solicitante_nombre', 'solicitante_rut', 'solicitante_telefono',
            'territorio', 'descripcion',
            'ingresa_al_tubo', 'responsable_tubo', 'area_apoyo', 'fecha_compromiso'
        ]
        widgets = {
            'fecha_actividad': forms.DateInput(attrs={'type': 'date', 'class': 'form-control form-control-sm'}),
            'meta_asignada': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'hito': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'tipo_actividad': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Problema luminarias / Operativo terreno'}),
            'origen': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'tipo_solicitante': forms.Select(attrs={'class': 'form-select form-select-sm', 'id': 'id_tipo_solicitante'}),
            'vecino_solicitante': forms.Select(attrs={'class': 'form-select form-select-sm d-none'}),
            'junta_solicitante': forms.Select(attrs={'class': 'form-select form-select-sm', 'id': 'id_junta_solicitante'}),
            'solicitante_nombre': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Nombre vecino u organización'}),
            'solicitante_rut': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': '12.345.678-9'}),
            'solicitante_telefono': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': '+569...'}),
            'territorio': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'descripcion': forms.Textarea(attrs={'class': 'form-control form-control-sm', 'rows': 2, 'placeholder': 'Detalle la solicitud o gestión realizada...'}),
            'ingresa_al_tubo': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
            'responsable_tubo': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'area_apoyo': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Empresa Eléctrica / DISERCO'}),
            'fecha_compromiso': forms.DateInput(attrs={'type': 'date', 'class': 'form-control form-control-sm'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['hito'].required = False
        self.fields['hito'].empty_label = "--- Sin hito asociado (Opcional) ---"
        self.fields['vecino_solicitante'].required = False
        self.fields['vecino_solicitante'].empty_label = "--- Sin vecino registrado (Opcional) ---"
        self.fields['vecino_solicitante'].queryset = Vecino.objects.filter(activo=True, anonimizado=False, bloqueo_datos=False).order_by('rut')
        self.fields['vecino_solicitante'].label_from_instance = lambda obj: f"{obj.rut} · {obj.nombre_completo}"
        self.fields['junta_solicitante'].required = False
        self.fields['junta_solicitante'].empty_label = "--- Seleccione Junta de Vecinos ---"
        self.fields['junta_solicitante'].queryset = JuntaVecinos.objects.filter(activa=True).select_related('territorio').order_by('nombre')
        self.fields['solicitante_nombre'].required = False
        self.fields['territorio'].queryset = Territorio.objects.filter(activo=True).select_related('delegacion').order_by('delegacion__nombre', 'nombre')
        self.fields['responsable_tubo'].required = False
        self.fields['responsable_tubo'].queryset = Funcionario.objects.filter(estado='ACTIVO', user__is_superuser=False).order_by('nombres')

    def clean_archivo_evidencia(self):
        archivo = self.cleaned_data.get('archivo_evidencia')
        if archivo:
            validar_archivo_seguro(archivo, extensiones_permitidas=EXTENSIONES_EVIDENCIA, max_mb=15)
        return archivo

    def clean(self):
        cleaned = super().clean()
        tipo_sol = cleaned.get('tipo_solicitante')
        junta = cleaned.get('junta_solicitante')
        nombre = (cleaned.get('solicitante_nombre') or '').strip()

        if tipo_sol == 'JUNTA':
            if not junta:
                self.add_error('junta_solicitante', "Debe seleccionar una Junta de Vecinos.")
            else:
                cleaned['vecino_solicitante'] = None
                if not nombre:
                    cleaned['solicitante_nombre'] = junta.nombre
        else:
            cleaned['junta_solicitante'] = None
            if not nombre:
                self.add_error('solicitante_nombre', "Debe indicar el nombre del solicitante.")

        f_act = cleaned.get('fecha_actividad')
        f_comp = cleaned.get('fecha_compromiso')
        if f_act and f_comp and f_comp < f_act:
            self.add_error(
                'fecha_compromiso',
                'La fecha de compromiso no puede ser anterior a la fecha de la actividad.'
            )

        return cleaned



class ActividadEditarForm(forms.ModelForm):
    class Meta:
        model = Actividad
        fields = [
            'fecha_actividad', 'meta_asignada', 'hito', 'tipo_actividad',
            'origen', 'tipo_solicitante', 'vecino_solicitante', 'junta_solicitante',
            'solicitante_nombre', 'solicitante_rut', 'solicitante_telefono',
            'territorio', 'descripcion',
            'ingresa_al_tubo', 'responsable_tubo', 'area_apoyo', 'fecha_compromiso'
        ]
        widgets = {
            'fecha_actividad': forms.DateInput(attrs={'type': 'date', 'class': 'form-control'}),
            'meta_asignada': forms.Select(attrs={'class': 'form-select'}),
            'hito': forms.Select(attrs={'class': 'form-select'}),
            'tipo_actividad': forms.TextInput(attrs={'class': 'form-control'}),
            'origen': forms.Select(attrs={'class': 'form-select'}),
            'tipo_solicitante': forms.Select(attrs={'class': 'form-select'}),
            'vecino_solicitante': forms.Select(attrs={'class': 'form-select'}),
            'junta_solicitante': forms.Select(attrs={'class': 'form-select'}),
            'solicitante_nombre': forms.TextInput(attrs={'class': 'form-control'}),
            'solicitante_rut': forms.TextInput(attrs={'class': 'form-control'}),
            'solicitante_telefono': forms.TextInput(attrs={'class': 'form-control'}),
            'territorio': forms.Select(attrs={'class': 'form-select'}),
            'descripcion': forms.Textarea(attrs={'class': 'form-control', 'rows': 3}),
            'ingresa_al_tubo': forms.CheckboxInput(attrs={'class': 'form-check-input'}),
            'responsable_tubo': forms.Select(attrs={'class': 'form-select'}),
            'area_apoyo': forms.TextInput(attrs={'class': 'form-control'}),
            'fecha_compromiso': forms.DateInput(attrs={'type': 'date', 'class': 'form-control'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['hito'].required = False
        self.fields['vecino_solicitante'].required = False
        self.fields['junta_solicitante'].required = False
        self.fields['vecino_solicitante'].queryset = Vecino.objects.filter(activo=True, anonimizado=False, bloqueo_datos=False).order_by('rut')
        self.fields['territorio'].queryset = Territorio.objects.filter(activo=True).select_related('delegacion').order_by('delegacion__nombre', 'nombre')
        self.fields['junta_solicitante'].queryset = JuntaVecinos.objects.filter(activa=True).order_by('nombre')
        self.fields['responsable_tubo'].queryset = Funcionario.objects.filter(estado='ACTIVO', user__is_superuser=False).order_by('nombres')

    def clean(self):
        cleaned = super().clean()
        tipo_sol = cleaned.get('tipo_solicitante')
        junta = cleaned.get('junta_solicitante')
        if tipo_sol == 'JUNTA':
            if not junta:
                self.add_error('junta_solicitante', "Debe seleccionar una Junta de Vecinos.")
            else:
                cleaned['vecino_solicitante'] = None
                if not (cleaned.get('solicitante_nombre') or '').strip():
                    cleaned['solicitante_nombre'] = junta.nombre
        else:
            cleaned['junta_solicitante'] = None

        f_act = cleaned.get('fecha_actividad')
        f_comp = cleaned.get('fecha_compromiso')
        if f_act and f_comp and f_comp < f_act:
            self.add_error(
                'fecha_compromiso',
                'La fecha de compromiso no puede ser anterior a la fecha de la actividad.'
            )
        return cleaned


class SubirEvidenciaForm(forms.ModelForm):
    class Meta:
        model = Evidencia
        fields = ['etapa', 'archivo', 'tipo_archivo', 'observacion']
        widgets = {
            'etapa': forms.Select(attrs={'class': 'form-select form-select-sm'}),
            'archivo': forms.ClearableFileInput(attrs={'class': 'form-control form-control-sm', 'required': True}),
            'tipo_archivo': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Ej: Fotografía / Acta de reunión'}),
            'observacion': forms.TextInput(attrs={'class': 'form-control form-control-sm', 'placeholder': 'Observación o detalle de la evidencia'}),
        }

    def clean_archivo(self):
        archivo = self.cleaned_data.get('archivo')
        if archivo:
            validar_archivo_seguro(archivo, extensiones_permitidas=EXTENSIONES_EVIDENCIA, max_mb=15)
        return archivo
    