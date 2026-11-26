import json
from decimal import Decimal
from django.shortcuts import render, get_object_or_404
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from rest_framework import viewsets
from .models import Cliente, Pedido, Despacho
from .serializers import ClienteSerializer, PedidoSerializer, DespachoSerializer

def kanban_view(request):
    # Excluye pedidos entregados o archivados del tablero
    pedidos = Pedido.objects.select_related('cliente', 'receta').exclude(estado__in=['ENTREGADO', 'FINALIZADO']).order_by('-id')
    for p in pedidos:
        p.monto_clp = f"${int(p.monto_total):,}".replace(",", ".")
    for p in pedidos:
        p.monto_clp = f"${int(p.monto_total):,}".replace(",", ".")
    return render(request, 'orders/kanban.html', {'pedidos': pedidos})

@csrf_exempt
def actualizar_estado_pedido(request, pedido_id):
    if request.method == 'POST':
        pedido = get_object_or_404(Pedido, id=pedido_id)
        nuevo_estado = request.POST.get('nuevo_estado')
        
        if not nuevo_estado and request.body:
            try:
                data = json.loads(request.body.decode('utf-8'))
                nuevo_estado = data.get('nuevo_estado')
            except Exception:
                pass

        if nuevo_estado:
            # Descuento BOM si avanza a EN_PREPARACION
            if nuevo_estado == 'EN_PREPARACION' and pedido.estado == 'RECIBIDO':
                if hasattr(pedido.receta, 'materiales'):
                    factor = Decimal(pedido.porciones) / Decimal('10')
                    for item in pedido.receta.materiales.select_related('insumo').all():
                        insumo = item.insumo
                        descuento = item.cantidad * factor
                        insumo.stock_actual = max(Decimal('0'), insumo.stock_actual - descuento)
                        insumo.save()

            pedido.estado = nuevo_estado
            pedido.save()
            return JsonResponse({'status': 'ok', 'nuevo_estado': nuevo_estado})
        
        return JsonResponse({'status': 'error', 'message': 'No se proporcionó nuevo_estado'}, status=400)
    return JsonResponse({'status': 'error', 'message': 'Método no permitido'}, status=405)

class ClienteViewSet(viewsets.ModelViewSet):
    queryset = Cliente.objects.all()
    serializer_class = ClienteSerializer

class PedidoViewSet(viewsets.ModelViewSet):
    queryset = Pedido.objects.all()
    serializer_class = PedidoSerializer

class DespachoViewSet(viewsets.ModelViewSet):
    queryset = Despacho.objects.all()
    serializer_class = DespachoSerializer


from django.utils import timezone
from django.shortcuts import get_object_or_404
from django.contrib.auth import get_user_model
from inventory.models import Insumo, Receta
from .models import Cliente, Pedido, Despacho

