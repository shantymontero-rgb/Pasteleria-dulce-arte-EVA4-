from django.db import models
from decimal import Decimal

class Insumo(models.Model):
    UNIDADES = [
        ('g', 'Gramos'),
        ('kg', 'Kilogramos'),
        ('ml', 'Mililitros'),
        ('l', 'Litros'),
        ('un', 'Unidades'),
    ]

    nombre = models.CharField(max_length=120, unique=True)
    unidad_medida = models.CharField(max_length=5, choices=UNIDADES)
    stock_actual = models.DecimalField(max_digits=10, decimal_places=2, default=Decimal('0.00'))
    stock_minimo = models.DecimalField(max_digits=10, decimal_places=2, default=Decimal('5.00'))
    costo_unitario = models.DecimalField(max_digits=10, decimal_places=2, default=Decimal('0.00'))

    def __str__(self):
        return f"{self.nombre} ({self.stock_actual} {self.unidad_medida})"

    class Meta:
        verbose_name = "Insumo"
        verbose_name_plural = "Insumos (Bodega)"


class Receta(models.Model):
    nombre = models.CharField(max_length=150, unique=True)
    descripcion = models.TextField(blank=True, null=True)
    tiempo_estimado_min = models.PositiveIntegerField(help_text="Tiempo de elaboración en minutos")
    precio_base = models.DecimalField(max_digits=10, decimal_places=2)

    def __str__(self):
        return self.nombre

    class Meta:
        verbose_name = "Receta"
        verbose_name_plural = "Recetas (Catálogo Base)"


class RecetaInsumo(models.Model):
    """
    Lista de Materiales (BOM): Define qué insumos y en qué cantidad
    se requieren exactamente para preparar una receta.
    """
    receta = models.ForeignKey(Receta, on_delete=models.CASCADE, related_name='materiales')
    insumo = models.ForeignKey(Insumo, on_delete=models.CASCADE, related_name='utilizado_en')
    cantidad = models.DecimalField(max_digits=10, decimal_places=2, help_text="Cantidad requerida según unidad del insumo")

    def __str__(self):
        return f"{self.cantidad} {self.insumo.unidad_medida} de {self.insumo.nombre} para {self.receta.nombre}"

    class Meta:
        verbose_name = "Material de Receta (BOM)"
        verbose_name_plural = "Lista de Materiales (BOM)"
        unique_together = ('receta', 'insumo')

# Create your models here.
