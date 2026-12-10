# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
#         Pista: read.csv("data/ventas_diarias.csv")
# ---------------------------------------------------------------------------
ruta_csv <- if (file.exists("data/ventas_diarias.csv")) {
  "data/ventas_diarias.csv"
} else {
  "ventas_diarias.csv"
}
ventas <- read.csv(ruta_csv)
print(head(ventas))
# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Pista: count(region) |> mutate(prop = n / sum(n))
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------
freq_reg <- ventas %>%
  count(region, name = "dias") %>%
  mutate(prop = dias / sum(dias))

freq_suc <- ventas %>%
  count(sucursal, name = "dias") %>%
  mutate(prop = dias / sum(dias))

stopifnot(sum(freq_reg$dias) == 280)
stopifnot(abs(sum(freq_reg$prop) - 1.0) < 1e-9)
stopifnot(sum(freq_suc$dias) == 280)
stopifnot(abs(sum(freq_suc$prop) - 1.0) < 1e-9)
# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         - geom_col() con reorder(region, -n)
#         - labs(title, x = "Región", y = "Días registrados")
#         - escala desde cero: scale_y_continuous(limits = c(0, 200))
#         - guardar con guardar(p, "barras_dias_region")
# ---------------------------------------------------------------------------
p_dias_reg <- ggplot(freq_reg, aes(x = reorder(region, -dias), y = dias, fill = region)) +
  geom_col(color = "white", show.legend = FALSE) +
  scale_fill_manual(values = c("Sierra" = "#3527F5", "Costa" = ORO)) +
  labs(
    title = "Días de venta por región (RetailAndina)",
    x = "Región",
    y = "Días registrados"
  ) +
  scale_y_continuous(limits = c(0, 200)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 0), axis.text.y = element_text(angle = 0))

guardar(p_dias_reg, "barras_dias_region", width = 6, height = 3.8)
# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         - horizontales: aes(x = n, y = reorder(sucursal, n)) + geom_col()
#         - x = "Días registrados", y = NULL
#         - scale_x_continuous(limits = c(0, 60))
#         - guardar "barras_dias_sucursal"
# ---------------------------------------------------------------------------
p_dias_suc <- ggplot(freq_suc, aes(x = dias, y = reorder(sucursal, dias))) +
  geom_col(fill = AZUL, color = "white") +
  labs(
    title = "Días de venta por sucursal (RetailAndina)",
    x = "Días registrados",
    y = "Sucursal"
  ) +
  scale_x_continuous(limits = c(0, 65)) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 0), axis.text.y = element_text(angle = 0))

guardar(p_dias_suc, "barras_dias_sucursal", width = 6.5, height = 4)
# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal
#         Pista: group_by(region) |> summarise(ventas = sum(ventas))
#                group_by(sucursal) |> summarise(ventas = sum(ventas))
#         Calcula también la venta media por día (volumen / días).
# ---------------------------------------------------------------------------
vol_reg <- ventas %>%
  group_by(region) %>%
  summarise(
    dias = n(),
    ventas_usd = sum(ventas),
    venta_media_dia = ventas_usd / dias,
    .groups = "drop"
  ) %>%
  mutate(
    pct_dias = dias / sum(dias) * 100,
    pct_volumen = ventas_usd / sum(ventas_usd) * 100
  )

vol_suc <- ventas %>%
  group_by(sucursal) %>%
  summarise(
    dias = n(),
    ventas_usd = sum(ventas),
    venta_media_dia = ventas_usd / dias,
    .groups = "drop"
  ) %>%
  mutate(
    pct_volumen = ventas_usd / sum(ventas_usd) * 100,
    prop = ventas_usd / sum(ventas_usd)
  )
# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         - por región: geom_col(), eje Y "Ventas (USD)",
#           escala desde cero y labels = label_comma().
#         - por sucursal: horizontales y ordenadas por magnitud,
#           eje X "Ventas (USD)".
#         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
# ---------------------------------------------------------------------------
p_vol_reg <- ggplot(vol_reg, aes(x = reorder(region, -ventas_usd), y = ventas_usd, fill = region)) +
  geom_col(color = "white", show.legend = FALSE) +
  scale_fill_manual(values = c("Sierra" = "#3527F5", "Costa" = ORO)) +
  labs(
    title = "Ventas totales por región (RetailAndina)",
    x = "Región",
    y = "Ventas (USD)"
  ) +
  scale_y_continuous(limits = c(0, 300000), labels = label_dollar(prefix = "$", big.mark = ",")) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 0), axis.text.y = element_text(angle = 0))

guardar(p_vol_reg, "barras_volumen_region", width = 6, height = 3.8)

p_vol_suc <- ggplot(vol_suc, aes(x = ventas_usd, y = reorder(sucursal, ventas_usd))) +
  geom_col(fill = AZUL, color = "white") +
  labs(
    title = "Ventas totales por sucursal, ordenadas por magnitud",
    x = "Ventas (USD)",
    y = "Sucursal"
  ) +
  scale_x_continuous(limits = c(0, 150000), labels = label_dollar(prefix = "$", big.mark = ",")) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 0), axis.text.y = element_text(angle = 0))

guardar(p_vol_suc, "barras_volumen_sucursal", width = 6.5, height = 4)
# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         - geom_col(width = 1) + coord_polar("y") + theme_void()
#         - etiquetas con percent(prop, accuracy = 0.1) y geom_text()
#         - guardar "pastel_dias_region"
#         - En el informe: ¿aporta algo frente a las barras?
# ---------------------------------------------------------------------------
pastel_reg_df <- freq_reg %>%
  arrange(desc(region)) %>%
  mutate(
    etiqueta = percent(prop, accuracy = 0.1),
    ypos = cumsum(prop) - 0.5 * prop
  )

p_pastel_reg <- ggplot(pastel_reg_df, aes(x = "", y = prop, fill = region)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  scale_fill_manual(values = c("Sierra" = "#3527F5", "Costa" = ORO)) +
  geom_text(aes(y = ypos, label = etiqueta), color = "white", size = 4) +
  labs(title = "Proporción de días por región", fill = "Región") +
  theme_void()

guardar(p_pastel_reg, "pastel_dias_region", width = 5.5, height = 4.5)
# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías)
#         - mismo esquema, con la participación por volumen
#         - guardar "pastel_volumen_sucursal"
#         - En el informe: ¿se distingue la porción mayor de la segunda?
# ---------------------------------------------------------------------------
pastel_suc_df <- vol_suc %>%
  arrange(desc(ventas_usd)) %>%
  mutate(
    etiqueta = percent(prop, accuracy = 0.1),
    ypos = cumsum(prop) - 0.5 * prop
  )

p_pastel_suc <- ggplot(pastel_suc_df, aes(x = "", y = prop, fill = reorder(sucursal, -ventas_usd))) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  geom_text(aes(y = ypos, label = etiqueta), color = "white", size = 3.5) +
  labs(title = "Participación en ventas (USD) por sucursal", fill = "Sucursal") +
  theme_void()

guardar(p_pastel_suc, "pastel_volumen_sucursal", width = 6, height = 5)
# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
#         Pista: print(...) y cat("Listo: revisa los gráficos en figuras/\n")
# ---------------------------------------------------------------------------
cat("\n-- Días por Región --\n")
print(mutate(freq_reg, prop = round(prop, 3)))

cat("\n-- Días por Sucursal --\n")
print(mutate(freq_suc, prop = round(prop, 3)))

cat("\n-- Días vs. Volumen por Región --\n")
print(mutate(vol_reg, across(where(is.numeric), ~round(.x, 2))))

cat("\n-- Resumen por Sucursal --\n")
print(
  vol_suc %>%
    select(-prop) %>%
    arrange(desc(ventas_usd)) %>%
    mutate(across(where(is.numeric), ~round(.x, 2)))
)
cat("Listo: revisa los gráficos en figuras/\n")
