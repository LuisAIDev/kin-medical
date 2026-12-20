# 07 — Métricas de éxito del piloto

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Uso:** marco de medición para el piloto de 6 meses. Las metas son **hipótesis** que deben validarse contra una línea base; no son compromisos de resultado.
> **Documentos relacionados:** [`06-aplicacion-digital-square.md`](06-aplicacion-digital-square.md), [`08-cronograma-6-meses.md`](08-cronograma-6-meses.md), `kin-docs/BRIEF_PILOTO.md`.

---

## 1. Principios de medición

1. **Medir lo que importa al paciente y al médico**, no solo lo que es fácil de instrumentar.
2. **Separar acceso, calidad, seguridad y sostenibilidad.** Un aumento de consultas no es éxito si empeora la seguridad clínica.
3. **Declarar la línea base.** Sin baseline, no hay forma de atribuir cambios.
4. **Anonimizar y minimizar.** Las métricas del piloto no deben contener identificadores personales.
5. **Medir también lo negativo.** Eventos adversos, subtriaje, abandono y quejas son parte del éxito.
6. **No confundir correlación con causalidad.** El piloto es de viabilidad; un estudio comparativo requiere otro diseño.

---

## 2. Marco de indicadores

### 2.1 Acceso y cobertura

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| A1 | Pacientes atendidos | Pacientes únicos con ≥ 1 encuentro en el período | KIN (HCE) | 40–60 en 6 meses | Mensual | IPS + KIN |
| A2 | Municipios cubiertos | Municipios con ≥ 1 encuentro | Registro del piloto | 2 | Mensual | IPS |
| A3 | Pacientes con ≥ 1 triaje | Pacientes con triaje / pacientes activos | `GET /admin/health/pilot/metrics` (`patientsWithTriage`) | ≥ 90% | Semanal | KIN |
| A4 | Tasa de finalización de triaje | Triajes completados / triajes iniciados | `GET /admin/health/pilot/metrics` | ≥ 80% | Semanal | KIN |
| A5 | Cobertura rural | Pacientes rurales / pacientes totales | Registro de la IPS | ≥ 50% | Mensual | IPS |
| A6 | Tiempo de viaje evitado | Suma de horas de viaje evitadas por teleconsulta | Registro manual | Reportar | Mensual | IPS |
| A7 | Lista de espera | Pacientes en espera de especialista al cierre | Registro de la IPS | Reducción ≥ 20% | Mensual | IPS |

> **Nota:** A6 no está instrumentado automáticamente. Requiere un registro manual por consulta (origen, tiempo de viaje estimado, si se evitó el traslado).

### 2.2 Calidad clínica y seguridad

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| C1 | Concordancia de triaje | Kappa entre categoría de urgencia de KIN y clasificación del médico | Estudio de validación | ≥ 0,60 (sustancial) | Trimestral | Universidad |
| C2 | Subtriaje | Casos clasificados como menos urgentes por KIN que por el médico / total | Estudio de validación | ≤ 10% | Trimestral | Universidad |
| C3 | Sobretriaje | Casos clasificados como más urgentes por KIN que por el médico / total | Estudio de validación | ≤ 20% | Trimestral | Universidad |
| C4 | Eventos adversos | Eventos adversos relacionados con el uso de KIN | Registro de seguridad | 0 graves | Continuo | IPS + KIN |
| C5 | Tiempo de respuesta médica | Mediana de minutos hasta primera respuesta | `avgPhysicianResponseMinutes` | < 4 horas | Semanal | KIN |
| C6 | Triajes de alta urgencia revisados | Triajes `ALTA` con acknowledge / total `ALTA` | Alertas de KIN | 100% | Semanal | IPS |
| C7 | Completitud de la historia | Encuentros con campos obligatorios completos / total | KIN (HCE) | ≥ 90% | Mensual | KIN |
| C8 | Diagnóstico CIE-10 registrado | Encuentros con CIE-10 / total | KIN (HCE) | ≥ 85% | Mensual | IPS |

> **Nota:** C1–C3 requieren un estudio de validación con revisión ciega y comité de ética. No se pueden calcular solo con los datos operativos.

### 2.3 Telemedicina y operación

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| T1 | Citas agendadas | Citas creadas en el período | Módulo de telemedicina | Reportar | Semanal | KIN |
| T2 | Citas realizadas | Citas completadas / agendadas | Módulo de telemedicina | ≥ 80% | Semanal | IPS |
| T3 | Tiempo de teleconsulta | Duración media de la videollamada (min) | Registro manual / Jitsi | Reportar | Mensual | IPS |
| T4 | Tiempo hasta la cita | Días entre solicitud y cita | Módulo de telemedicina | ≤ 5 días | Semanal | IPS |
| T5 | Mensajes paciente-médico | Mensajes enviados / conversaciones activas | Módulo de telemedicina | Reportar | Mensual | KIN |
| T6 | No-show | Citas no asistidas / agendadas | Módulo de telemedicina | ≤ 20% | Mensual | IPS |
| T7 | Disponibilidad del sistema | Minutos operativos / minutos del período | Monitoreo | ≥ 99% | Mensual | KIN |
| T8 | Latencia de la API | P95 de latencia (ms) | Monitoreo | < 500 ms | Semanal | KIN |

