# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_diarias.csv en `ventas`
    #         Pista: pd.read_csv("data/ventas_diarias.csv")
    # ------------------------------------------------------------------
    ruta_csv = Path("data/ventas_diarias.csv")
    if not ruta_csv.exists():
        ruta_csv = Path("ventas_diarias.csv")

    ventas = pd.read_csv(ruta_csv)
    print(ventas.head())
    # ------------------------------------------------------------------
    # TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
    #         Pista: value_counts() y value_counts(normalize=True)
    #         Verifica que las absolutas suman 280 y las relativas 1.0.
    # ------------------------------------------------------------------
    dias_region = ventas["region"].value_counts()
    prop_region = ventas["region"].value_counts(normalize=True)

    dias_suc = ventas["sucursal"].value_counts()
    prop_suc = ventas["sucursal"].value_counts(normalize=True)

    assert dias_region.sum() == 280, "La suma absoluta por región debe ser 280"
    assert abs(prop_region.sum() - 1.0) < 1e-9, "La suma relativa por región debe ser 1.0"
    assert dias_suc.sum() == 280, "La suma absoluta por sucursal debe ser 280"
    assert abs(prop_suc.sum() - 1.0) < 1e-9, "La suma relativa por sucursal debe ser 1.0"
    # ------------------------------------------------------------------
    # TODO 3: barras de días por región
    #         - `plot(kind="bar")`
    #         - título, xlabel "Región", ylabel "Días registrados"
    #         - escala desde cero (set_ylim(0, 200))
    #         - guardar con guardar(fig, "barras_dias_region")
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(6, 3.8))
    dias_region.plot(kind="bar", color="#3527F5", edgecolor="white", ax=ax)
    ax.set_title("Días de venta por región (RetailAndina)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=0)
    ax.tick_params(axis="y", rotation=0)
    guardar(fig, "barras_dias_region")
    # ------------------------------------------------------------------
    # TODO 4: barras de días por sucursal
    #         - horizontales: `plot(kind="barh")`
    #         - xlabel "Días registrados", xlim 0–60
    #         - guardar con guardar(fig, "barras_dias_sucursal")
    # ------------------------------------------------------------------
    dias_suc_ord = dias_suc.sort_values(ascending=True)
    fig, ax = plt.subplots(figsize=(6, 3.8))
    dias_suc_ord.plot(kind="barh", color="#205080", edgecolor="white", ax=ax)
    ax.set_title("Días de venta por sucursal (RetailAndina)")
    ax.set_xlabel("Días registrados")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0, 65)
    ax.tick_params(axis="x", rotation=0)
    ax.tick_params(axis="y", rotation=0)
    guardar(fig, "barras_dias_sucursal")
    # ------------------------------------------------------------------
    # TODO 5: volumen por región y por sucursal
    #         Pista: ventas.groupby("region")["ventas"].sum()
    #                ventas.groupby("sucursal")["ventas"].sum()
    #         Calcula también la venta media por día (volumen / días).
    # ------------------------------------------------------------------
    vol_region = ventas.groupby("region")["ventas"].sum()
    media_dia_region = vol_region / dias_region

    vol_suc = ventas.groupby("sucursal")["ventas"].sum()
    media_dia_suc = vol_suc / dias_suc
    # ------------------------------------------------------------------
    # TODO 6: barras de volumen
    #         - por región: barras verticales, eje Y "Ventas (USD)",
    #           escala desde cero y separador de miles.
    #         - por sucursal: barras horizontales y ordenadas por magnitud,
    #           eje X "Ventas (USD)".
    #         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
    # ------------------------------------------------------------------
    vol_region_ord = vol_region.reindex(["Sierra", "Costa"])
    fig, ax = plt.subplots(figsize=(6, 3.8))
    vol_region_ord.plot(kind="bar", color="#3527F5", edgecolor="white", ax=ax)
    ax.set_title("Ventas totales por región (RetailAndina)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, 300000)
    ax.yaxis.set_major_formatter(FuncFormatter(lambda x, pos: f"${x:,.0f}"))
    ax.tick_params(axis="x", rotation=0)
    ax.tick_params(axis="y", rotation=0)
    guardar(fig, "barras_volumen_region")

    vol_suc_ord = vol_suc.sort_values(ascending=True)
    fig, ax = plt.subplots(figsize=(6.5, 4))
    vol_suc_ord.plot(kind="barh", color="#205080", edgecolor="white", ax=ax)
    ax.set_title("Ventas totales por sucursal, ordenadas por magnitud")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0, 150000)
    ax.xaxis.set_major_formatter(FuncFormatter(lambda x, pos: f"${x:,.0f}"))
    ax.tick_params(axis="x", rotation=0)
    ax.tick_params(axis="y", rotation=0)
    guardar(fig, "barras_volumen_sucursal")
    # ------------------------------------------------------------------
    # TODO 7: pastel de región (2 categorías)
    #         - `plot(kind="pie", autopct="%.1f%%", startangle=90)`
    #         - sin ylabel; título "Proporción de días por región"
    #         - guardar "pastel_dias_region"
    #         - En el informe: ¿aporta algo frente a las barras?
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(5.5, 4.5))
    dias_region.plot(
        kind="pie",
        ax=ax,
        autopct="%.1f%%",
        startangle=90,
        colors=["#3527F5", ORO],
    )
    ax.set_title("Proporción de días por región")
    ax.set_ylabel("")
    guardar(fig, "pastel_dias_region")

    # ------------------------------------------------------------------
    # TODO 8: pastel de sucursal (5 categorías)
    #         - mismo esquema, con la participación por volumen
    #         - guardar "pastel_volumen_sucursal"
    #         - En el informe: ¿se distingue la porción mayor de la segunda?
    # ------------------------------------------------------------------
        fig, ax = plt.subplots(figsize=(6, 5))
    vol_suc.sort_values(ascending=False).plot(
        kind="pie",
        ax=ax,
        autopct="%.1f%%",
        startangle=90,
    )
    ax.set_title("Participación en ventas (USD) por sucursal")
    ax.set_ylabel("")
    guardar(fig, "pastel_volumen_sucursal")
    # ------------------------------------------------------------------
    # TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
    #         Pista: print(pd.DataFrame({...})) y un print final.
    # ------------------------------------------------------------------
    print("\n-- Días por Región --")
    print(
        pd.DataFrame({
            "dias": dias_region,
            "proporcion": prop_region.round(3),
        })
    )

    print("\n-- Días por Sucursal --")
    print(
        pd.DataFrame({
            "dias": dias_suc,
            "proporcion": prop_suc.round(3),
        })
    )

    print("\n-- Días vs. Volumen por Región --")
    tabla_comp = pd.DataFrame({
        "dias": dias_region,
        "pct_dias": (prop_region * 100).round(2),
        "ventas_usd": vol_region,
        "pct_volumen": (vol_region / vol_region.sum() * 100).round(2),
        "venta_media_dia": media_dia_region.round(2),
    })
    print(tabla_comp)

    print("\n-- Resumen por Sucursal --")
    tabla_suc = pd.DataFrame({
        "dias": dias_suc,
        "ventas_usd": vol_suc,
        "pct_volumen": (vol_suc / vol_suc.sum() * 100).round(2),
        "venta_media_dia": media_dia_suc.round(2),
    }).sort_values("ventas_usd", ascending=False)
    print(tabla_suc)

    print(f"\nListo: revisa los 6 gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
