from django.urls import path
from .views import kanban_view, actualizar_estado_pedido

urlpatterns = [
    path('', kanban_view, name='kanban'),
    path('pedidos/<int:pedido_id>/actualizar/', actualizar_estado_pedido, name='actualizar_estado'),
]