> **Nota:** T3 no está instrumentado automáticamente. Jitsi genera una sala, pero KIN no registra la duración de la llamada. Se requiere un registro manual o integrar métricas de Jitsi.

### 2.4 Traslados y uso de servicios

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| R1 | Remisiones realizadas | Remisiones a la capital / total de encuentros | Registro de la IPS | Reportar | Mensual | IPS |
| R2 | Traslados evitables | Remisiones evaluadas como evitables / remisiones totales | Registro manual + revisión clínica | Reducción 20–30% | Mensual | IPS + universidad |
| R3 | Traslados evitados | Número de traslados que no se realizaron por teleconsulta | Registro manual | Reportar | Mensual | IPS |
| R4 | Reingresos | Pacientes que reingresan en 30 días / atendidos | Registro de la IPS | ≤ 10% | Mensual | IPS |
| R5 | Uso de urgencias | Consultas de urgencias / total | Registro de la IPS | Reportar | Mensual | IPS |

> **Nota:** R2–R3 requieren una definición clínica explícita de “evitable” y revisión por pares. No se deben reportar como ahorro sin esa validación.

### 2.5 Satisfacción y experiencia

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| S1 | Satisfacción de médicos | Promedio Likert 1–5 | Encuesta del piloto | ≥ 4/5 | Mensual | Universidad |
| S2 | Satisfacción de pacientes | Promedio Likert 1–5 | Encuesta del piloto | ≥ 4/5 | Mensual | Universidad |
| S3 | Recomendación (NPS) | % promotores − % detractores | Encuesta del piloto | ≥ 30 | Trimestral | Universidad |
| S4 | Utilidad percibida del triaje | % médicos que lo consideran útil | Encuesta | ≥ 80% | Trimestral | Universidad |
| S5 | Facilidad de uso | Puntaje SUS | Encuesta | ≥ 70 | Trimestral | Universidad |
| S6 | Quejas y reclamos | Número y tema | Registro de la IPS | Reportar | Mensual | IPS |

> **Nota:** no existe un instrumento validado en el repositorio. Se debe construir y pilotear una encuesta; el `NEXT_PUBLIC_FEEDBACK_URL` del piloto técnico es un punto de partida (`kin-docs/BRIEF_PILOTO.md`).

### 2.6 Interoperabilidad y datos

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| I1 | Bundles FHIR válidos | Bundles válidos / generados | `interop_submissions` + validación | ≥ 95% | Semanal | KIN |
| I2 | RDA aceptados | `ACCEPTED` / enviados | `interop_submissions` | ≥ 90% | Semanal | KIN |
| I3 | Completitud RDA | Campos obligatorios completos / total | Validación RDA | ≥ 90% | Mensual | KIN |
| I4 | Reporte DHIS2 | Indicadores enviados / esperados | Conector DHIS2 | ≥ 95% | Mensual | HISP + KIN |
| I5 | Oportunidad DHIS2 | Días entre cierre de período y carga | Conector DHIS2 | ≤ 3 días | Mensual | HISP + KIN |
| I6 | Intercambio OpenMRS | Recursos FHIR intercambiados / esperados | Conector OpenMRS | ≥ 95% | Mensual | OpenMRS + KIN |
| I7 | Duplicados de paciente | Pacientes duplicados / total | OpenMRS/KIN | ≤ 2% | Mensual | IPS |

> **Nota:** I4–I7 dependen de que los conectores se desarrollen en el piloto. Si no se desarrollan, se reportan como “no aplica” y se explica.

### 2.7 Sostenibilidad y costos

| # | Indicador | Definición / fórmula | Fuente | Meta | Frecuencia | Responsable |
|---|-----------|----------------------|--------|------|------------|-------------|
| F1 | Costo por paciente | Costo total del piloto / pacientes atendidos | Contabilidad del piloto | Reportar | Trimestral | KIN + IPS |
| F2 | Costo por traslado evitado | Costo total / traslados evitados | Contabilidad + registro | Reportar | Trimestral | KIN + IPS |
| F3 | Tiempo de personal ahorrado | Horas de digitación evitadas | Registro manual | Reportar | Mensual | IPS |
| F4 | Intención de continuidad | % de actores que planean continuar | Encuesta | ≥ 70% | Final | Universidad |
| F5 | Modelo de financiamiento | Fuentes identificadas para el año 2 | Plan de sostenibilidad | 1 modelo definido | Final | KIN + IPS |

---

## 3. Línea base

Antes de instalar KIN, la IPS debe registrar:

