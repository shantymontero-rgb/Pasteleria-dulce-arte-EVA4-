from django.db import models
from django.contrib.auth.models import User
from inventory.models import Receta
import uuid

class Cliente(models.Model):
    nombre = models.CharField(max_length=150)
    telefono = models.CharField(max_length=20)
    email = models.EmailField(blank=True, null=True)
    direccion = models.CharField(max_length=255)

    def __str__(self):
        return f"{self.nombre} ({self.telefono})"

    class Meta:
        verbose_name = "Cliente"
        verbose_name_plural = "Clientes"


class Pedido(models.Model):
    ESTADOS_KANBAN = [
        ('RECIBIDO', 'Recibido'),
        ('EN_PREPARACION', 'En Preparación'),
        ('HORNEADO_DECORADO', 'Horneado / Decorado'),
        ('CONTROL_CALIDAD', 'Control de Calidad'),
        ('LISTO', 'Listo para Entrega'),
    ]

    folio = models.CharField(max_length=20, unique=True, editable=False)
    cliente = models.ForeignKey(Cliente, on_delete=models.PROTECT, related_name='pedidos')
    receta = models.ForeignKey(Receta, on_delete=models.PROTECT, related_name='pedidos')
    descripcion_personalizada = models.TextField(help_text="Detalles del diseño, colores, dedicatorias")
    porciones = models.PositiveIntegerField(default=10)
    monto_total = models.DecimalField(max_digits=10, decimal_places=2)
    fecha_entrega = models.DateTimeField(help_text="Fecha y hora requerida por el cliente")
    estado = models.CharField(max_length=25, choices=ESTADOS_KANBAN, default='RECIBIDO')
    insumos_descontados = models.BooleanField(default=False, help_text="Indica si el BOM ya fue descontado de bodega")
    creado_el = models.DateTimeField(auto_now_add=True)
    actualizado_el = models.DateTimeField(auto_now=True)

    def save(self, *args, **kwargs):
        if not self.folio:
            self.folio = f"PED-{uuid.uuid4().hex[:6].upper()}"
        super().save(*args, **kwargs)

    def __str__(self):
        return f"{self.folio} - {self.cliente.nombre} [{self.get_estado_display()}]"

    class Meta:
        verbose_name = "Pedido"
        verbose_name_plural = "Pedidos (Trazabilidad Cocina)"


class Despacho(models.Model):
    ESTADOS_DESPACHO = [
        ('PENDIENTE', 'Pendiente de Salida'),
        ('EN_RUTA', 'En Ruta de Reparto'),
        ('ENTREGADO', 'Entregado con Éxito'),
    ]

    pedido = models.OneToOneField(Pedido, on_delete=models.CASCADE, related_name='despacho')
    repartidor = models.ForeignKey(User, on_delete=models.SET_NULL, null=True, blank=True, related_name='rutas_asignadas')
    direccion_despacho = models.CharField(max_length=255)
    estado = models.CharField(max_length=20, choices=ESTADOS_DESPACHO, default='PENDIENTE')
    comprobante_foto = models.ImageField(upload_to='comprobantes/', blank=True, null=True)
    fecha_salida = models.DateTimeField(blank=True, null=True)
    fecha_entrega_real = models.DateTimeField(blank=True, null=True)
    observaciones = models.TextField(blank=True, null=True)

    def __str__(self):
        return f"Despacho {self.pedido.folio} - {self.get_estado_display()}"

    class Meta:
        verbose_name = "Ruta de Despacho"
        verbose_name_plural = "Rutas de Despacho"

# Create your models here.
