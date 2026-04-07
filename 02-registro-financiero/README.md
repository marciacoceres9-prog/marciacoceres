# 💰 Registro Financiero Operativo

**Proyecto 02 · Reportería Diaria · Excel + Control de Gastos**

---

## Descripción

Sistema de registro y análisis de ventas y gastos diarios desarrollado para contexto gastronómico (Rotisería Doña Lita). Permite consolidar datos operativos para planificación, control de insumos y toma de decisiones semanales.

## Problema que resuelve

El negocio no tenía visibilidad clara de qué días eran más rentables ni qué insumos consumían más presupuesto. Este sistema generó esa visibilidad con un registro simple y reportes automáticos.

## Herramientas utilizadas

- **Excel** — Registro diario, fórmulas de suma condicional, formato condicional
- **Tablas dinámicas** — Consolidación semanal y mensual
- **Visualización HTML** — Dashboard de seguimiento de ingresos vs egresos

## Estructura del proyecto

```
02-registro-financiero/
├── index.html           ← Dashboard de ingresos vs egresos
├── datos/
│   └── registro-sample.csv ← Dataset de ejemplo (30 días)
└── README.md
```

## Variables registradas

| Campo | Tipo | Descripción |
|-------|------|-------------|
| Fecha | Date | Día del registro |
| Ventas | Número | Total cobrado en el día |
| Insumos | Número | Costo de materias primas |
| Personal | Número | Costo laboral diario |
| Otros | Número | Gastos varios (servicios, etc.) |
| Ganancia neta | Calculado | Ventas – (Insumos + Personal + Otros) |

## Cómo visualizar

Abrir `index.html` en el navegador. No requiere instalación.

---

*Marcia Coceres · Data Analyst Jr · [marciacoceres9@gmail.com](mailto:marciacoceres9@gmail.com)*
