# Hallazgos y decisiones

Datos de mercado de Bloomberg al 26-11-2026. Este documento no contiene posiciones del BCB.

## 1. Modelo (script 02)

**El VAR.** Mensual, de 1994-01 a 2026-10, con 2 rezagos (HQ), 12 variables en tres bloques:
- **Política:** EFFR.
- **Financiero:** 2Y, 10Y, prima por plazo 10Y (ACM), dólar (DXY), oro, Nasdaq 100, spread de alto rendimiento.

**Índice tecnológico: Nasdaq 100** (sugerencia de la mesa). El sector tecnología del S&P 500 sigue la clasificación GICS, que desde 2018 deja fuera a Alphabet y Meta (comunicaciones) y nunca incluyó a Amazon ni a Tesla (consumo). El Nasdaq 100 incluye a todas y es el índice con el que opera el mercado. Correlación de retornos mensuales entre ambos: 0,97. El S&P 500 tecnología queda como comprobación de robustez (sección 6).
- **Real:** producción industrial, nóminas, desempleo, IPC.

**Pandemia.** Marzo-agosto de 2020 se tratan con una variable ficticia por mes (Lenza y Primiceri 2022). Sin esto, los saltos de empleo de 2020 dominan el modelo: un alza de la Fed aparecía bajando el desempleo 70 pb en 3 meses.

**Choque de la Fed: qué instrumento.** Se compararon tres versiones de la sorpresa de futuros de fed funds (`irf_politica_instrumentos.csv`, `politica_instrumentos.png`):

| Instrumento | F | Lectura |
|---|---|---|
| **Bauer-Swanson (principal):** sorpresa limpia de noticias previas a la reunión (nóminas, empleo, S&P 500, pendiente, materias primas) | 24,9 | Efecto financiero claro; efecto real chico |
| Sorpresa total, sin limpiar | 42,0 | Parecido, con más "efecto información" (acciones y empleo suben tras un alza) |
| Solo días en que acciones y sorpresa se movieron en sentido opuesto (Jarociński-Karadi simplificado) | 15,8 | Efecto real fuerte, pero tecnología −14% al impacto: con ventana diaria selecciona días de caídas bursátiles por cualquier motivo. Solo como cota superior |

**Choque de estrés tecnológico.** Restricciones de signo al impacto (Uhlig 2005; Rubio-Ramírez, Waggoner y Zha 2010):
- Tecnología cae, spread HY sube, la EFFR no sube y la actividad no mejora en el mes.
- Es ortogonal al choque de la Fed.
- De las 500 rotaciones admisibles se usa la que más explica las acciones tecnológicas en el mes.
- 1 desviación estándar equivale a: Nasdaq 100 −4,3%, spread HY +30 pb, oro +0,4%.

## 2. Transmisión de una sorpresa de +25 pb (`irf_politica_*.png`)

**Bloque financiero (reacciona en el mes):**
- **Curva:** 2Y +8 pb al impacto y +13 pb a los 6-12 meses. El 10Y **baja** 11-14 pb los primeros 3 meses porque cae la prima por plazo (−16 a −20 pb). La curva se aplana, como en `var-tasas-fed`.
- **Tecnología (Nasdaq 100):** −2,5% al impacto; se recupera en 3-4 meses.
- **Crédito:** spread HY +30 pb al impacto, se cierra en 3-4 meses.
- **Oro:** −1,6% al impacto (banda de 90%: −2,3% a −1,0%); se recupera en unos 6 meses y a los 12 el efecto no es significativo.
- **Dólar:** casi sin efecto al impacto; luego −0,6%, no significativo.

**Bloque real (débil y con rezago):**
- **IPC:** −0,2 a −0,3% durante el primer año; es la respuesta real más clara.
- **Producción industrial:** −0,1 a −0,15% en los primeros 6 meses, en el borde de la significancia.
- **Empleo y desempleo:** sin efecto distinguible de cero con el instrumento principal.
- **Cota superior** (instrumento de acciones opuestas): producción −1%, desempleo +27 pb, nóminas −0,5%.

**Lectura.** La transmisión de la Fed a los mercados es rápida y medible. A la economía real llega débil, lenta e incierta en esta muestra. Es coherente con la literatura posterior a 1990 (Ramey 2016).

## 3. Escenarios: "la Fed sube 50 pb hasta enero" (`escenarios_condicionales.png`)

