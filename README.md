# tienda-aguas-eks

CRUD simple de una **tienda de aguas a domicilio**, con la misma arquitectura de tres capas en contenedores Docker desplegable en AWS EKS.

## Arquitectura

- **frontend/** — HTML + JS vanilla servido por NGINX. Hace de proxy `/api/` hacia el backend.
- **backend/** — API REST en Node.js (Express) que expone el CRUD de `productos` sobre MySQL.
- **db/** — MySQL 8 con `init.sql` que crea la base `tienda_aguas` y datos de ejemplo.
- **k8s/** — Manifiestos de Kubernetes (namespace, deployments, services, HPA, secret) para el namespace `aguas`.
- **.github/workflows/** — Pipeline CI/CD que construye las imágenes, las sube a ECR y despliega en EKS.

## Endpoints del backend

- `GET    /api/productos`
- `GET    /api/productos/:id`
- `POST   /api/productos`
- `PUT    /api/productos/:id`
- `DELETE /api/productos/:id`
- `GET    /api/health`

## Despliegue en EKS

Ver `k8s/README.txt`.
