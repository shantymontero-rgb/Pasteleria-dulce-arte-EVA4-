# 🤖 Registro y Evidencia de Uso de Inteligencia Artificial (prompts_ia.md)

**Asignatura:** Programación Backend  
**Proyecto:** Sistema de Trazabilidad y Pedidos para Pastelería Artesanal (Dulce Arte)  
**Entorno de Despliegue:** AWS EC2 (Ubuntu 24.04 LTS) - IP: 100.56.190.180  

---

## 1. Declaración de Uso de Herramientas de IA
En el marco de la asignatura **Programación Backend**, se utilizó asistencia de Inteligencia Artificial como herramienta de apoyo técnico para la formulación de modelos relacionales en Django ORM, la implementación de lógica de negocio transaccional (descuento de inventario BOM), la resolución de conflictos en endpoints REST asíncronos y la configuración de servicios del backend en producción bajo arquitectura AWS EC2 con Gunicorn y Nginx.

---

## 2. Bitácora de Prompts y Soluciones de Backend

### Iteración 1: Modelado de Datos Relacional y Lógica de Negocio BOM
* **Objetivo de Backend:** Diseñar modelos normalizados con Django ORM para la Lista de Materiales (BOM) y automatizar el descuento de stock físico al pasar a preparación en cocina.
* **Prompt empleado:**
  > *"Diseñar los modelos Django para una pastelería artesanal donde cada Receta tenga una lista de materiales (RecetaInsumo) asociada a Insumos en bodega, permitiendo descontar stock proporcionalmente a las porciones cuando un pedido pasa a preparación."*
* **Resultado técnico en el Backend:**
  * Modelos relacionales `Insumo`, `Receta` y `RecetaInsumo` con llaves foráneas (`ForeignKey`), reglas de integridad y llaves únicas compuestas.
  * Lógica transaccional en la vista para iterar sobre `receta.materiales.all()`, calcular factores de porción y actualizar `stock_actual` de forma segura.

---

### Iteración 2: Endpoints REST y Manejo de Peticiones Asíncronas
* **Objetivo de Backend:** Exponer endpoints HTTP eficientes para actualizar estados operativos por POST/Fetch, resolviendo tokens CSRF y formatos de carga.
* **Prompt empleado:**
  > *"Construir un tablero Kanban con Bootstrap 5 y JavaScript con Fetch API que consuma un endpoint Django POST para cambiar el estado del pedido de forma asíncrona, incluyendo retroceso de estados y archivado de pedidos entregados."*
* **Resultado técnico en el Backend:**
  * Creación del endpoint `/pedidos/<id>/actualizar/` con soporte dual para `FormData` y payloads JSON vía `request.body`.
  * Exclusión lógica en base de datos (`exclude(estado__in=['ENTREGADO', 'FINALIZADO'])`) para optimizar la carga del tablero.

---

### Iteración 3: Configuración del Servidor de Producción (Gunicorn + Nginx)
* **Objetivo de Backend:** Desplegar el servicio WSGI de Django en Linux y gestionar la persistencia y entrega de archivos multimedia (comprobantes de despacho).
* **Prompt empleado:**
  > *"Configurar Nginx como proxy inverso hacia Gunicorn en Ubuntu 24.04, asegurando el servicio de comprobantes de despacho en /media/ y permisos de usuario www-data sin bloqueos de lectura."*
* **Resultado técnico en el Backend:**
  * Mapeo de sockets y proxy inverso hacia Gunicorn en `127.0.0.1:8000`.
  * Configuración de directiva `location /media/` con permisos de sistema de archivos (`775` y grupo `www-data`) para firmas y comprobantes.

---

## 3. Conclusión
El uso guiado de IA facilitó el cumplimiento estricto de las reglas de negocio del caso, la coherencia de migraciones relacionales y la estabilización del entorno de backend en la nube, garantizando un servicio web robusto y listo para evaluación.