**Actualización del 30-11-2026: trayectoria de mercado con futuros FF1-FF12.** La versión anterior usaba FF1-FF6 y suponía la trayectoria plana desde abril de 2027. El outlook 2027 de RBC (30-nov) señalaba que el mercado descuenta unas tres alzas; con FF7-FF12 se confirma.

**Lo que descuenta el mercado al 30-11-2026:** EFFR 3,88%; 4,07% en diciembre, 4,32% en febrero, 4,49% en abril y **4,66% desde julio de 2027** (+78 pb, unas tres alzas).

**Escenarios, como desvío de la EFFR frente a esa trayectoria a 12 meses:**
1. **Fed +50 pb a enero, luego pausa** (escenario base de RBC): **−28 pb**, una sorpresa hacia tasas más bajas. A 12 meses: 2Y −12 pb, oro +0,8%.
2. **Fed en pausa:** −78 pb. 2Y −21 pb a 6 meses y −40 pb a 12; oro +2,0% a 12 meses; IPC +0,5%.
3. **Fed +100 pb a enero, luego pausa:** solo +22 pb, porque el mercado ya espera 4,66%. 2Y +15 pb a 6 meses.
4. **Fed +50 pb + corrección del Nasdaq de −15% en enero:** spread HY hasta +195 pb; 2Y −36 pb y 10Y −34 pb; a 12 meses producción −1,5%, nóminas −0,8%, desempleo +62 pb, IPC −0,5%, oro +2,7% (+5,5% a 24).
5. **Nuevo — Fed +100 pb + corrección tecnológica ("1999-2000", riesgo central de RBC):** spread HY hasta +233 pb; 10Y hasta −56 pb; el 2Y casi no cambia (la Fed dura y la búsqueda de refugio se compensan); desempleo +61 pb, IPC −0,8%, oro +1,6% a 12 meses.

**Supuesto clave.** En los escenarios 4 y 5 la Fed no reacciona a la corrección durante 12 meses. RBC respalda en parte este supuesto: espera que la Fed resista recortar mientras la inflación siga alta.

## 4. Traducción a reservas (script 03, `portafolios_escenarios.png`)

Retorno a 12 meses, en pb, como desvío frente al escenario de mercado. 1 pb = 10.000 USD por cada 100 millones.

| Escenario | Letras 1M | 3M | 6M | 1 año | 2 años | Oro |
|---|---|---|---|---|---|---|
| Fed +50 a enero, pausa (base RBC) | −11 | −9 | −6 | +2 | +20 | +79 |
| Fed en pausa | −48 | −42 | −29 | −1 | +57 | +196 |
| Fed +100 a enero, pausa | +26 | +24 | +18 | +5 | −17 | −39 |
| Fed +50 + corrección tecnológica | −11 | −9 | −4 | +9 | +35 | +274 |
| Fed +100 + corrección tecnológica (1999-2000) | +26 | +24 | +19 | +12 | −2 | +157 |
| +50 pb que nadie esperaba | +40 | +35 | +25 | +3 | −37 | −115 |

**Lectura para la gestión:**
- **El mercado ya descuenta más alzas de las que probablemente hará la Fed.** Con dos alzas y pausa, las letras cortas rinden algo menos de lo que sugiere la curva, y ganan el tramo de 2 años y el oro.
- **Para que ganen las letras cortas hace falta una Fed más dura que el mercado** (más de tres alzas).
- **En el escenario "1999-2000" ganan a la vez las letras cortas y el oro;** el 2 años queda neutro.
- **El plazo de 1 año es casi neutro en todos los escenarios** (−1 a +12 pb).
- **El oro a 12 meses es poco preciso** (ver sección 6): la dirección es firme, el tamaño no.

**Limitaciones:** rendimientos de 3M a 1 año por hipótesis de expectativas; modelo lineal; respuestas reales con bandas amplias; trayectoria de mercado plana después de octubre de 2027.

## 5. ¿Pega más una alza cuando los mercados ya están tensos? (script 04)

**Enfoque.** Proyecciones locales con dependencia del estado (Ramey y Zubairy 2018; Tenreyro y Thwaites 2016):
- **Choque:** la serie del choque de política del VAR (sección 1), el mismo en ambos estados: sube la EFFR 25 pb al impacto en promedio.
- **Estado:** se mide el mes anterior al choque.
- **Muestra:** 1994-2026, sin las ventanas que tocan la pandemia.

