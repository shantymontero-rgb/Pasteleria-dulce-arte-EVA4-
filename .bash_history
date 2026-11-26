
    <!-- ==================== TAB 4: CLIENTES ==================== -->
    <div class="tab-pane fade" id="tab-clientes">
      <div class="card card-panel p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="fw-bold mb-0">Directorio de Clientes</h5>
          <button class="btn btn-gold btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoCliente">+ Nuevo Cliente</button>
        </div>
        <div class="table-responsive">
          <table class="table table-hover align-middle">
            <thead class="table-light">
              <tr>
                <th>Nombre</th>
                <th>Teléfono</th>
                <th>Correo</th>
                <th>Dirección</th>
                <th class="text-end">Acciones</th>
              </tr>
            </thead>
            <tbody>
              {% for c in clientes %}
              <tr>
                <td class="fw-bold">{{ c.nombre }}</td>
                <td>{{ c.telefono }}</td>
                <td>{{ c.email }}</td>
                <td>{{ c.direccion }}</td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1" data-bs-toggle="modal" data-bs-target="#modalEditCliente{{ c.id }}">Editar</button>
                  <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar cliente {{ c.nombre }}?');">
                    {% csrf_token %}
                    <input type="hidden" name="accion" value="eliminar_cliente">
                    <input type="hidden" name="id" value="{{ c.id }}">
                    <button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button>
                  </form>
                </td>
              </tr>

              <!-- Modal Editar Cliente -->
              <div class="modal fade" id="modalEditCliente{{ c.id }}" tabindex="-1">
                <div class="modal-dialog">
                  <form method="POST" class="modal-content">
                    {% csrf_token %}
                    <input type="hidden" name="accion" value="editar_cliente">
                    <input type="hidden" name="id" value="{{ c.id }}">
                    <div class="modal-header bg-dark text-white">
                      <h5 class="modal-title">Editar Cliente</h5>
                      <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                      <div class="mb-2">
                        <label class="form-label fw-bold small">Nombre Completo</label>
                        <input type="text" name="nombre" class="form-control" value="{{ c.nombre }}" required>
                      </div>
                      <div class="mb-2">
                        <label class="form-label fw-bold small">Teléfono</label>
                        <input type="text" name="telefono" class="form-control" value="{{ c.telefono }}">
                      </div>
                      <div class="mb-2">
                        <label class="form-label fw-bold small">Correo Electrónico</label>
                        <input type="email" name="email" class="form-control" value="{{ c.email }}">
                      </div>
                      <div class="mb-2">
                        <label class="form-label fw-bold small">Dirección de Despacho</label>
                        <input type="text" name="direccion" class="form-control" value="{{ c.direccion }}">
                      </div>
                    </div>
                    <div class="modal-footer">
                      <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                      <button type="submit" class="btn btn-gold">Guardar Cambios</button>
                    </div>
                  </form>
                </div>
              </div>
              {% endfor %}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- MODALES DE CREACIÓN -->
<!-- Modal Nuevo Pedido -->
<div class="modal fade" id="modalNuevoPedido" tabindex="-1">
  <div class="modal-dialog">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_pedido">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Registrar Nuevo Pedido</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Cliente</label>
          <select name="cliente_id" class="form-select" required>
            {% for c in clientes %}<option value="{{ c.id }}">{{ c.nombre }}</option>{% endfor %}
          </select>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Receta / Producto</label>
          <select name="receta_id" class="form-select" required>
            {% for r in recetas %}<option value="{{ r.id }}">{{ r.nombre }} (${{ r.precio_base|floatformat:0 }})</option>{% endfor %}
          </select>
        </div>
        <div class="row g-2 mb-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Porciones</label>
            <input type="number" name="porciones" class="form-control" value="20" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Monto Total ($)</label>
            <input type="number" name="monto_total" class="form-control" value="28000" required>
          </div>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Fecha de Entrega</label>
          <input type="datetime-local" name="fecha_entrega" class="form-control" required>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Personalización</label>
          <textarea name="descripcion" class="form-control" rows="2"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Crear Pedido</button>
      </div>
    </form>
  </div>
</div>

<!-- Modal Nueva Receta -->
<div class="modal fade" id="modalNuevaReceta" tabindex="-1">
  <div class="modal-dialog">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_receta">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Nueva Receta</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre del Producto</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="row g-2 mb-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Precio Base ($)</label>
            <input type="number" name="precio_base" class="form-control" value="25000" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Tiempo (minutos)</label>
            <input type="number" name="tiempo" class="form-control" value="90" required>
          </div>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Descripción</label>
          <textarea name="descripcion" class="form-control" rows="2"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Receta</button>
      </div>
    </form>
  </div>
</div>

<!-- Modal Nuevo Insumo -->
<div class="modal fade" id="modalNuevoInsumo" tabindex="-1">
  <div class="modal-dialog">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_insumo">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Nuevo Insumo en Bodega</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre del Insumo</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="row g-2 mb-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Stock Actual</label>
            <input type="number" step="0.01" name="stock_actual" class="form-control" value="10" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Stock Mínimo</label>
            <input type="number" step="0.01" name="stock_minimo" class="form-control" value="2" required>
          </div>
        </div>
        <div class="row g-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Unidad (kg, lt, un)</label>
            <input type="text" name="unidad_medida" class="form-control" value="kg" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Costo Unitario ($)</label>
            <input type="number" name="costo_unitario" class="form-control" value="2000" required>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Insumo</button>
      </div>
    </form>
  </div>
</div>

<!-- Modal Nuevo Cliente -->
<div class="modal fade" id="modalNuevoCliente" tabindex="-1">
  <div class="modal-dialog">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_cliente">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Registrar Nuevo Cliente</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre Completo</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Teléfono</label>
          <input type="text" name="telefono" class="form-control" placeholder="+569...">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Correo Electrónico</label>
          <input type="email" name="email" class="form-control">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Dirección de Despacho</label>
          <input type="text" name="direccion" class="form-control">
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cliente</button>
      </div>
    </form>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
EOF

sudo systemctl restart gunicorn
cd /home/ubuntu/dulce_arte
source venv/bin/activate
python manage.py shell << 'EOF'
views_path = '/home/ubuntu/dulce_arte/orders/views.py'
with open(views_path, 'r', encoding='utf-8') as f:
    v_code = f.read()

idx = v_code.find("from django.utils import timezone")
if idx != -1:
    v_code = v_code[:idx]

