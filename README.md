# Pastelería Dulce Arte — Sistema de Gestión Cloud (EVA 4)

Aplicación web full-stack para gestión de pedidos, clientes, recetas y producción en cocina, desplegada sobre arquitectura distribuida en AWS.

## Arquitectura y Tecnologías
* **Frontend:** HTML5, CSS3, JavaScript (Fetch API) servido con **Nginx** en **AWS EC2**.
* **Backend:** **Python 3 / Django REST Framework** ejecutado con **Gunicorn** en **AWS EC2**.
* **Base de datos:** **PostgreSQL** en **Amazon RDS** (cifrado KMS y Security Group restringido).
* **Almacenamiento y Automatización:** **Amazon S3** (cifrado SSE-S3 y Block Public Access), **CloudWatch**, **AWS Lambda** y **Amazon SNS**.
* **Seguridad:** Autenticación **JWT** (`djangorestframework-simplejwt`) + Sesión, contraseñas con **PBKDF2**, y análisis **SAST (SonarQube Cloud)** / **DAST (OWASP ZAP)**.

## Estructura del Repositorio
* `dulce_arte_core/`: Configuración principal de Django (`settings.py`, `urls.py`, `wsgi.py`).
* `gestion/` / apps del proyecto: Modelos, serializers, vistas API REST y plantillas frontend.
* `requirements.txt`: Dependencias del proyecto.
* `manage.py`: Utilidad de administración de Django.

## Endpoints Principales
* `GET /api/clientes/` — Listado de clientes registrados en formato JSON.
* `GET / POST / PUT / DELETE /api/...` — Operaciones CRUD de pedidos, productos y gestión operativa.
* `POST /api/token/` — Obtención de tokens JWT (`access` y `refresh`).
