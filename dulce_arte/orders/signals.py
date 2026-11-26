from django.db.models.signals import post_save
from django.dispatch import receiver
from django.db import transaction
from .models import Pedido, Despacho

@receiver(post_save, sender=Pedido)
def procesar_cambio_estado_pedido(sender, instance, created, **kwargs):
    # Regla 1: Descuento automático de insumos mediante BOM
    estados_en_cocina = ['EN_PREPARACION', 'HORNEADO_DECORADO', 'CONTROL_CALIDAD', 'LISTO']

    if instance.estado in estados_en_cocina and not instance.insumos_descontados:
        with transaction.atomic():
            materiales = instance.receta.materiales.select_related('insumo').all()
            for mat in materiales:
                insumo = mat.insumo
                # Se descuenta la cantidad requerida por la receta
                insumo.stock_actual -= mat.cantidad
                insumo.save()

            # Marcamos que los insumos ya fueron descontados para evitar doble rebaja
            Pedido.objects.filter(pk=instance.pk).update(insumos_descontados=True)
            instance.insumos_descontados = True

    # Regla 2: Generar ruta de despacho automática al estar Listo
    if instance.estado == 'LISTO':
        Despacho.objects.get_or_create(
            pedido=instance,
            defaults={
                'direccion_despacho': instance.cliente.direccion,
                'estado': 'PENDIENTE'
            }
        )
