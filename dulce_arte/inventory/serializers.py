from rest_framework import serializers
from .models import Insumo, Receta, RecetaInsumo

class InsumoSerializer(serializers.ModelSerializer):
    class Meta:
        model = Insumo
        fields = '__all__'

class RecetaInsumoSerializer(serializers.ModelSerializer):
    insumo_nombre = serializers.ReadOnlyField(source='insumo.nombre')
    insumo_unidad = serializers.ReadOnlyField(source='insumo.unidad_medida')

    class Meta:
        model = RecetaInsumo
        fields = ['id', 'insumo', 'insumo_nombre', 'insumo_unidad', 'cantidad']

class RecetaSerializer(serializers.ModelSerializer):
    materiales = RecetaInsumoSerializer(many=True, read_only=True)

    class Meta:
        model = Receta
        fields = ['id', 'nombre', 'descripcion', 'tiempo_estimado_min', 'precio_base', 'materiales']
