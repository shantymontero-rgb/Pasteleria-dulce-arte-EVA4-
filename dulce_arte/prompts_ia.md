# 🤖 Registro y Evidencia de Uso de Inteligencia Artificial (prompts_ia.md)

**Asignatura:** Desarrollo y Arquitectura Web / Taller de Integración  
**Proyecto:** Sistema de Trazabilidad y Pedidos para Pastelería Artesanal (Dulce Arte)  
**Entorno de Despliegue:** AWS EC2 (Ubuntu 24.04 LTS) - IP: 100.56.190.180  

---

## 1. Declaración de Uso de Herramientas de IA
Durante el ciclo de desarrollo, depuración y puesta en producción del proyecto *Pastelería Dulce Arte*, se empleó asistencia de Inteligencia Artificial como copiloto técnico para optimizar la arquitectura, generar scripts de datos relacionales, resolver incidencias de enrutamiento y configurar el proxy inverso Nginx con Gunicorn.

---

## 2. Bitácora de Prompts y Soluciones Técnicas

### Iteración 1: Estructuración del Modelo de Datos y BOM
* **Objetivo:** Definir la relación de materiales de repostería (BOM) y el descuento automático de inventario.
* **Prompt empleado:**
  > *"Diseñar los modelos Django para una pastelería artesanal donde cada Receta tenga una lista de materiales (RecetaInsumo) asociada a Insumos en bodega, permitiendo descontar stock proporcionalmente a las porciones cuando un pedido pasa a preparación."*
* **Resultado técnico obtenido:**
  * Declaración de modelos relacionales `Insumo`, `Receta` y `RecetaInsumo` con llaves foráneas y borrado en cascada.
  * Lógica transaccional en vista Django para el cálculo del factor de porciones y descuento seguro sobre `stock_actual`.

---

### Iteración 2: Tablero Kanban Asíncrono con JavaScript Fetch
* **Objetivo:** Actualizar los 5 estados operativos de los pedidos sin recarga de página.
* **Prompt empleado:**
  > *"Construir un tablero Kanban con Bootstrap 5 y JavaScript con Fetch API que consuma un endpoint Django POST para cambiar el estado del pedido de forma asíncrona, incluyendo retroceso de estados y archivado de pedidos entregados."*
* **Resultado técnico obtenido:**
  * Implementación de botones con eventos asíncronos hacia `/pedidos/<id>/actualizar/`.
  * Integración de `@csrf_exempt` y soporte híbrido para payloads en `FormData` y `application/json`.
  * Flujo bidireccional (avanzar a siguiente etapa / retroceder) y eliminación visual en tiempo real de pedidos archivados.

---

### Iteración 3: Depuración y Respaldo en AWS EC2 (Gunicorn + Nginx)
* **Objetivo:** Resolver errores 502 Bad Gateway y configuración de archivos multimedia `/media/` para comprobantes de despacho.
* **Prompt empleado:**
  > *"Configurar Nginx como proxy inverso hacia Gunicorn en Ubuntu 24.04, asegurando el servicio de comprobantes de despacho en /media/ y permisos de usuario www-data sin bloqueos de lectura."*
* **Resultado técnico obtenido:**
  * Directiva `location /media/` mapeada a `/home/ubuntu/dulce_arte/media/`.
  * Asignación de permisos `775` y grupo `www-data` para persistencia de firmas y recibos digitales.
  * Verificación de servicio activo mediante `systemctl` y respuestas HTTP 200 OK.

---

## 3. Conclusión y Buenas Prácticas
El uso de IA permitió reducir tiempos de diagnóstico ante inconsistencias de nombres de campos en Django Admin, estandarizar la presentación de unidades en bodega (Kilogramos, Litros, Unidades) y garantizar que la plataforma cumpla íntegramente los estándares de evaluación y despliegue en producción.
