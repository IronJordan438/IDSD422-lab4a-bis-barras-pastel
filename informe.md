# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** 10/12/2026

## Resumen ejecutivo

Se compararon los **días registrados** (frecuencia de observaciones) frente al **volumen de ventas en USD** y la **venta media diaria** entre la Sierra y la Costa (280 registros en 8 semanas). Aunque la **Sierra** concentra el **60.0%** de los días (168 vs. 112) y el **51.85%** del volumen total ($266,792 vs. $247,784), la **Costa** genera una **venta media diaria de $2,212.36** frente a **$1,588.05** en la Sierra (+39.3%). Esto permite a gerencia priorizar abastecimiento, dotación y campañas en la Costa por mayor rendimiento diario, sin descuidar la escala acumulada de la Sierra.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0.6 |
| Costa | 112 | 0.4 |
| **Total** | **280** | **1.0** |

### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Quito Norte | 56 | 0.2 |
| Quito Sur | 56 | 0.2 |
| Guayaquil Centro | 56 | 0.2 |
| Guayaquil Norte | 56 | 0.2 |
| Cuenca | 56 | 0.2 |
| **Total** | **280** | **1.0** |

*Verifica en voz alta: las absolutas suman 280 y las relativas suman 1.0. Escribe 2–3 líneas: ¿qué mide la frecuencia de días y qué NO mide?*
**Verificación:** las frecuencias absolutas suman **280** (`168 + 112 = 280` por región; `5 × 56 = 280` por sucursal) y las frecuencias relativas suman **1.0** (`0.6 + 0.4 = 1.0`; `5 × 0.2 = 1.0`). La frecuencia de días mide cuántos registros diarios existen por categoría (3 sucursales en Sierra × 56 días = 168; 2 en Costa × 56 días = 112), pero **no mide** cuánto dinero se vende (USD) ni el ticket o desempeño diario de cada tienda.


## 2. Barras de días

<img width="884" height="552" alt="barras_dias_region" src="https://github.com/user-attachments/assets/74c40e22-8e41-40ff-9f41-fe947177af84" />

- **Por región (`figuras/barras_dias_region.png`):** de un vistazo se ve que Sierra (168 días) supera en 56 días a Costa (112 días) porque agrupa más sucursales en la muestra. Se aplicaron título descriptivo, ejes rotulados con unidades (`Región` y `Días registrados`) y eje vertical desde `0` (`0` a `200`) sin truncar diferencias.


<img width="883" height="551" alt="barras_dias_sucursal" src="https://github.com/user-attachments/assets/0092fc1c-d933-41de-b2ac-68b77fb39a6b" />

- **Por sucursal (`figuras/barras_dias_sucursal.png`):** las cinco sucursales muestran exactamente **56 días** registrados cada una (0.2 de participación), reflejando una cobertura uniforme de 8 semanas. Se incluyó título claro, eje horizontal con unidad (`Días registrados`), escala desde `0` (`0` a `65`) y orientación horizontal para leer cómodamente los nombres de sucursal.

## 3. Días vs. volumen

Completa la tabla:

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60.0% | $266,792 | 51.85% | $1,588.05 |
| Costa | 112 | 40.0% | $247,784 | 48.15% | $2,212.36 |
| **Total** | **280** | **100.0%** | **$514,576** | **100.00%** | **$1,837.77** |

*Responde en 3–4 líneas: ¿qué región tiene más días? ¿Cuál vende más por día? ¿Por qué no coincide la respuesta? Declara la base (días o dólares).*
La **Sierra** tiene más días (**168 días**, 60.0% vs. **112 días**, 40.0% en Costa), pero la **Costa** vende más por día (**$2,212.36/día** vs. **$1,588.05/día** en Sierra). La respuesta no coincide porque **días** cuenta frecuencia de observaciones (sesgada por tener 3 sucursales en Sierra frente a 2 en Costa), mientras que la **venta media por día** divide **dólares** (`Ventas (USD)`) entre **días** (`Días`), normalizando el tamaño de la muestra. La base declarada de volumen y venta media es **dólares (USD)**, y la de frecuencia es **días**.

