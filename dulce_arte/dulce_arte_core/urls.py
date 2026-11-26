from orders.views import gestion_web, bodega_web
from django.contrib import admin
from django.urls import path, include
from rest_framework.routers import DefaultRouter

from inventory.views import InsumoViewSet, RecetaViewSet
from orders.views import (
    ClienteViewSet,
    PedidoViewSet,
    DespachoViewSet,
    kanban_view,
    actualizar_estado_pedido
)

router = DefaultRouter()
router.register(r'insumos', InsumoViewSet)
router.register(r'recetas', RecetaViewSet)
router.register(r'clientes', ClienteViewSet)
router.register(r'pedidos', PedidoViewSet)
router.register(r'despachos', DespachoViewSet)

urlpatterns = [
    path('admin/', admin.site.urls),
    path('gestion/', gestion_web, name='gestion_web'),
    path('bodega/', bodega_web, name='bodega_web'),
    path('', kanban_view, name='kanban'),
    path('pedidos/<int:pedido_id>/actualizar/', actualizar_estado_pedido, name='actualizar_estado_pedido'),
    path('api/', include(router.urls)),
]