crud_view = """from django.utils import timezone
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
        i.costo



cd /home/ubuntu/dulce_arte
source venv/bin/activate
python manage.py shell << 'EOF'
views_path = '/home/ubuntu/dulce_arte/orders/views.py'
with open(views_path, 'r', encoding='utf-8') as f:
    v_code = f.read()

idx = v_code.find("from django.utils import timezone")
if idx != -1:
    v_code = v_code[:idx]

crud_view = """from django.utils import timezone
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
"""

with open(views_path, 'w', encoding='utf-8') as f:
    f.write(v_code + crud_view)
print("Vista CRUD completa con Despachos y CLP lista")
EOF

cat << 'EOF' > /home/ubuntu/dulce_arte/orders/templates/orders/gestion.html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dulce Arte - Panel Administrativo</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background-color: #f4f6f9; font-family: 'Segoe UI', system-ui, sans-serif; }
    .navbar-custom { background-color: #212529; padding: 12px 24px; }
    .navbar-brand { color: #ffffff !important; font-weight: 700; font-size: 1.2rem; }
    .btn-gold { background-color: #f3c623; color: #212529; font-weight: 700; border: none; }
    .btn-gold:hover { background-color: #e0b415; color: #212529; }
    .card-panel { border: none; border-radius: 12px; box-shadow: 0 3px 10px rgba(0,0,0,0.06); background: #fff; }
    .nav-pills .nav-link { color: #495057; font-weight: 600; border-radius: 8px; }
    .nav-pills .nav-link.active { background-color: #212529; color: #f3c623; }
    .badge-stock-ok { background-color: #d1e7dd; color: #0f5132; }
    .badge-stock-low { background-color: #f8d7da; color: #842029; }
    .modal-content { background-color: #ffffff !important; border-radius: 12px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.25); }
    .modal-backdrop { opacity: 0.65 !important; }
  </style>
</head>
<body>

<nav class="navbar navbar-custom d-flex justify-content-between align-items-center mb-4">
  <span class="navbar-brand">🎂 Dulce Arte - Administración</span>
  <div>
    <a href="/" class="btn btn-gold btn-sm me-2">🍳 Volver a Cocina</a>
    <a href="/api/" target="_blank" class="btn btn-outline-warning btn-sm">&lt;/&gt; API REST</a>
  </div>
</nav>

<div class="container pb-5">
  {% if mensaje %}
    <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
      <strong>✅ Listo:</strong> {{ mensaje }}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  {% endif %}

  <!-- Navegación por Módulos -->
  <ul class="nav nav-pills mb-4 gap-2" id="pills-tab" role="tablist">
    <li class="nav-item">
      <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#tab-pedidos" type="button">📋 Pedidos ({{ pedidos|length }})</button>
    </li>
    <li class="nav-item">
      <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-recetas" type="button">🍰 Recetas ({{ recetas|length }})</button>
    </li>
    <li class="nav-item">
      <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-insumos" type="button">📦 Bodega e Insumos ({{ insumos|length }})</button>
    </li>
    <li class="nav-item">
      <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-clientes" type="button">👥 Clientes ({{ clientes|length }})</button>
    </li>
    <li class="nav-item">
      <button class="nav-link" data-bs-toggle="pill" data-bs-target="#tab-despachos" type="button">🚚 Despachos ({{ despachos|length }})</button>
    </li>
  </ul>

  <div class="tab-content">
    <!-- ==================== TAB 1: PEDIDOS ==================== -->
    <div class="tab-pane fade show active" id="tab-pedidos">
      <div class="card card-panel p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="fw-bold mb-0">Gestión de Pedidos</h5>
          <button class="btn btn-gold btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoPedido">+ Nuevo Pedido</button>
        </div>
        <div class="table-responsive">
          <table class="table table-hover align-middle">
            <thead class="table-light">
              <tr>
                <th>Folio</th>
                <th>Cliente</th>
                <th>Producto</th>
                <th>Porciones</th>
                <th>Total</th>
                <th>Estado</th>
                <th class="text-end">Acciones</th>
              </tr>
            </thead>
            <tbody>
              {% for p in pedidos %}
              <tr>
                <td class="fw-bold">{{ p.folio }}</td>
                <td>{{ p.cliente.nombre }}</td>
                <td>{{ p.receta.nombre }}<br><small class="text-muted">{{ p.descripcion_personalizada|truncatechars:35 }}</small></td>
                <td>{{ p.porciones }} pers.</td>
                <td class="fw-bold text-success">{{ p.monto_clp }}</td>
                <td><span class="badge bg-dark">{{ p.get_estado_display }}</span></td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1" data-bs-toggle="modal" data-bs-target="#modalEditPedido{{ p.id }}">Editar</button>
                  <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar el pedido {{ p.folio }}?');">
                    {% csrf_token %}
                    <input type="hidden" name="accion" value="eliminar_pedido">
                    <input type="hidden" name="id" value="{{ p.id }}">
                    <button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button>
                  </form>
                </td>
              </tr>
              {% endfor %}
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- ==================== TAB 2: RECETAS ==================== -->
    <div class="tab-pane fade" id="tab-recetas">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h5 class="fw-bold mb-0">Catálogo de Recetas</h5>
        <button class="btn btn-gold btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevaReceta">+ Nueva Receta</button>
      </div>
      <div class="row g-4">
        {% for r in recetas %}
        <div class="col-md-6">
          <div class="card card-panel p-4 h-100">
            <div class="d-flex justify-content-between align-items-start mb-2">
              <h5 class="fw-bold mb-0">{{ r.nombre }}</h5>
              <span class="badge bg-warning text-dark fs-6">{{ r.precio_clp }}</span>
            </div>
            <p class="text-muted small">{{ r.descripcion }}</p>
            <div class="d-flex justify-content-between align-items-center mt-auto pt-2 border-top">
              <span class="small"><strong>⏱ Tiempo:</strong> {{ r.tiempo_estimado_min }} min</span>
              <div>
                <button class="btn btn-sm btn-outline-primary me-1" data-bs-toggle="modal" data-bs-target="#modalEditReceta{{ r.id }}">Editar</button>
                <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar receta {{ r.nombre }}?');">
                  {% csrf_token %}
                  <input type="hidden" name="accion" value="eliminar_receta">
                  <input type="hidden" name="id" value="{{ r.id }}">
                  <button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button>
                </form>
              </div>
            </div>
          </div>
        </div>
        {% endfor %}
      </div>
    </div>

    <!-- ==================== TAB 3: INSUMOS ==================== -->
    <div class="tab-pane fade" id="tab-insumos">
      <div class="card card-panel p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="fw-bold mb-0">Bodega e Insumos</h5>
          <button class="btn btn-gold btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoInsumo">+ Nuevo Insumo</button>
        </div>
        <div class="table-responsive">
          <table class="table table-hover align-middle">
            <thead class="table-light">
              <tr>
                <th>Insumo</th>
                <th>Stock Actual</th>
                <th>Stock Mínimo</th>
                <th>Costo Unitario</th>
                <th>Estado</th>
                <th class="text-end">Acciones</th>
              </tr>
            </thead>
            <tbody>
              {% for i in insumos %}
              <tr>
                <td class="fw-bold">{{ i.nombre }}</td>
                <td>{{ i.stock_actual }} {{ i.unidad_medida }}</td>
                <td>{{ i.stock_minimo }} {{ i.unidad_medida }}</td>
                <td>{{ i.costo_clp }}</td>
                <td>
                  {% if i.stock_actual > i.stock_minimo %}
                    <span class="badge badge-stock-ok">Stock Óptimo</span>
                  {% else %}
                    <span class="badge badge-stock-low">Stock Crítico</span>
                  {% endif %}
                </td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1" data-bs-toggle="modal" data-bs-target="#modalEditInsumo{{ i.id }}">Editar</button>
                  <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar insumo {{ i.nombre }}?');">
                    {% csrf_token %}
                    <input type="hidden" name="accion" value="eliminar_insumo">
                    <input type="hidden" name="id" value="{{ i.id }}">
                    <button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button>
                  </form>
                </td>
              </tr>
              {% endfor %}
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- ==================== TAB 4: CLIENTES ==================== -->
    <div class="tab-pane fade" id="tab-clientes">
      <div class="card card-panel p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="fw-bold mb-0">Directorio de Clientes</h5>
          <button class="btn btn-gold btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoCliente">+ Nuevo Cliente</button>
        </div>
        <div class="table-responsive">
          <table class="table table-hover align-middle">
            <thead class="table-light">
              <tr>
                <th>Nombre</th>
                <th>Teléfono</th>
                <th>Correo</th>
                <th>Dirección</th>
                <th class="text-end">Acciones</th>
              </tr>
            </thead>
            <tbody>
              {% for c in clientes %}
              <tr>
                <td class="fw-bold">{{ c.nombre }}</td>
                <td>{{ c.telefono }}</td>
                <td>{{ c.email }}</td>
                <td>{{ c.direccion }}</td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1" data-bs-toggle="modal" data-bs-target="#modalEditCliente{{ c.id }}">Editar</button>
                  <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar cliente {{ c.nombre }}?');">
                    {% csrf_token %}
                    <input type="hidden" name="accion" value="eliminar_cliente">
                    <input type="hidden" name="id" value="{{ c.id }}">
                    <button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button>
                  </form>
                </td>
              </tr>
              {% endfor %}
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- ==================== TAB 5: DESPACHOS ==================== -->
    <div class="tab-pane fade" id="tab-despachos">
      <div class="card card-panel p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h5 class="fw-bold mb-0">Rutas de Despacho</h5>
          <button class="btn btn-gold btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoDespacho">+ Asignar Despacho</button>
        </div>
        <div class="table-responsive">
          <table class="table table-hover align-middle">
            <thead class="table-light">
              <tr>
                <th>Pedido</th>
                <th>Cliente</th>
                <th>Dirección de Entrega</th>
                <th>Observaciones</th>
                <th>Estado</th>
                <th class="text-end">Acciones</th>
              </tr>
            </thead>
            <tbody>
              {% for d in despachos %}
              <tr>
                <td class="fw-bold">{{ d.pedido.folio }}</td>
                <td>{{ d.pedido.cliente.nombre }}</td>
                <td>{{ d.direccion_despacho }}</td>
                <td class="small text-muted">{{ d.observaciones|default:"-" }}</td>
                <td><span class="badge bg-info text-dark">{{ d.get_estado_display }}</span></td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1" data-bs-toggle="modal" data-bs-target="#modalEditDespacho{{ d.id }}">Editar</button>
                  <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar ruta de despacho?');">
                    {% csrf_token %}
                    <input type="hidden" name="accion" value="eliminar_despacho">
                    <input type="hidden" name="id" value="{{ d.id }}">
                    <button type="submit" class="btn btn-sm btn-outline-danger">Eliminar</button>
                  </form>
                </td>
              </tr>
              {% endfor %}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- ======================================================================= -->
<!-- TODOS LOS MODALES FUERA DE LAS TABLAS PARA RENDERIZADO LIMPIO Y SÓLIDO -->
<!-- ======================================================================= -->

{% for p in pedidos %}
<div class="modal fade" id="modalEditPedido{{ p.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_pedido">
      <input type="hidden" name="id" value="{{ p.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Pedido {{ p.folio }}</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label fw-bold small">Estado en Cocina</label>
          <select name="estado" class="form-select">
            {% for val, label in estados_choices %}
              <option value="{{ val }}" {% if p.estado == val %}selected{% endif %}>{{ label }}</option>
            {% endfor %}
          </select>
        </div>
        <div class="row g-2 mb-3">
          <div class="col-6">
            <label class="form-label fw-bold small">Porciones</label>
            <input type="number" name="porciones" class="form-control" value="{{ p.porciones }}" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Monto Total ($)</label>
            <input type="number" name="monto_total" class="form-control" value="{{ p.monto_total|floatformat:0 }}" required>
          </div>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Observaciones / Dedicatoria</label>
          <textarea name="descripcion" class="form-control" rows="2">{{ p.descripcion_personalizada }}</textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cambios</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

{% for r in recetas %}
<div class="modal fade" id="modalEditReceta{{ r.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_receta">
      <input type="hidden" name="id" value="{{ r.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Receta</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label fw-bold small">Nombre del Producto</label>
          <input type="text" name="nombre" class="form-control" value="{{ r.nombre }}" required>
        </div>
        <div class="row g-2 mb-3">
          <div class="col-6">
            <label class="form-label fw-bold small">Precio Base ($)</label>
            <input type="number" name="precio_base" class="form-control" value="{{ r.precio_base|floatformat:0 }}" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Tiempo (minutos)</label>
            <input type="number" name="tiempo" class="form-control" value="{{ r.tiempo_estimado_min }}" required>
          </div>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Descripción</label>
          <textarea name="descripcion" class="form-control" rows="2">{{ r.descripcion }}</textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cambios</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

{% for i in insumos %}
<div class="modal fade" id="modalEditInsumo{{ i.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_insumo">
      <input type="hidden" name="id" value="{{ i.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Insumo</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label fw-bold small">Nombre</label>
          <input type="text" name="nombre" class="form-control" value="{{ i.nombre }}" required>
        </div>
        <div class="row g-2 mb-3">
          <div class="col-6">
            <label class="form-label fw-bold small">Stock Actual</label>
            <input type="number" step="0.01" name="stock_actual" class="form-control" value="{{ i.stock_actual }}" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Stock Mínimo</label>
            <input type="number" step="0.01" name="stock_minimo" class="form-control" value="{{ i.stock_minimo }}" required>
          </div>
        </div>
        <div class="row g-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Unidad (kg, lt, un)</label>
            <input type="text" name="unidad_medida" class="form-control" value="{{ i.unidad_medida }}" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Costo Unitario ($)</label>
            <input type="number" name="costo_unitario" class="form-control" value="{{ i.costo_unitario|floatformat:0 }}" required>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cambios</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

{% for c in clientes %}
<div class="modal fade" id="modalEditCliente{{ c.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_cliente">
      <input type="hidden" name="id" value="{{ c.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Cliente</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre Completo</label>
          <input type="text" name="nombre" class="form-control" value="{{ c.nombre }}" required>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Teléfono</label>
          <input type="text" name="telefono" class="form-control" value="{{ c.telefono }}">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Correo Electrónico</label>
          <input type="email" name="email" class="form-control" value="{{ c.email }}">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Dirección de Despacho</label>
          <input type="text" name="direccion" class="form-control" value="{{ c.direccion }}">
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cambios</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

{% for d in despachos %}
<div class="modal fade" id="modalEditDespacho{{ d.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_despacho">
      <input type="hidden" name="id" value="{{ d.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Despacho {{ d.pedido.folio }}</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Estado del Despacho</label>
          <select name="estado" class="form-select">
            {% for val, label in despacho_estados %}
              <option value="{{ val }}" {% if d.estado == val %}selected{% endif %}>{{ label }}</option>
            {% endfor %}
          </select>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Dirección de Entrega</label>
          <input type="text" name="direccion_despacho" class="form-control" value="{{ d.direccion_despacho }}" required>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Observaciones de Ruta</label>
          <textarea name="observaciones" class="form-control" rows="2">{{ d.observaciones|default:"" }}</textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cambios</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

<!-- MODALES DE CREACIÓN -->
<div class="modal fade" id="modalNuevoPedido" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_pedido">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Registrar Nuevo Pedido</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Cliente</label>
          <select name="cliente_id" class="form-select" required>
            {% for c in clientes %}<option value="{{ c.id }}">{{ c.nombre }}</option>{% endfor %}
          </select>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Receta / Producto</label>
          <select name="receta_id" class="form-select" required>
            {% for r in recetas %}<option value="{{ r.id }}">{{ r.nombre }} ({{ r.precio_clp }})</option>{% endfor %}
          </select>
        </div>
        <div class="row g-2 mb-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Porciones</label>
            <input type="number" name="porciones" class="form-control" value="20" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Monto Total ($)</label>
            <input type="number" name="monto_total" class="form-control" value="28000" required>
          </div>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Fecha de Entrega</label>
          <input type="datetime-local" name="fecha_entrega" class="form-control" required>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Personalización</label>
          <textarea name="descripcion" class="form-control" rows="2"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Crear Pedido</button>
      </div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevaReceta" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_receta">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Nueva Receta</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre del Producto</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="row g-2 mb-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Precio Base ($)</label>
            <input type="number" name="precio_base" class="form-control" value="25000" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Tiempo (minutos)</label>
            <input type="number" name="tiempo" class="form-control" value="90" required>
          </div>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Descripción</label>
          <textarea name="descripcion" class="form-control" rows="2"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Receta</button>
      </div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevoInsumo" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_insumo">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Nuevo Insumo en Bodega</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre del Insumo</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="row g-2 mb-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Stock Actual</label>
            <input type="number" step="0.01" name="stock_actual" class="form-control" value="10" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Stock Mínimo</label>
            <input type="number" step="0.01" name="stock_minimo" class="form-control" value="2" required>
          </div>
        </div>
        <div class="row g-2">
          <div class="col-6">
            <label class="form-label fw-bold small">Unidad (kg, lt, un)</label>
            <input type="text" name="unidad_medida" class="form-control" value="kg" required>
          </div>
          <div class="col-6">
            <label class="form-label fw-bold small">Costo Unitario ($)</label>
            <input type="number" name="costo_unitario" class="form-control" value="2000" required>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Insumo</button>
      </div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevoCliente" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_cliente">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Registrar Nuevo Cliente</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Nombre Completo</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Teléfono</label>
          <input type="text" name="telefono" class="form-control" placeholder="+569...">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Correo Electrónico</label>
          <input type="email" name="email" class="form-control">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Dirección de Despacho</label>
          <input type="text" name="direccion" class="form-control">
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Guardar Cliente</button>
      </div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevoDespacho" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_despacho">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Asignar Ruta de Despacho</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-2">
          <label class="form-label fw-bold small">Pedido</label>
          <select name="pedido_id" class="form-select" required>
            {% for p in pedidos %}<option value="{{ p.id }}">{{ p.folio }} - {{ p.cliente.nombre }}</option>{% endfor %}
          </select>
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Dirección de Despacho (opcional, toma la del cliente si queda vacía)</label>
          <input type="text" name="direccion_despacho" class="form-control" placeholder="Ej: Av. Alemania 0845, Temuco">
        </div>
        <div class="mb-2">
          <label class="form-label fw-bold small">Observaciones</label>
          <textarea name="observaciones" class="form-control" rows="2"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold">Asignar Despacho</button>
      </div>
    </form>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
EOF

sudo systemctl restart gunicorn
cd /home/ubuntu/dulce_arte
source venv/bin/activate
# 1. Crear base.html con Bootstrap 5.3 + Bootstrap Icons
cat << 'EOF' > /home/ubuntu/dulce_arte/orders/templates/orders/base.html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{% block title %}Dulce Arte - Pastelería Cloud{% endblock %}</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
  <style>
    body { background-color: #f8fafc; font-family: system-ui, -apple-system, sans-serif; }
    .navbar-custom { background-color: #212529; padding: 12px 24px; }
    .btn-gold { background-color: #f3c623; color: #212529; font-weight: 700; border: none; }
    .btn-gold:hover { background-color: #e0b415; color: #212529; }
    .modal-content { background-color: #ffffff !important; border-radius: 16px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.2); }
  </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-custom">
  <div class="container-fluid d-flex justify-content-between align-items-center">
    <a class="navbar-brand text-white fw-bold d-flex align-items-center gap-2" href="/">
      <i class="bi bi-cake2 fs-4 text-warning"></i> Dulce Arte <span class="badge bg-warning text-dark ms-1">Pastelería Cloud</span>
    </a>

    <div class="d-flex align-items-center gap-4">
      <a class="nav-link text-white d-flex align-items-center gap-1" href="/">
        <i class="bi bi-kanban"></i> Cocina
      </a>
      <a class="nav-link text-warning fw-bold d-flex align-items-center gap-1" href="/bodega/">
        <i class="bi bi-box-seam"></i> Panel Bodega
      </a>
      <a class="nav-link text-white d-flex align-items-center gap-1" href="/gestion/">
        <i class="bi bi-clipboard-check"></i> Administración
      </a>
      <a class="nav-link text-white d-flex align-items-center gap-1" href="/api/" target="_blank">
        <i class="bi bi-file-earmark-code"></i> API REST
      </a>
    </div>

    <div>
      <a class="btn btn-outline-warning btn-sm rounded-pill px-3" href="/admin/">
        <i class="bi bi-shield-lock"></i> Sistema Django
      </a>
    </div>
  </div>
</nav>

<main class="container my-4 pb-5">
  {% if mensaje %}
    <div class="alert alert-success alert-dismissible fade show shadow-sm rounded-3" role="alert">
      <strong><i class="bi bi-info-circle-fill me-1"></i> Aviso:</strong> {{ mensaje }}
      <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
  {% endif %}

  {% block content %}{% endblock %}
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
EOF

# 2. Crear bodega.html (idéntico a EVA2-BACKEND-CARRITO con KPIs y alertas de stock)
cat << 'EOF' > /home/ubuntu/dulce_arte/orders/templates/orders/bodega.html
{% extends 'orders/base.html' %}

{% block title %}Dulce Arte - Panel Bodega{% endblock %}

{% block content %}
<div class="mb-4">
  <span class="badge bg-danger mb-2">Acceso Gestor de Bodega</span>
  <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
    <div>
      <h2 class="fw-bold mb-1">Gestión de Abastecimiento y Control de Bodega</h2>
      <p class="text-muted mb-0">KPIs de inventario, alertas de stock crítico, recetas BOM y costos unitarios.</p>
    </div>
    <div class="d-flex gap-2">
      <button class="btn btn-gold rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#modalNuevoInsumo">
        <i class="bi bi-plus-circle me-1"></i> Nuevo Insumo
      </button>
      <button class="btn btn-outline-dark rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#modalNuevaReceta">
        <i class="bi bi-journal-plus me-1"></i> Nueva Receta
      </button>
    </div>
  </div>
</div>

<!-- 4 Tarjetas KPI estilo EVA2 -->
<div class="row g-3 mb-4">
  <div class="col-md-3">
    <div class="card border-0 shadow-sm rounded-4 text-center p-3 h-100">
      <small class="text-muted fw-bold">PEDIDOS ACTIVOS</small>
      <h2 class="text-primary fw-bold my-1">{{ pedidos_count }}</h2>
      <small class="text-muted">En trazabilidad de cocina</small>
    </div>
  </div>
  <div class="col-md-3">
    <div class="card border-0 shadow-sm rounded-4 text-center p-3 h-100">
      <small class="text-muted fw-bold">CATÁLOGO RECETAS</small>
      <h2 class="text-warning fw-bold my-1">{{ recetas|length }}</h2>
      <small class="text-muted">Productos con BOM activo</small>
    </div>
  </div>
  <div class="col-md-3">
    <div class="card border-0 shadow-sm rounded-4 text-center p-3 h-100">
      <small class="text-muted fw-bold">TOTAL RECAUDADO</small>
      <h2 class="text-success fw-bold my-1">{{ recaudacion_clp }}</h2>
      <small class="text-muted">{{ pedidos_count }} pedidos registrados</small>
    </div>
  </div>
  <div class="col-md-3">
    <div class="card border-0 shadow-sm rounded-4 text-center p-3 h-100">
      <small class="text-muted fw-bold">STOCK CRÍTICO (&le; MÍNIMO)</small>
      <h2 class="text-danger fw-bold my-1">{{ stock_critico_count }}</h2>
      <small class="text-danger">Insumos bajo mínimo</small>
    </div>
  </div>
</div>

<!-- Tabla Insumos en Bodega -->
<div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
  <h5 class="fw-bold mb-3"><i class="bi bi-boxes me-2 text-primary"></i>Inventario de Insumos en Bodega</h5>
  <div class="table-responsive">
    <table class="table table-hover align-middle">
      <thead class="table-light">
        <tr>
          <th>Insumo</th>
          <th>Stock Actual</th>
          <th>Stock Mínimo</th>
          <th>Costo Unitario</th>
          <th>Estado</th>
          <th class="text-end">Acciones</th>
        </tr>
      </thead>
      <tbody>
        {% for i in insumos %}
        <tr>
          <td class="fw-bold">{{ i.nombre }}</td>
          <td>{{ i.stock_actual }} {{ i.unidad_medida }}</td>
          <td>{{ i.stock_minimo }} {{ i.unidad_medida }}</td>
          <td>{{ i.costo_clp }}</td>
          <td>
            {% if i.stock_actual > i.stock_minimo %}
              <span class="badge bg-success-subtle text-success rounded-pill px-3">Stock Óptimo</span>
            {% else %}
              <span class="badge bg-danger-subtle text-danger rounded-pill px-3"><i class="bi bi-exclamation-triangle-fill me-1"></i>Stock Crítico</span>
            {% endif %}
          </td>
          <td class="text-end">
            <button class="btn btn-sm btn-outline-primary rounded-pill px-3 me-1" data-bs-toggle="modal" data-bs-target="#modalEditInsumo{{ i.id }}">
              <i class="bi bi-pencil"></i> Editar
            </button>
            <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar insumo {{ i.nombre }}?');">
              {% csrf_token %}
              <input type="hidden" name="accion" value="eliminar_insumo">
              <input type="hidden" name="id" value="{{ i.id }}">
              <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3"><i class="bi bi-trash"></i></button>
            </form>
          </td>
        </tr>
        {% endfor %}
      </tbody>
    </table>
  </div>
</div>

<!-- Tabla Recetas Catálogo Base -->
<div class="card border-0 shadow-sm rounded-4 p-4">
  <h5 class="fw-bold mb-3"><i class="bi bi-journal-richtext me-2 text-warning"></i>Catálogo de Recetas y Tiempos</h5>
  <div class="table-responsive">
    <table class="table table-hover align-middle">
      <thead class="table-light">
        <tr>
          <th>Producto</th>
          <th>Descripción</th>
          <th>Tiempo Estimado</th>
          <th>Precio Base</th>
          <th class="text-end">Acciones</th>
        </tr>
      </thead>
      <tbody>
        {% for r in recetas %}
        <tr>
          <td class="fw-bold">{{ r.nombre }}</td>
          <td class="text-muted small">{{ r.descripcion }}</td>
          <td><span class="badge bg-light text-dark border">{{ r.tiempo_estimado_min }} min</span></td>
          <td class="fw-bold text-success">{{ r.precio_clp }}</td>
          <td class="text-end">
            <button class="btn btn-sm btn-outline-primary rounded-pill px-3 me-1" data-bs-toggle="modal" data-bs-target="#modalEditReceta{{ r.id }}">
              <i class="bi bi-pencil"></i> Editar
            </button>
            <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar receta {{ r.nombre }}?');">
              {% csrf_token %}
              <input type="hidden" name="accion" value="eliminar_receta">
              <input type="hidden" name="id" value="{{ r.id }}">
              <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3"><i class="bi bi-trash"></i></button>
            </form>
          </td>
        </tr>
        {% endfor %}
      </tbody>
    </table>
  </div>
</div>

<!-- MODALES FUERA DE LAS TABLAS -->
{% for i in insumos %}
<div class="modal fade" id="modalEditInsumo{{ i.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_insumo">
      <input type="hidden" name="id" value="{{ i.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Insumo</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3"><label class="form-label fw-bold small">Nombre</label><input type="text" name="nombre" class="form-control" value="{{ i.nombre }}" required></div>
        <div class="row g-2 mb-3">
          <div class="col-6"><label class="form-label fw-bold small">Stock Actual</label><input type="number" step="0.01" name="stock_actual" class="form-control" value="{{ i.stock_actual }}" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Stock Mínimo</label><input type="number" step="0.01" name="stock_minimo" class="form-control" value="{{ i.stock_minimo }}" required></div>
        </div>
        <div class="row g-2">
          <div class="col-6"><label class="form-label fw-bold small">Unidad</label><input type="text" name="unidad_medida" class="form-control" value="{{ i.unidad_medida }}" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Costo Unitario ($)</label><input type="number" name="costo_unitario" class="form-control" value="{{ i.costo_unitario|floatformat:0 }}" required></div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold rounded-pill px-4">Guardar</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

{% for r in recetas %}
<div class="modal fade" id="modalEditReceta{{ r.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_receta">
      <input type="hidden" name="id" value="{{ r.id }}">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Editar Receta</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3"><label class="form-label fw-bold small">Nombre</label><input type="text" name="nombre" class="form-control" value="{{ r.nombre }}" required></div>
        <div class="row g-2 mb-3">
          <div class="col-6"><label class="form-label fw-bold small">Precio Base ($)</label><input type="number" name="precio_base" class="form-control" value="{{ r.precio_base|floatformat:0 }}" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Tiempo (min)</label><input type="number" name="tiempo" class="form-control" value="{{ r.tiempo_estimado_min }}" required></div>
        </div>
        <div class="mb-2"><label class="form-label fw-bold small">Descripción</label><textarea name="descripcion" class="form-control" rows="2">{{ r.descripcion }}</textarea></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-gold rounded-pill px-4">Guardar</button>
      </div>
    </form>
  </div>
</div>
{% endfor %}

<!-- Modales Creación -->
<div class="modal fade" id="modalNuevoInsumo" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_insumo">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Nuevo Insumo en Bodega</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-3"><label class="form-label fw-bold small">Nombre</label><input type="text" name="nombre" class="form-control" required></div>
        <div class="row g-2 mb-3">
          <div class="col-6"><label class="form-label fw-bold small">Stock Actual</label><input type="number" step="0.01" name="stock_actual" class="form-control" value="10" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Stock Mínimo</label><input type="number" step="0.01" name="stock_minimo" class="form-control" value="2" required></div>
        </div>
        <div class="row g-2">
          <div class="col-6"><label class="form-label fw-bold small">Unidad (kg, lt, un)</label><input type="text" name="unidad_medida" class="form-control" value="kg" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Costo Unitario ($)</label><input type="number" name="costo_unitario" class="form-control" value="2000" required></div>
        </div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Crear Insumo</button></div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevaReceta" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_receta">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Nueva Receta al Catálogo</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-3"><label class="form-label fw-bold small">Nombre del Producto</label><input type="text" name="nombre" class="form-control" required></div>
        <div class="row g-2 mb-3">
          <div class="col-6"><label class="form-label fw-bold small">Precio Base ($)</label><input type="number" name="precio_base" class="form-control" value="25000" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Tiempo (min)</label><input type="number" name="tiempo" class="form-control" value="90" required></div>
        </div>
        <div class="mb-2"><label class="form-label fw-bold small">Descripción</label><textarea name="descripcion" class="form-control" rows="2"></textarea></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Crear Receta</button></div>
    </form>
  </div>
</div>
{% endblock %}
EOF

# 3. Actualizar gestion.html para heredar de base.html con el mismo estilo redondeado
cat << 'EOF' > /home/ubuntu/dulce_arte/orders/templates/orders/gestion.html
{% extends 'orders/base.html' %}

{% block title %}Dulce Arte - Panel Administración{% endblock %}

{% block content %}
<div class="mb-4">
  <span class="badge bg-dark text-warning mb-2">Acceso Administrador General</span>
  <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
    <div>
      <h2 class="fw-bold mb-1">Administración de Pedidos, Clientes y Despachos</h2>
      <p class="text-muted mb-0">Control operativo de ventas, estados de producción y rutas de entrega.</p>
    </div>
    <div class="d-flex gap-2">
      <button class="btn btn-gold rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#modalNuevoPedido">
        <i class="bi bi-plus-circle me-1"></i> Nuevo Pedido
      </button>
      <button class="btn btn-outline-dark rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#modalNuevoCliente">
        <i class="bi bi-person-plus me-1"></i> Nuevo Cliente
      </button>
      <button class="btn btn-outline-primary rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#modalNuevoDespacho">
        <i class="bi bi-truck me-1"></i> Asignar Despacho
      </button>
    </div>
  </div>
</div>

<!-- Tabla Pedidos -->
<div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
  <h5 class="fw-bold mb-3"><i class="bi bi-receipt me-2 text-primary"></i>Pedidos Registrados ({{ pedidos|length }})</h5>
  <div class="table-responsive">
    <table class="table table-hover align-middle">
      <thead class="table-light">
        <tr>
          <th>Folio</th>
          <th>Cliente</th>
          <th>Producto</th>
          <th>Porciones</th>
          <th>Monto Total</th>
          <th>Estado</th>
          <th class="text-end">Acciones</th>
        </tr>
      </thead>
      <tbody>
        {% for p in pedidos %}
        <tr>
          <td class="fw-bold">{{ p.folio }}</td>
          <td>{{ p.cliente.nombre }}</td>
          <td>{{ p.receta.nombre }}<br><small class="text-muted">{{ p.descripcion_personalizada|truncatechars:40 }}</small></td>
          <td>{{ p.porciones }} pers.</td>
          <td class="fw-bold text-success">{{ p.monto_clp }}</td>
          <td><span class="badge bg-dark rounded-pill px-3">{{ p.get_estado_display }}</span></td>
          <td class="text-end">
            <button class="btn btn-sm btn-outline-primary rounded-pill px-3 me-1" data-bs-toggle="modal" data-bs-target="#modalEditPedido{{ p.id }}">
              <i class="bi bi-pencil"></i> Editar
            </button>
            <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar pedido {{ p.folio }}?');">
              {% csrf_token %}
              <input type="hidden" name="accion" value="eliminar_pedido">
              <input type="hidden" name="id" value="{{ p.id }}">
              <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3"><i class="bi bi-trash"></i></button>
            </form>
          </td>
        </tr>
        {% endfor %}
      </tbody>
    </table>
  </div>
</div>

<div class="row g-4">
  <!-- Tabla Clientes -->
  <div class="col-lg-6">
    <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
      <h5 class="fw-bold mb-3"><i class="bi bi-people me-2 text-success"></i>Clientes ({{ clientes|length }})</h5>
      <div class="table-responsive">
        <table class="table table-hover align-middle">
          <thead class="table-light">
            <tr>
              <th>Nombre</th>
              <th>Contacto</th>
              <th class="text-end">Acciones</th>
            </tr>
          </thead>
          <tbody>
            {% for c in clientes %}
            <tr>
              <td class="fw-bold">{{ c.nombre }}<br><small class="text-muted fw-normal">{{ c.direccion }}</small></td>
              <td class="small">{{ c.telefono }}<br>{{ c.email }}</td>
              <td class="text-end">
                <button class="btn btn-sm btn-outline-primary rounded-pill px-2 me-1" data-bs-toggle="modal" data-bs-target="#modalEditCliente{{ c.id }}"><i class="bi bi-pencil"></i></button>
                <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar cliente {{ c.nombre }}?');">
                  {% csrf_token %}
                  <input type="hidden" name="accion" value="eliminar_cliente">
                  <input type="hidden" name="id" value="{{ c.id }}">
                  <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-2"><i class="bi bi-trash"></i></button>
                </form>
              </td>
            </tr>
            {% endfor %}
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- Tabla Despachos -->
  <div class="col-lg-6">
    <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
      <h5 class="fw-bold mb-3"><i class="bi bi-truck me-2 text-warning"></i>Rutas de Despacho ({{ despachos|length }})</h5>
      <div class="table-responsive">
        <table class="table table-hover align-middle">
          <thead class="table-light">
            <tr>
              <th>Pedido</th>
              <th>Dirección</th>
              <th>Estado</th>
              <th class="text-end">Acciones</th>
            </tr>
          </thead>
          <tbody>
            {% for d in despachos %}
            <tr>
              <td class="fw-bold">{{ d.pedido.folio }}</td>
              <td class="small">{{ d.direccion_despacho }}</td>
              <td><span class="badge bg-info text-dark rounded-pill">{{ d.get_estado_display }}</span></td>
              <td class="text-end">
                <button class="btn btn-sm btn-outline-primary rounded-pill px-2 me-1" data-bs-toggle="modal" data-bs-target="#modalEditDespacho{{ d.id }}"><i class="bi bi-pencil"></i></button>
                <form method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar despacho?');">
                  {% csrf_token %}
                  <input type="hidden" name="accion" value="eliminar_despacho">
                  <input type="hidden" name="id" value="{{ d.id }}">
                  <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-2"><i class="bi bi-trash"></i></button>
                </form>
              </td>
            </tr>
            {% endfor %}
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

<!-- MODALES FUERA DE TABLAS -->
{% for p in pedidos %}
<div class="modal fade" id="modalEditPedido{{ p.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_pedido">
      <input type="hidden" name="id" value="{{ p.id }}">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Editar Pedido {{ p.folio }}</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-3"><label class="form-label fw-bold small">Estado en Cocina</label>
          <select name="estado" class="form-select">{% for val, label in estados_choices %}<option value="{{ val }}" {% if p.estado == val %}selected{% endif %}>{{ label }}</option>{% endfor %}</select>
        </div>
        <div class="row g-2 mb-3">
          <div class="col-6"><label class="form-label fw-bold small">Porciones</label><input type="number" name="porciones" class="form-control" value="{{ p.porciones }}" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Monto Total ($)</label><input type="number" name="monto_total" class="form-control" value="{{ p.monto_total|floatformat:0 }}" required></div>
        </div>
        <div class="mb-2"><label class="form-label fw-bold small">Observaciones</label><textarea name="descripcion" class="form-control" rows="2">{{ p.descripcion_personalizada }}</textarea></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Guardar</button></div>
    </form>
  </div>
</div>
{% endfor %}

{% for c in clientes %}
<div class="modal fade" id="modalEditCliente{{ c.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_cliente">
      <input type="hidden" name="id" value="{{ c.id }}">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Editar Cliente</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-2"><label class="form-label fw-bold small">Nombre</label><input type="text" name="nombre" class="form-control" value="{{ c.nombre }}" required></div>
        <div class="mb-2"><label class="form-label fw-bold small">Teléfono</label><input type="text" name="telefono" class="form-control" value="{{ c.telefono }}"></div>
        <div class="mb-2"><label class="form-label fw-bold small">Correo</label><input type="email" name="email" class="form-control" value="{{ c.email }}"></div>
        <div class="mb-2"><label class="form-label fw-bold small">Dirección</label><input type="text" name="direccion" class="form-control" value="{{ c.direccion }}"></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Guardar</button></div>
    </form>
  </div>
</div>
{% endfor %}

{% for d in despachos %}
<div class="modal fade" id="modalEditDespacho{{ d.id }}" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="editar_despacho">
      <input type="hidden" name="id" value="{{ d.id }}">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Editar Despacho {{ d.pedido.folio }}</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-2"><label class="form-label fw-bold small">Estado</label>
          <select name="estado" class="form-select">{% for val, label in despacho_estados %}<option value="{{ val }}" {% if d.estado == val %}selected{% endif %}>{{ label }}</option>{% endfor %}</select>
        </div>
        <div class="mb-2"><label class="form-label fw-bold small">Dirección</label><input type="text" name="direccion_despacho" class="form-control" value="{{ d.direccion_despacho }}" required></div>
        <div class="mb-2"><label class="form-label fw-bold small">Observaciones</label><textarea name="observaciones" class="form-control" rows="2">{{ d.observaciones|default:"" }}</textarea></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Guardar</button></div>
    </form>
  </div>
</div>
{% endfor %}

<!-- Modales Creación -->
<div class="modal fade" id="modalNuevoPedido" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_pedido">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Nuevo Pedido</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-2"><label class="form-label fw-bold small">Cliente</label><select name="cliente_id" class="form-select" required>{% for c in clientes %}<option value="{{ c.id }}">{{ c.nombre }}</option>{% endfor %}</select></div>
        <div class="mb-2"><label class="form-label fw-bold small">Receta</label><select name="receta_id" class="form-select" required>{% for r in recetas %}<option value="{{ r.id }}">{{ r.nombre }} ({{ r.precio_clp }})</option>{% endfor %}</select></div>
        <div class="row g-2 mb-2">
          <div class="col-6"><label class="form-label fw-bold small">Porciones</label><input type="number" name="porciones" class="form-control" value="20" required></div>
          <div class="col-6"><label class="form-label fw-bold small">Monto Total ($)</label><input type="number" name="monto_total" class="form-control" value="28000" required></div>
        </div>
        <div class="mb-2"><label class="form-label fw-bold small">Fecha de Entrega</label><input type="datetime-local" name="fecha_entrega" class="form-control" required></div>
        <div class="mb-2"><label class="form-label fw-bold small">Personalización</label><textarea name="descripcion" class="form-control" rows="2"></textarea></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Crear Pedido</button></div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevoCliente" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_cliente">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Nuevo Cliente</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-2"><label class="form-label fw-bold small">Nombre</label><input type="text" name="nombre" class="form-control" required></div>
        <div class="mb-2"><label class="form-label fw-bold small">Teléfono</label><input type="text" name="telefono" class="form-control"></div>
        <div class="mb-2"><label class="form-label fw-bold small">Correo</label><input type="email" name="email" class="form-control"></div>
        <div class="mb-2"><label class="form-label fw-bold small">Dirección</label><input type="text" name="direccion" class="form-control"></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Guardar</button></div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalNuevoDespacho" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <form method="POST" class="modal-content">
      {% csrf_token %}
      <input type="hidden" name="accion" value="crear_despacho">
      <div class="modal-header bg-dark text-white"><h5 class="modal-title">Asignar Despacho</h5><button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button></div>
      <div class="modal-body">
        <div class="mb-2"><label class="form-label fw-bold small">Pedido</label><select name="pedido_id" class="form-select" required>{% for p in pedidos %}<option value="{{ p.id }}">{{ p.folio }} - {{ p.cliente.nombre }}</option>{% endfor %}</select></div>
        <div class="mb-2"><label class="form-label fw-bold small">Dirección</label><input type="text" name="direccion_despacho" class="form-control" placeholder="Opcional si usa la del cliente"></div>
        <div class="mb-2"><label class="form-label fw-bold small">Observaciones</label><textarea name="observaciones" class="form-control" rows="2"></textarea></div>
      </div>
      <div class="modal-footer"><button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancelar</button><button type="submit" class="btn btn-gold rounded-pill px-4">Asignar</button></div>
    </form>
  </div>
</div>
{% endblock %}
EOF

python manage.py shell << 'EOF'
from django.db.models import Sum

# 1. Agregar vista bodega_web en orders/views.py
views_path = '/home/ubuntu/dulce_arte/orders/views.py'
with open(views_path, 'r', encoding='utf-8') as f:
    v_code = f.read()

if 'def bodega_web' not in v_code:
    bodega_func = """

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
"""
    with open(views_path, 'w', encoding='utf-8') as f:
        f.write(v_code + bodega_func)

# 2. Registrar /bodega/ en urls.py
urls_path = '/home/ubuntu/dulce_arte/dulce_arte_core/urls.py'
with open(urls_path, 'r', encoding='utf-8') as f:
    u_code = f.read()

if 'bodega_web' not in u_code:
    u_code = u_code.replace("from orders.views import gestion_web", "from orders.views import gestion_web, bodega_web")
    u_code = u_code.replace("path('gestion/', gestion_web, name='gestion_web'),", "path('gestion/', gestion_web, name='gestion_web'),\n    path('bodega/', bodega_web, name='bodega_web'),")
    with open(urls_path, 'w', encoding='utf-8') as f:
        f.write(u_code)

# 3. Agregar acceso directo a Panel Bodega en kanban.html
kanban_path = '/home/ubuntu/dulce_arte/orders/templates/orders/kanban.html'
with open(kanban_path, 'r', encoding='utf-8') as f:
    k_code = f.read()

if '/bodega/' not in k_code:
    k_code = k_code.replace('href="/gestion/"', 'href="/bodega/" class="btn btn-outline-light btn-sm me-2">📦 Bodega</a> <a href="/gestion/"')
    with open(kanban_path, 'w', encoding='utf-8') as f:
        f.write(k_code)

print("Panel Bodega (/bodega/) y Administración (/gestion/) listos")
EOF

rm -rf /tmp/eva2
sudo systemctl restart gunicorn
