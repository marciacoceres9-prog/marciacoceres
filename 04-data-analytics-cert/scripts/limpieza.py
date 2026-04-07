# =====================================================
# LIMPIEZA Y EXPLORACIÓN DE DATOS - E-COMMERCE
# Proyecto Certificación Data Analytics 2025
# Marcia Coceres · Data Analyst Jr
# =====================================================

import pandas as pd
import numpy as np

# ── 1. CARGA DEL DATASET ──────────────────────────
df = pd.read_csv('datos/ecommerce-sample.csv', parse_dates=['fecha_pedido'])
print(f"Dataset cargado: {df.shape[0]} filas × {df.shape[1]} columnas")
print(df.head())

# ── 2. EXPLORACIÓN INICIAL ────────────────────────
print("\n=== TIPOS DE DATOS ===")
print(df.dtypes)

print("\n=== VALORES NULOS ===")
print(df.isnull().sum())

print("\n=== ESTADÍSTICAS DESCRIPTIVAS ===")
print(df.describe())

# ── 3. LIMPIEZA ───────────────────────────────────

# 3.1 Eliminar duplicados
n_duplicados = df.duplicated().sum()
df = df.drop_duplicates()
print(f"\nDuplicados eliminados: {n_duplicados}")

# 3.2 Rellenar nulos en columnas categóricas
df['categoria'] = df['categoria'].fillna('Sin categoría')
df['ciudad'] = df['ciudad'].fillna('Desconocida')

# 3.3 Eliminar filas con monto nulo o negativo
df = df[df['monto'] > 0]
df = df.dropna(subset=['monto'])

# 3.4 Normalizar texto
df['categoria'] = df['categoria'].str.strip().str.title()
df['ciudad'] = df['ciudad'].str.strip().str.title()

# 3.5 Extraer variables de fecha
df['mes'] = df['fecha_pedido'].dt.month
df['trimestre'] = df['fecha_pedido'].dt.quarter
df['año'] = df['fecha_pedido'].dt.year
df['dia_semana'] = df['fecha_pedido'].dt.day_name()

print(f"\nDataset limpio: {df.shape[0]} filas")

# ── 4. ANÁLISIS EXPLORATORIO ──────────────────────

# KPIs generales
total_ventas = df['monto'].sum()
ticket_promedio = df['monto'].mean()
total_pedidos = len(df)
clientes_unicos = df['cliente_id'].nunique()

print("\n=== KPIs PRINCIPALES ===")
print(f"Ventas totales:    ${total_ventas:,.0f}")
print(f"Ticket promedio:   ${ticket_promedio:,.0f}")
print(f"Total pedidos:     {total_pedidos}")
print(f"Clientes únicos:   {clientes_unicos}")

# Ventas por categoría
print("\n=== VENTAS POR CATEGORÍA ===")
cat_ventas = df.groupby('categoria')['monto'].agg(['sum','count','mean']).sort_values('sum', ascending=False)
print(cat_ventas)

# Ventas por mes
print("\n=== VENTAS MENSUALES ===")
mensual = df.groupby('mes')['monto'].sum().reset_index()
mensual.columns = ['mes', 'ventas']
print(mensual)

# Top ciudades
print("\n=== TOP 5 CIUDADES ===")
top_ciudades = df.groupby('ciudad')['monto'].sum().sort_values(ascending=False).head(5)
print(top_ciudades)

# ── 5. EXPORTAR DATASET LIMPIO ────────────────────
df.to_csv('datos/ecommerce-limpio.csv', index=False)
print("\n✓ Dataset limpio exportado: datos/ecommerce-limpio.csv")
