# ECO_PIZZA — Plataforma Web de Gestión y Venta de Pizzas

Sistema Full-Stack (**Spring Boot 4 / Java 21** + **Angular 20** + **MySQL 8 / SQL Server**) con control dinámico de stock por recetas, costos de producción, panel financiero (P&L), control de mermas, facturación electrónica SUNAT/RENIEC, pasarela Mercado Pago / Yape y autenticación JWT + Google OAuth2.

> Ver comparativa técnica completa frente a la versión anterior en [MEJORAS_ECO_PIZZA.md](MEJORAS_ECO_PIZZA.md).

---

## 1. Galería de Evidencias (Sistema Desplegado)

### Vistas Públicas
| Inicio (`/`) | Menú con Stock Dinámico (`/menu`) |
| :---: | :---: |
| ![Inicio](evidencias/01_ecopizza_home.png) | ![Menú](evidencias/02_ecopizza_menu.png) |

| Extras (`/extras`) | Promociones (`/promociones`) | Login (`/join`) |
| :---: | :---: | :---: |
| ![Extras](evidencias/03_ecopizza_extras.png) | ![Promociones](evidencias/04_ecopizza_promociones.png) | ![Login](evidencias/05_ecopizza_login.png) |

### Panel Administrativo
| Dashboard Ejecutivo (`/admin/dashboard`) | Stock e Inventario (`/admin/inventario`) |
| :---: | :---: |
| ![Dashboard](evidencias/06_ecopizza_admin_dashboard.png) | ![Inventario](evidencias/07_ecopizza_admin_inventario.png) |

| Costos de Producción (`/admin/costos-produccion`) | Pérdidas y Ganancias (`/admin/finanzas`) |
| :---: | :---: |
| ![Costos](evidencias/08_ecopizza_admin_costos_produccion.png) | ![Finanzas](evidencias/09_ecopizza_admin_finanzas.png) |

| Pizzas y Recetas (`/pizzas`) | Tarifa de Delivery (`/admin/delivery`) |
| :---: | :---: |
| ![Recetas](evidencias/10_ecopizza_admin_pizzas_recetas.png) | ![Delivery](evidencias/11_ecopizza_admin_delivery.png) |

### Comparativa con Versión Anterior (`PIZZA_HUT_MVP`)
| Versión Anterior — Inicio | Versión Anterior — Menú |
| :---: | :---: |
| ![v1 Home](evidencias/12_comparativa_pizzahut_mvp_home.png) | ![v1 Menu](evidencias/13_comparativa_pizzahut_mvp_menu.png) |

---

## 2. Despliegue desde Cero (Local con MySQL)

### Requisitos
- **Java 21** (JDK 21)
- **Node.js 20+** y `npm`
- **MySQL 8+** (o SQL Server)

### Paso 1: Clonar el repositorio
```bash
git clone https://github.com/l707l/ECO_PIZZA.git
cd ECO_PIZZA
```

### Paso 2: Crear e importar la base de datos MySQL (`ecopizza_bd`)
El archivo [`seed_mysql_ecopizza.sql`](seed_mysql_ecopizza.sql) incluye el esquema completo, categorías, tamaños, pizzas, recetas (`pizza_ingredients`), inventario de ingredientes (`ingredients`), extras, métodos de pago, promociones, `app_settings` (`DELIVERY_FEE = 5.00`) y el usuario administrador:

```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS ecopizza_bd;"
mysql -u root ecopizza_bd < seed_mysql_ecopizza.sql
```

### Paso 3: Iniciar el Backend (Spring Boot)
```bash
cd Backend/ecopizza
chmod +x gradlew

SERVER_PORT=8090 \
DB_URL="jdbc:mysql://localhost:3306/ecopizza_bd?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=America/Lima" \
SPRING_DATASOURCE_USERNAME=root \
SPRING_DATASOURCE_PASSWORD="" \
SPRING_DATASOURCE_DRIVER_CLASS_NAME=com.mysql.cj.jdbc.Driver \
SPRING_JPA_HIBERNATE_DDL_AUTO=update \
APP_CORS_ALLOWED_ORIGINS="http://localhost:4201,http://127.0.0.1:4201,http://localhost:4200" \
./gradlew bootRun
```
*(Si usas el puerto por defecto `8089`, omite `SERVER_PORT=8090` y ajusta `Frontend/src/environments/environment.ts` según corresponda).*

### Paso 4: Iniciar el Frontend (Angular)
En otra terminal:
```bash
cd Frontend
npm install
npx ng serve --port 4201
```
- **Frontend:** `http://localhost:4201`
- **Backend API:** `http://localhost:8090/api`

---

## 3. Guía de Pruebas (Agentes, API REST, UI y Unitarias)

### Credenciales Admin de Prueba
- **Email:** `admin@pizzahut.com`
- **Password:** `Password123!`

### A. Pruebas de API REST con JWT (`curl` / Agentes)
1. **Autenticarse (`POST /api/ingresar`) y extraer el JWT:**
```bash
TOKEN=$(curl -s -X POST http://localhost:8090/api/ingresar \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@pizzahut.com","password":"Password123!"}' \
  | python3 -c "import sys,json; print(json.load(sys.stdin)['data']['token'])")
```

2. **Consultar endpoints públicos:**
```bash
curl -s http://localhost:8090/api/pizzas
curl -s http://localhost:8090/api/categories
curl -s http://localhost:8090/api/sizes
curl -s http://localhost:8090/api/extras
curl -s http://localhost:8090/api/payment-methods/active
```

3. **Consultar endpoints protegidos con `Authorization: Bearer $TOKEN`:**
```bash
curl -s -H "Authorization: Bearer $TOKEN" "http://localhost:8090/api/orders/complete?limit=50"
curl -s -H "Authorization: Bearer $TOKEN" http://localhost:8090/api/production/catalog-costs
curl -s -H "Authorization: Bearer $TOKEN" http://localhost:8090/api/analytics/profit-loss
curl -s -H "Authorization: Bearer $TOKEN" http://localhost:8090/api/losses
curl -s -H "Authorization: Bearer $TOKEN" http://localhost:8090/api/settings/delivery-fee
```

> **Nota:** El backend incluye *rate limiting* por IP (`15 req/min` en auth, `60 req/min` en escritura y `240 req/min` en general).

### B. Pruebas E2E / Navegador (Playwright / Puppeteer / Selenium)
- Apuntar a `http://localhost:4201`
- Iniciar sesión en `/join` con `admin@pizzahut.com` / `Password123!`
- Validar vistas de cliente (`/menu`, `/extras`, `/promociones`, `/cart`) y admin (`/admin/dashboard`, `/admin/inventario`, `/admin/costos-produccion`, `/admin/finanzas`, `/pizzas`, `/admin/delivery`).

### C. Pruebas Automatizadas del Código
- **Backend (JUnit + JaCoCo):**
  ```bash
  cd Backend/ecopizza && ./gradlew test
  ```
- **Frontend (Karma + Jasmine):**
  ```bash
  cd Frontend && npm test -- --watch=false
  ```

### D. Inspección Directa de Base de Datos
```bash
mysql -u root ecopizza_bd -e "SHOW TABLES;"
```
