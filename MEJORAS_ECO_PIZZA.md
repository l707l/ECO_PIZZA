# ECO_PIZZA — Evidencias de Despliegue y Mejoras frente a PIZZA_HUT_MVP

Documento técnico y visual con las capturas del sistema en ejecución y las mejoras implementadas en **ECO_PIZZA** respecto a la versión base (**PIZZA_HUT_MVP**).

---

## 1. Comparativa de Arquitectura y Mejoras

| Área | PIZZA_HUT_MVP (v1) | ECO_PIZZA (v2) |
| :--- | :--- | :--- |
| **Control de Stock e Inventario** | Disponibilidad booleana simple (`isAvailable`) | Stock dinámico calculado por receta (`pizza_ingredients`), ingredientes en gramos (`ingredients`), tamaños (`sizes` con `recipeMultiplier`) y `InventoryController` |
| **Costos de Producción** | No incluido | Nuevo módulo `ProductionCostController` (`/api/production/catalog-costs`, `/estimate`) para márgenes y simulador de lotes |
| **Finanzas (P&L) y Mermas** | No incluido | Nuevos módulos `FinancialDashboardController` (`/api/analytics/profit-loss`) y `ProductLossController` (`/api/losses`) para control de mermas y utilidad neta |
| **Facturación Electrónica SUNAT / RENIEC** | No incluido | Integración con Decolecta (consulta DNI/RUC) y Nubefact (boletas, facturas y notas de crédito) en `SunatReniecController` |
| **Pasarela de Pagos** | Registro básico de pagos | Integración con **Mercado Pago Perú** (Checkout Bricks + Yape) en `MercadoPagoController` |
| **Autenticación y Seguridad** | JWT básico | JWT + Refresh Token + Google OAuth2 + Recuperación por correo SMTP (`AuthRecoveryAndGoogleController`) + Rate Limiting anti-DDoS por IP |
| **Configuración de Delivery** | Tarifa fija | Tarifa configurable dinámicamente desde el panel admin (`StoreSettingsController` / `app_settings`) |
| **Compatibilidad Dual BD** | MySQL | Soporte para SQL Server y MySQL (`OrderController.isMySqlDatabase()` + `seed_mysql_ecopizza.sql`) |

---

## 2. Capturas de Pantalla — ECO_PIZZA en Ejecución

### Vistas Públicas (Cliente)
- **Inicio (`/`):** [01_ecopizza_home.png](evidencias/01_ecopizza_home.png)
- **Menú con Stock Dinámico (`/menu`):** [02_ecopizza_menu.png](evidencias/02_ecopizza_menu.png)
- **Extras y Bebidas (`/extras`):** [03_ecopizza_extras.png](evidencias/03_ecopizza_extras.png)
- **Promociones (`/promociones`):** [04_ecopizza_promociones.png](evidencias/04_ecopizza_promociones.png)
- **Inicio de Sesión (`/join`):** [05_ecopizza_login.png](evidencias/05_ecopizza_login.png)

### Panel Administrativo (Nuevos Módulos)
- **Dashboard Ejecutivo (`/admin/dashboard`):** [06_ecopizza_admin_dashboard.png](evidencias/06_ecopizza_admin_dashboard.png)
- **Stock e Inventario (`/admin/inventario`):** [07_ecopizza_admin_inventario.png](evidencias/07_ecopizza_admin_inventario.png)
- **Costos de Producción (`/admin/costos-produccion`):** [08_ecopizza_admin_costos_produccion.png](evidencias/08_ecopizza_admin_costos_produccion.png)
- **Pérdidas y Ganancias (`/admin/finanzas`):** [09_ecopizza_admin_finanzas.png](evidencias/09_ecopizza_admin_finanzas.png)
- **Pizzas y Recetas (`/pizzas`):** [10_ecopizza_admin_pizzas_recetas.png](evidencias/10_ecopizza_admin_pizzas_recetas.png)
- **Tarifa de Delivery (`/admin/delivery`):** [11_ecopizza_admin_delivery.png](evidencias/11_ecopizza_admin_delivery.png)

### Comparativa con Versión Anterior (PIZZA_HUT_MVP)
- **PIZZA_HUT_MVP Inicio:** [12_comparativa_pizzahut_mvp_home.png](evidencias/12_comparativa_pizzahut_mvp_home.png)
- **PIZZA_HUT_MVP Menú:** [13_comparativa_pizzahut_mvp_menu.png](evidencias/13_comparativa_pizzahut_mvp_menu.png)

---

## 3. Restaurar Base de Datos MySQL de Prueba

```bash
mysql -u root -e "CREATE DATABASE IF NOT EXISTS ecopizza_bd;"
mysql -u root ecopizza_bd < seed_mysql_ecopizza.sql
```

**Credenciales Admin de prueba:**
- **Email:** `admin@pizzahut.com`
- **Password:** `Password123!`
