# RetailPro: análisis de ventas con SQL

Proyecto del curso de Data Analytics de Coderhouse sobre RetailPro, una distribuidora de tecnología. La base tiene clientes, productos, categorías y 10 ventas de marzo de 2024.

## Herramientas

- SQL Server
- VS Code con la extensión SQL Server (mssql)
- GitHub

## Scripts

| Archivo | Contenido |
|---|---|
| `ventas_tech_db.sql` | Crea la base y carga los datos |
| `m4_consultas_negocio.sql` | Resumen del mes, ranking de productos y clientes recurrentes |
| `m5_consultas_joins.sql` | Ventas con todos sus datos, clientes y productos sin ventas |

## Cómo ejecutarlos

1. Clonar el repositorio:

   ```bash
   git clone https://github.com/th1ago21/retailpro-proyecto.git
   ```

2. Abrir la carpeta en VS Code y conectarse a SQL Server.
3. Ejecutar primero `ventas_tech_db.sql`. Si la base ya existe, borra las tablas y las vuelve a cargar.
4. Ejecutar `m4_consultas_negocio.sql` y después `m5_consultas_joins.sql`.

## Principales resultados

- Se facturaron 6444 en 10 pedidos.
- El producto 1 (Laptop Pro 15) junta el 56% de la facturación.
- Computación es el 77% de lo facturado.

## Autor

Thiago Mioni
