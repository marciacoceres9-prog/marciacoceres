# 👥 Análisis de Comportamiento de Clientes

**Proyecto 03 · Análisis Comercial · SQL + Segmentación**

---

## Descripción

Análisis de comportamiento de compra y segmentación básica de clientes en contexto de mueblería infantil (Sueñitos). Identifica patrones de compra para mejorar estrategia comercial, frecuencia de visitas y ticket promedio.

## Problema que resuelve

Sin segmentación, todos los clientes recibían el mismo trato comercial. Este análisis permitió identificar clientes frecuentes, clientes de alto valor y clientes inactivos, posibilitando estrategias diferenciadas.

## Herramientas utilizadas

- **SQL** — SELECT, WHERE, GROUP BY, ORDER BY, COUNT, AVG, SUM
- **Segmentación RFM simplificada** — Recency, Frequency, Monetary
- **Visualización HTML** — Dashboard interactivo de clientes

## Queries SQL utilizadas

### Ticket promedio por cliente
```sql
SELECT cliente_id, nombre,
       COUNT(pedido_id) AS total_pedidos,
       SUM(monto) AS total_gastado,
       AVG(monto) AS ticket_promedio
FROM pedidos
GROUP BY cliente_id, nombre
ORDER BY total_gastado DESC;
```

### Clientes inactivos (+90 días sin comprar)
```sql
SELECT cliente_id, nombre, MAX(fecha_pedido) AS ultima_compra,
       DATEDIFF(CURDATE(), MAX(fecha_pedido)) AS dias_inactivo
FROM pedidos
GROUP BY cliente_id, nombre
HAVING dias_inactivo > 90
ORDER BY dias_inactivo DESC;
```

### Segmentación por frecuencia
```sql
SELECT
  CASE
    WHEN COUNT(pedido_id) >= 5 THEN 'Frecuente'
    WHEN COUNT(pedido_id) >= 2 THEN 'Ocasional'
    ELSE 'Unico'
  END AS segmento,
  COUNT(DISTINCT cliente_id) AS cantidad_clientes
FROM pedidos
GROUP BY segmento;
```

## Estructura del proyecto

```
03-analisis-clientes/
├── index.html           ← Dashboard de segmentación
├── datos/
│   └── clientes-sample.csv ← Dataset de ejemplo
├── queries/
│   └── analisis.sql     ← Queries completas documentadas
└── README.md
```

## Cómo visualizar

Abrir `index.html` en el navegador. No requiere instalación.

---

*Marcia Coceres · Data Analyst Jr · [marciacoceres9@gmail.com](mailto:marciacoceres9@gmail.com)*
