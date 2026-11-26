from rest_framework import viewsets
from .models import Insumo, Receta
from .serializers import InsumoSerializer, RecetaSerializer

class InsumoViewSet(viewsets.ModelViewSet):
    queryset = Insumo.objects.all().order_by('nombre')
    serializer_class = InsumoSerializer

class RecetaViewSet(viewsets.ModelViewSet):
    queryset = Receta.objects.all().order_by('nombre')
    serializer_class = RecetaSerializer

# Create your views here.
