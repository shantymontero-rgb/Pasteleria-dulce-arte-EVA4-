from django.contrib import admin
from .models import Insumo, Receta, RecetaInsumo

class RecetaInsumoInline(admin.TabularInline):
    model = RecetaInsumo
    extra = 1
    verbose_name = "Insumo / Material requerido (BOM)"
    verbose_name_plural = "Lista de Materiales de la Receta (BOM)"

@admin.register(Insumo)
class InsumoAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'stock_con_unidad', 'stock_minimo_con_unidad', 'costo_unitario')
    search_fields = ('nombre',)
    list_filter = ('unidad_medida',)

    def stock_con_unidad(self, obj):
        return f"{obj.stock_actual} {obj.get_unidad_medida_display()}"
    stock_con_unidad.short_description = "Stock Disponible"

    def stock_minimo_con_unidad(self, obj):
        return f"{obj.stock_minimo} {obj.get_unidad_medida_display()}"
    stock_minimo_con_unidad.short_description = "Stock Mínimo"

@admin.register(Receta)
class RecetaAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'tiempo_estimado_min', 'precio_base')
    search_fields = ('nombre',)
    inlines = [RecetaInsumoInline]

@admin.register(RecetaInsumo)
class RecetaInsumoAdmin(admin.ModelAdmin):
    list_display = ('receta', 'insumo', 'cantidad')
    list_filter = ('receta', 'insumo')
