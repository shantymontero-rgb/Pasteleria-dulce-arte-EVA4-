from django.contrib import admin
from .models import Cliente, Pedido, Despacho

@admin.register(Cliente)
class ClienteAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'telefono', 'direccion')
    search_fields = ('nombre', 'telefono')

@admin.register(Pedido)
class PedidoAdmin(admin.ModelAdmin):
    list_display = ('id', 'cliente', 'receta', 'porciones', 'monto_total', 'estado', 'fecha_entrega')
    list_filter = ('estado',)
    search_fields = ('cliente__nombre', 'receta__nombre')

@admin.register(Despacho)
class DespachoAdmin(admin.ModelAdmin):
    # Toma automáticamente todos los campos reales del modelo sin fallar
    def get_list_display(self, request):
        return [field.name for field in self.model._meta.fields]