def gestion_web(request):
    mensaje = None
    User = get_user_model()
    if request.method == 'POST':
        accion = request.POST.get('accion')

        # --- PEDIDOS ---
        if accion == 'crear_pedido':
            cliente = get_object_or_404(Cliente, id=request.POST.get('cliente_id'))
            receta = get_object_or_404(Receta, id=request.POST.get('receta_id'))
            folio = f"DA-{Pedido.objects.count() + 1001}"
            Pedido.objects.create(
                folio=folio,
                cliente=cliente,
                receta=receta,
                porciones=int(request.POST.get('porciones', 20)),
                monto_total=request.POST.get('monto_total', 28000),
                fecha_entrega=request.POST.get('fecha_entrega') or timezone.now(),
                descripcion_personalizada=request.POST.get('descripcion', ''),
                estado=request.POST.get('estado', 'RECIBIDO')
            )
            mensaje = f"Pedido {folio} registrado correctamente."

        elif accion == 'editar_pedido':
            p = get_object_or_404(Pedido, id=request.POST.get('id'))
            p.porciones = int(request.POST.get('porciones', p.porciones))
            p.monto_total = request.POST.get('monto_total', p.monto_total)
            p.estado = request.POST.get('estado', p.estado)
            p.descripcion_personalizada = request.POST.get('descripcion', '')
            p.save()
            mensaje = f"Pedido {p.folio} actualizado."

        elif accion == 'eliminar_pedido':
            p = get_object_or_404(Pedido, id=request.POST.get('id'))
            folio = p.folio
            p.delete()
            mensaje = f"Pedido {folio} eliminado."

        # --- RECETAS ---
        elif accion == 'crear_receta':
            Receta.objects.create(
                nombre=request.POST.get('nombre'),
                descripcion=request.POST.get('descripcion', ''),
                tiempo_estimado_min=int(request.POST.get('tiempo', 90)),
                precio_base=request.POST.get('precio_base', 25000)
            )
            mensaje = "Nueva receta agregada al catálogo."

        elif accion == 'editar_receta':
            r = get_object_or_404(Receta, id=request.POST.get('id'))
            r.nombre = request.POST.get('nombre')
            r.descripcion = request.POST.get('descripcion', '')
            r.tiempo_estimado_min = int(request.POST.get('tiempo', r.tiempo_estimado_min))
            r.precio_base = request.POST.get('precio_base', r.precio_base)
            r.save()
            mensaje = f"Receta '{r.nombre}' actualizada."

        elif accion == 'eliminar_receta':
            r = get_object_or_404(Receta, id=request.POST.get('id'))
            r.delete()
            mensaje = "Receta eliminada del catálogo."

        # --- INSUMOS ---
        elif accion == 'crear_insumo':
            Insumo.objects.create(
                nombre=request.POST.get('nombre'),
                unidad_medida=request.POST.get('unidad_medida', 'kg'),
                stock_actual=request.POST.get('stock_actual', 0),
                stock_minimo=request.POST.get('stock_minimo', 1),
                costo_unitario=request.POST.get('costo_unitario', 1000)
            )
            mensaje = "Insumo registrado en bodega."

        elif accion == 'editar_insumo':
            i = get_object_or_404(Insumo, id=request.POST.get('id'))
            i.nombre = request.POST.get('nombre')
            i.unidad_medida = request.POST.get('unidad_medida', i.unidad_medida)
            i.stock_actual = request.POST.get('stock_actual', i.stock_actual)
            i.stock_minimo = request.POST.get('stock_minimo', i.stock_minimo)
            i.costo_unitario = request.POST.get('costo_unitario', i.costo_unitario)
            i.save()
            mensaje = f"Stock de '{i.nombre}' actualizado."

        elif accion == 'eliminar_insumo':
            i = get_object_or_404(Insumo, id=request.POST.get('id'))
            i.delete()
            mensaje = "Insumo eliminado de bodega."

        # --- CLIENTES ---
        elif accion == 'crear_cliente':
            Cliente.objects.create(
                nombre=request.POST.get('nombre'),
                telefono=request.POST.get('telefono', ''),
                email=request.POST.get('email', ''),
                direccion=request.POST.get('direccion', '')
            )
            mensaje = "Cliente registrado correctamente."

        elif accion == 'editar_cliente':
            c = get_object_or_404(Cliente, id=request.POST.get('id'))
            c.nombre = request.POST.get('nombre')
            c.telefono = request.POST.get('telefono', '')
            c.email = request.POST.get('email', '')
            c.direccion = request.POST.get('direccion', '')
            c.save()
            mensaje = f"Datos de '{c.nombre}' actualizados."

        elif accion == 'eliminar_cliente':
            c = get_object_or_404(Cliente, id=request.POST.get('id'))
            c.delete()
            mensaje = "Cliente eliminado."

        # --- DESPACHOS ---
        elif accion == 'crear_despacho':
            pedido = get_object_or_404(Pedido, id=request.POST.get('pedido_id'))
            repartidor = User.objects.filter(is_staff=True).first()
            Despacho.objects.update_or_create(
                pedido=pedido,
                defaults={
                    'repartidor': repartidor,
                    'direccion_despacho': request.POST.get('direccion_despacho') or pedido.cliente.direccion,
                    'estado': request.POST.get('estado', 'PENDIENTE'),
                    'observaciones': request.POST.get('observaciones', '')
                }
            )
            mensaje = f"Ruta de despacho asignada al pedido {pedido.folio}."

        elif accion == 'editar_despacho':
            d = get_object_or_404(Despacho, id=request.POST.get('id'))
            d.direccion_despacho = request.POST.get('direccion_despacho', d.direccion_despacho)
            d.estado = request.POST.get('estado', d.estado)
            d.observaciones = request.POST.get('observaciones', '')
            d.save()
            mensaje = f"Despacho del pedido {d.pedido.folio} actualizado."

        elif accion == 'eliminar_despacho':
            d = get_object_or_404(Despacho, id=request.POST.get('id'))
            d.delete()
            mensaje = "Ruta de despacho eliminada."

    pedidos = Pedido.objects.select_related('cliente', 'receta').order_by('-id')
    for p in pedidos:
        p.monto_clp = f"${int(p.monto_total):,}".replace(",", ".")

    recetas = Receta.objects.all().order_by('nombre')
    for r in recetas:
        r.precio_clp = f"${int(r.precio_base):,}".replace(",", ".")

    insumos = Insumo.objects.all().order_by('nombre')
    for i in insumos:
        i.costo_clp = f"${int(i.costo_unitario):,}".replace(",", ".")

    despachos = Despacho.objects.select_related('pedido', 'pedido__cliente').order_by('-id')
    despacho_estados = Despacho._meta.get_field('estado').choices

    context = {
        'pedidos': pedidos,
        'recetas': recetas,
        'insumos': insumos,
        'clientes': Cliente.objects.all().order_by('nombre'),
        'despachos': despachos,
        'estados_choices': Pedido._meta.get_field('estado').choices,
        'despacho_estados': despacho_estados,
        'mensaje': mensaje,
    }
    return render(request, 'orders/gestion.html', context)


