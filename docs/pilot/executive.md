# Promedio ponderado — perfil ejecutivo

## Lectura para la decisión

El primer escenario obtiene **0.76** frente a **0.72** del segundo en la escala de 0 a 1. Usa el resultado como comparación ilustrativa bajo la ponderación acordada. El orden puede variar al cambiar los pesos, así que comprueba su sensibilidad antes de usarlo para una decisión.

Esta lectura requiere indicadores normalizados y pesos no negativos que sumen uno. El cálculo está en la [ecuación (5)](#ecuación-5). La distancia entre escenarios y la media temporal son diagnósticos complementarios del anexo metodológico.

## Ecuación 1

El modelo usa $q=(q_1,\ldots,q_n)$ y $w=(w_1,\ldots,w_n)$, con $n\geq 1$. Los indicadores $q_i$ son adimensionales y pertenecen a $[0,1]$. Los pesos son adimensionales, cumplen $w_i\geq 0$ y suman uno. Así se obtiene el puntaje adimensional $S$ en $[0,1]$.

$$
S(q,w)=\sum_{i=1}^{n}w_i q_i
$$

## Ecuación 2

El ejemplo usa $w=(0.6,0.4)$. Cada fila de $Q$ es un escenario y el orden de sus columnas coincide con el de los pesos.

$$
Q=\begin{pmatrix}0.8&0.7\\0.6&0.9\end{pmatrix}
$$

## Ecuación 3

La distancia cuadrática media $D$ compara los dos escenarios sobre los mismos indicadores. Es un diagnóstico separado que emplea los mismos pesos.

$$
D=\frac{\sum_{i=1}^{n}w_i (Q_{1i}-Q_{2i})^2}{\sum_{i=1}^{n}w_i}
$$

## Ecuación 4

Si el primer indicador se observa sobre tiempo normalizado $t\in[0,1]$ y se modela como $q_1(t)=t$, su media temporal $A$ es un diagnóstico separado.

$$
A=\int_0^1 q_1(t)\,dt=\frac{1}{2}
$$

## Ecuación 5

Las dos filas muestran la aplicación de la [ecuación (1)](#ecuación-1) a los escenarios de la [ecuación (2)](#ecuación-2).

$$
\begin{aligned}
S_1&=0.6(0.8)+0.4(0.7)=0.76\\
S_2&=0.6(0.6)+0.4(0.9)=0.72
\end{aligned}
$$

**Evidencia del modelo.** Ejemplo sintético y derivaciones algebraicas. Sotero verificó en Lean 4.36.0 que el puntaje está entre 0 y 1 bajo las hipótesis declaradas (O-01), y confirmó exactamente 0.76 y 0.72 para los escenarios publicados (O-02 y O-03). Consulta la [evidencia de verificación](sotero-integration.md).