| Dato | Cómo obtenerlo |
|------|----------------|
| Volumen mensual de consultas | Registro de la IPS (últimos 6 meses) |
| Remisiones mensuales | Registro de la IPS |
| Tiempo promedio de remisión | Registro de la IPS |
| Población rural atendida | Registro de la IPS |
| Uso de DHIS2/OpenMRS | Entrevista TI |
| Tiempo de digitación | Entrevista + observación |
| Satisfacción actual | Encuesta breve (si existe) |
| Conectividad | Prueba de velocidad |
| Incidentes de seguridad | Registro de la IPS |

**Sin línea base no se puede afirmar mejora.** Si la IPS no tiene datos, el piloto debe declararlo y usar métodos cualitativos.

---

## 4. Recolección y gobernanza de datos

### 4.1 Fuentes

- **Automáticas:** endpoints de KIN, base de datos `interop_submissions`, logs de monitoreo.
- **Semi-automáticas:** módulo de telemedicina, HCE.
- **Manuales:** registro de traslados, tiempo de viaje, duración de videollamada, satisfacción.

### 4.2 Frecuencia

- **Semanal:** métricas operativas y de seguridad.
- **Mensual:** acceso, calidad, traslados, satisfacción.
- **Trimestral:** validación clínica, NPS, SUS, costos.
- **Final:** evaluación de sostenibilidad y resultados.

### 4.3 Privacidad

- Métricas agregadas y anonimizadas.
- No incluir nombres, documentos, direcciones ni teléfonos.
- Acceso restringido al equipo de evaluación.
- Cumplimiento de la Ley 1581 de 2012 y del acuerdo de tratamiento de datos.
- Publicación de resultados agregados, nunca de datos individuales.

### 4.4 Calidad

- Doble digitación en el 10% de los registros manuales.
- Revisión semanal de valores atípicos.
- Documentar definiciones y cambios de definición.
- Versionar el marco de métricas.

---

## 5. Evaluación

### 5.1 Diseño

- **Pre/post** con línea base.
- **Estudio de concordancia** para triaje (kappa).
- **Entrevistas semiestructuradas** con médicos, enfermería, pacientes y gerencia.
- **Análisis de costos** por paciente y por traslado evitado.

### 5.2 Preguntas de evaluación

1. ¿KIN mejoró el acceso oportuno a triaje y telemedicina?
2. ¿Redujo traslados evitables sin aumentar eventos adversos?
3. ¿Fue usable y aceptable para médicos y pacientes?
4. ¿Produjo datos interoperables de calidad?
5. ¿Fue sostenible económica y operativamente?
6. ¿Qué falló y por qué?

### 5.3 Criterios de éxito del piloto

| Criterio | Umbral |
|----------|--------|
| Pacientes atendidos | ≥ 40 |
| Municipios cubiertos | 2 |
| Tasa de finalización de triaje | ≥ 80% |
| Pacientes con ≥ 1 triaje | ≥ 90% |
| Tiempo de respuesta médica | < 4 horas (mediana) |
| Satisfacción de médicos | ≥ 4/5 |
| Satisfacción de pacientes | ≥ 4/5 |
| Bundles FHIR válidos | ≥ 95% |
| RDA aceptados | ≥ 90% |
| Eventos adversos graves | 0 |
| Incidentes de seguridad críticos | 0 |
| Intención de continuidad | ≥ 70% |

**Criterio de no-go:** si hay eventos adversos graves atribuibles al triaje, subtriaje > 15% o incidentes de seguridad críticos, el piloto se detiene y se revisa antes de continuar.

---

## 6. Limitaciones y sesgos

| Limitación | Impacto | Mitigación |
|------------|---------|------------|
| Muestra pequeña (40–60) | Baja potencia estadística | Reportar intervalos de confianza; no generalizar |
| Sin grupo control | No se puede atribuir causalidad | Usar pre/post y triangulación cualitativa |
| Métricas manuales | Sesgo de registro | Doble digitación y definiciones claras |
| Catálogo clínico no validado externamente | Riesgo de subtriaje/sobretriaje | Estudio de concordancia y revisión clínica |
| Un solo contexto | Baja validez externa | Documentar contexto y condiciones |
| Efecto Hawthorne | Mejora por observación | Entrevistas y medición a lo largo del tiempo |
| Conectividad variable | Datos incompletos | Registro offline y reconciliación |

---

## 7. Reportes

| Reporte | Contenido | Fecha |
|---------|-----------|-------|
| Reporte semanal | Métricas operativas, alertas, incidentes | Cada viernes |
| Reporte mensual | Acceso, calidad, traslados, satisfacción | Fin de mes |
| Reporte trimestral | Validación clínica, NPS, SUS, costos | Mes 3 y 6 |
| Informe final | Resultados, lecciones, recomendaciones, sostenibilidad | Mes 6 |
| Reporte para donantes | Resumen ejecutivo con evidencia | Mes 6 |

---

## 8. Anexo: plantilla de ficha de métrica

```text
Nombre:
Definición:
Fórmula:
Unidad:
Fuente:
Frecuencia:
Responsable:
Meta:
Línea base:
Limitaciones:
```

---

*Marco de métricas en borrador. Las metas deben ajustarse después de la línea base y de la revisión con la IPS y la universidad.*