def bodega_web(request):
    mensaje = None
    if request.method == 'POST':
        accion = request.POST.get('accion')
        if accion == 'crear_insumo':
            Insumo.objects.create(
                nombre=request.POST.get('nombre'),
                unidad_medida=request.POST.get('unidad_medida', 'kg'),
                stock_actual=request.POST.get('stock_actual', 0),
                stock_minimo=request.POST.get('stock_minimo', 1),
                costo_unitario=request.POST.get('costo_unitario', 1000)
            )
            mensaje = "Insumo creado en bodega."
        elif accion == 'editar_insumo':
            i = get_object_or_404(Insumo, id=request.POST.get('id'))
            i.nombre = request.POST.get('nombre')
            i.unidad_medida = request.POST.get('unidad_medida', i.unidad_medida)
            i.stock_actual = request.POST.get('stock_actual', i.stock_actual)
            i.stock_minimo = request.POST.get('stock_minimo', i.stock_minimo)
            i.costo_unitario = request.POST.get('costo_unitario', i.costo_unitario)
            i.save()
            mensaje = f"Insumo '{i.nombre}' actualizado."
        elif accion == 'eliminar_insumo':
            get_object_or_404(Insumo, id=request.POST.get('id')).delete()
            mensaje = "Insumo eliminado."
        elif accion == 'crear_receta':
            Receta.objects.create(
                nombre=request.POST.get('nombre'),
                descripcion=request.POST.get('descripcion', ''),
                tiempo_estimado_min=int(request.POST.get('tiempo', 90)),
                precio_base=request.POST.get('precio_base', 25000)
            )
            mensaje = "Receta agregada al catálogo."
        elif accion == 'editar_receta':
            r = get_object_or_404(Receta, id=request.POST.get('id'))
            r.nombre = request.POST.get('nombre')
            r.descripcion = request.POST.get('descripcion', '')
            r.tiempo_estimado_min = int(request.POST.get('tiempo', r.tiempo_estimado_min))
            r.precio_base = request.POST.get('precio_base', r.precio_base)
            r.save()
            mensaje = f"Receta '{r.nombre}' actualizada."
        elif accion == 'eliminar_receta':
            get_object_or_404(Receta, id=request.POST.get('id')).delete()
            mensaje = "Receta eliminada."

    insumos = Insumo.objects.all().order_by('nombre')
    stock_critico = 0
    for i in insumos:
        i.costo_clp = f"${int(i.costo_unitario):,}".replace(",", ".")
        if i.stock_actual <= i.stock_minimo:
            stock_critico += 1

    recetas = Receta.objects.all().order_by('nombre')
    for r in recetas:
        r.precio_clp = f"${int(r.precio_base):,}".replace(",", ".")

    total_recaudado = sum(int(p.monto_total) for p in Pedido.objects.all())
    recaudacion_clp = f"${total_recaudado:,}".replace(",", ".")

    return render(request, 'orders/bodega.html', {
        'insumos': insumos,
        'recetas': recetas,
        'pedidos_count': Pedido.objects.count(),
        'recaudacion_clp': recaudacion_clp,
        'stock_critico_count': stock_critico,
        'mensaje': mensaje,
    })
