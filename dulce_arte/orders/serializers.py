from rest_framework import serializers
from .models import Cliente, Pedido, Despacho
from inventory.serializers import RecetaSerializer

class ClienteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Cliente
        fields = '__all__'

class DespachoSerializer(serializers.ModelSerializer):
    repartidor_nombre = serializers.ReadOnlyField(source='repartidor.username')

    class Meta:
        model = Despacho
        fields = '__all__'

class PedidoSerializer(serializers.ModelSerializer):
    cliente_detalle = ClienteSerializer(source='cliente', read_only=True)
    receta_detalle = RecetaSerializer(source='receta', read_only=True)
    despacho = DespachoSerializer(read_only=True)

    class Meta:
        model = Pedido
        fields = '__all__'