## 4. Barras de volumen

<img width="884" height="552" alt="barras_volumen_region" src="https://github.com/user-attachments/assets/c1b7e685-4ade-428d-a94e-273dee71cf61" />

- **Por región (`figuras/barras_volumen_region.png`):** se observa que Sierra lidera en ventas acumuladas (**$266,792**, 51.85%) sobre Costa (**$247,784**, 48.15%), una brecha de solo $19,008 pese a tener 56 días más. Se usó escala desde `$0` y formato de miles en `Ventas (USD)`.

<img width="961" height="581" alt="barras_volumen_sucursal" src="https://github.com/user-attachments/assets/01d4486d-30d8-47d4-b9be-e2452e32a2c1" />

- **Por sucursal (`figuras/barras_volumen_sucursal.png`):** Guayaquil Centro encabeza el ranking (**$130,917**; $2,337.80/día), seguida por Guayaquil Norte (**$116,867**), Quito Norte (**$108,537**), Quito Sur (**$85,784**) y Cuenca (**$72,471**). Están ordenadas por magnitud para identificar de inmediato el ranking de tiendas y son horizontales para evitar etiquetas amontonadas y facilitar la comparación de longitudes.

## 5. Pasteles!
- **Pastel por región:** inclúyelo y escribe una frase: ¿aporta algo frente a las barras?
<img width="649" height="658" alt="pastel_dias_region" src="https://github.com/user-attachments/assets/5c028f1d-307a-4ece-8dbf-9ad34ace3af3" />

**Pastel por región (`figuras/pastel_dias_region.png`):** con solo 2 categorías (60.0% Sierra y 40.0% Costa), confirma visualmente la proporción del todo, pero no aporta precisión adicional frente a las barras con escala desde cero para comparar magnitudes exactas.

- **Pastel por sucursal:** inclúyelo y explica por qué no permite comparar bien. ¿Qué gráfico usarías en su lugar?
<img width="812" height="733" alt="pastel_volumen_sucursal" src="https://github.com/user-attachments/assets/0948cdb1-5bc0-4560-8692-ce4c1b03bada" />

**Pastel por sucursal (`figuras/pastel_volumen_sucursal.png`):** con 5 porciones de tamaño cercano (25.4%, 22.7%, 21.1%, 16.7% y 14.1%), cuesta comparar ángulos y distinguir con rapidez el orden entre porciones adyacentes o separadas sin leer los porcentajes. En su lugar conviene usar un **gráfico de barras horizontales ordenadas** (como en la Sección 4).

## 6. Interpretación para gerencia

*Responde en 3–4 líneas: ¿qué región vende más por día, por qué no coincide con la que tiene más días y qué haría gerencia con esta información?*
La **Costa** vende más por día (**$2,212.36/día** frente a **$1,588.05/día** en la **Sierra**), lo que no coincide con la región con más días (**Sierra**, con 168 días vs. 112 en Costa) porque la Sierra suma tres tiendas en el registro y un mayor volumen acumulado total ($266,792 vs. $247,784). Con esta información, gerencia debería **enfocar campañas comerciales, inventario de alta rotación y capacidad operativa en las sucursales de la Costa** (especialmente Guayaquil Centro y Guayaquil Norte) para capturar su mayor venta diaria, y **revisar el desempeño de tiendas de menor venta media diaria** como Cuenca ($1,294.13/día) y Quito Sur ($1,531.86/día).

## Checklist antes de entregar
- [x] Las tablas cierran en 280 y 1.0.
- [x] Los títulos dicen qué se muestra.
- [x] Los ejes tienen unidades.
- [x] Las barras arrancan en cero.
- [x] Las barras de sucursal están ordenadas y son horizontales.
- [x] El pastel de región tiene una frase de evaluación.
- [x] El pastel de sucursal tiene un diagnóstico.
- [x] Cada gráfico tiene 2–3 líneas de interpretación con cifras.
- [x] El código corre desde la raíz del repositorio.
- [x] Los gráficos están guardados en `figuras/`.