**Por qué no la versión con instrumento por estado.** Se probó y se descartó: al partir la muestra, la sorpresa de la Fed pierde fuerza como instrumento (F = 1,2 en los meses de tecnología firme).

Dos definiciones de estado tenso:
- **Condiciones financieras:** índice de Bloomberg menor que 0, es decir, más restrictivas que lo normal (159 meses de 393).
- **Tecnología débil:** el Nasdaq 100 cayó en los 6 meses previos (89 meses de 387).

**Resultado: no hay evidencia de que la alza golpee más a la economía real en mercados tensos.** Si algo, es al revés: en estado tenso el empleo y la producción salen mejor después del choque. Es coherente con el "efecto información": cuando la Fed sube en plena tensión, el mercado lo lee como confianza en la economía. Lo que sí cambia es **cómo** se transmite (`lp_estado_*.png`, `lp_estado_resumen.csv`):

| +25 pb de la Fed | Mercados tensos | Mercados normales | p de la diferencia |
|---|---|---|---|
| 2Y al impacto | +2 pb | +16 pb | 0,04 |
| 10Y al impacto | −19 pb | +1 pb | 0,005 |
| EFFR a los 6 meses | +22 pb | +36 pb | 0,23 |
| Spread HY al impacto | +35 pb | +24 pb | 0,50 |
| Tecnología a 12 meses | +15% | −1% | 0,04 |
| IPC a 6 meses | −0,17% | −0,46% | 0,23 |

**Mercados tensos:**
- La alza casi no mueve el 2Y, porque el mercado anticipa que la Fed no la sostendrá; de hecho, la EFFR se mantiene menos.
- El 10Y cae por búsqueda de refugio y caída de la prima por plazo.
- La curva se aplana desde el tramo largo y el spread sube algo más al inicio.

**Mercados normales:**
- Es el canal "de libro": sube el 2Y, la Fed sostiene el alza y la inflación cae más (−0,3% a −0,5% durante 6 a 24 meses).
- Con tecnología firme, el IPC cae 0,35-0,55%; con tecnología débil la Fed retrocede (la EFFR a los 6 meses sube 9 pb, frente a 44 pb; p = 0,03) y la inflación casi no cae.

**Dónde estamos hoy:** en estado **normal** en ambas medidas. El índice de condiciones financieras está en +1,0 en octubre, holgado, y el Nasdaq 100 subió 14% en 6 meses. Si la Fed sorprende con alzas ahora, lo esperable es el canal de libro:
- se mueve el tramo de 2 años;
- la inflación cae;
- las acciones tecnológicas sufren poco y sin rebote.

Para reservas, el riesgo de duración está en el tramo de 1 a 2 años, no en el largo.

**Cautelas:**
- Varias diferencias no son significativas, y las bandas a 24 meses son amplias.
- El estado tenso concentra episodios de recuperación (2002-03, 2009-10), lo que puede inflar la respuesta real posterior.

## 6. Robustez: Nasdaq 100 frente a S&P 500 tecnología

Se repitieron los scripts 02 y 04 con el S&P 500 tecnología (`TEC=sp500_tec`; tablas con sufijo `_sp500_tec`). Las conclusiones no cambian:

| Resultado | Nasdaq 100 (principal) | S&P 500 tecnología |
|---|---|---|
| Tecnología al impacto de +25 pb | −2,5% | −3,3% |
| 2Y a 12 meses | +14 pb | +12 pb |
| 10Y al impacto | −11 pb | −11 pb |
| Oro al impacto | −1,6% | −1,6% |
| Spread HY al impacto | +30 pb | +30 pb |
| IPC a 6 meses | −0,16% | −0,17% |
| Choque tecnológico de 1 d.e. | −4,3% | −4,4% |
| Estado tenso: 2Y / 10Y al impacto | +2 / −19 pb | +2 / −19 pb |

**Lo único que se mueve es el oro a 12 meses en los escenarios.** Con Fed en pausa pasa de +0,8% a +1,3%, y con Fed +100 pb, de −0,6% a −1,0%. Son cifras imprecisas: la respuesta del oro a 12 meses no es significativa con ninguno de los dos índices. La lectura cualitativa se mantiene, pero no conviene presentar el oro a 12 meses como una cifra exacta.

## Pendiente

- Con el trader: pesos y duración de PL, PL2 y ORO, para pasar de estrategias genéricas a los portafolios reales (en el repositorio privado).
