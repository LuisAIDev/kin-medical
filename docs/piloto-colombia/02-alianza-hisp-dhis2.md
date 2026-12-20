# 02 — Propuesta de colaboración con HISP Colombia (DHIS2)

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Naturaleza:** propuesta de colaboración técnica. **No existe acuerdo firmado, memorando de entendimiento ni compromiso de HISP Colombia.**
> **Organización descrita con información pública** consultada en diciembre de 2026: [hispcolombia.org](https://hispcolombia.org/), [dhis2.org/hisp-contacts](https://dhis2.org/hisp-contacts).

---

## 1. Resumen ejecutivo

KIN Medical propone a **HISP Colombia** una colaboración técnica para que las IPS que reportan a **DHIS2** puedan usar KIN Medical como **módulo complementario de triaje y telemedicina**, sin duplicar la historia clínica y sin reemplazar DHIS2.

La integración se plantea sobre **HL7 FHIR R4**: KIN ya produce recursos `Patient`, `Encounter` y `Observation` y un Bundle RDA Colombia. El trabajo conjunto consistiría en definir el mapeo entre esos recursos y los elementos de datos/indicadores de DHIS2, y en construir un conector mínimo para el piloto.

**KIN no reemplaza DHIS2.** DHIS2 sigue siendo el sistema de información para monitoreo, indicadores y reporte; KIN aporta el dato clínico estructurado en el punto de atención.

---

## 2. Contexto: qué es HISP Colombia

HISP Colombia es el nodo colombiano de la red HISP, coordinada por el HISP Centre de la Universidad de Oslo. Según su sitio público:

- Tiene más de **11 años de experiencia** implementando DHIS2.
- Trabaja con sector público y privado en Colombia y Centroamérica.
- Declara clientes como la **Organización Panamericana de la Salud (OPS)**, la **Gobernación del Cauca**, **Health Communication Capacity Collaborative**, el **Consejo Noruego para Refugiados (NRC)**, **Médicos Sin Fronteras**, la **Gobernación de Honduras**, **Premiere Urgence Internationale** y **Sinergias**.
- Tiene sedes en **Popayán** y **Funza**.
- La red HISP tiene 24 grupos locales (según la estrategia pública HISP 2026–2028); HISP Colombia es el único grupo HISP de la red en América Latina en esa lista.

DHIS2 es un **bien público digital** (DPG) y una plataforma de código abierto para recolección, procesamiento, análisis y diseminación de datos de salud. Según la estrategia pública de HISP 2026–2028, es el sistema nacional de información en más de 75 países y cubre a más de 3.200 millones de personas.

> **Contacto público:** Marko David Garcia — `mgarcia@hispcolombia.org` (según `dhis2.org/hisp-contacts`). Confirmar el contacto antes de enviar cualquier comunicación.

---

## 3. Problema que la colaboración aborda

En una IPS de nivel II que reporta a DHIS2, el flujo típico es:

1. El médico atiende al paciente en papel o en un sistema local.
2. Enfermería o estadística consolidan los datos en una hoja de cálculo.
3. Alguien digita los datos agregados en DHIS2 semanal o mensualmente.
4. El dato clínico individual se pierde o queda incompleto.
5. El triaje y la telemedicina no quedan vinculados a los indicadores de salud pública.

Consecuencias:

- **Doble digitación** y errores de transcripción.
- **Retraso** entre la atención y el reporte.
- **Pérdida de trazabilidad** del triaje y de la telemedicina.
- **Indicadores incompletos** para la secretaría de salud y el Ministerio.

---

## 4. Solución propuesta

### 4.1 Rol de cada sistema

| Sistema | Rol | No hace |
|---------|-----|---------|
| **DHIS2** | Sistema de información para indicadores, agregación, monitoreo y reporte | No gestiona la consulta clínica individual ni la telemedicina |
| **KIN Medical** | Triaje determinista, telemedicina, historia clínica electrónica y generación FHIR/RDA | No reemplaza DHIS2 ni el sistema de información nacional |
| **IPS** | Dueña del dato clínico y de la relación con el paciente | No delega la responsabilidad clínica en KIN |

### 4.2 Flujo de datos propuesto

```text
Paciente
  │
  ▼
KIN Medical (on-premise en la IPS)
  ├── Triaje determinista (Java; sin LLM en la decisión)
  ├── Telemedicina (mensajería + citas + Jitsi)
  ├── HCE (encuentro, diagnósticos, órdenes)
  └── Bundle FHIR R4 / RDA Colombia
          │
          ├──► IHCE (Resolución 1888 de 2025) — ya implementado como cliente
          │
          └──► Conector DHIS2 (a desarrollar en el piloto)
                    │
                    ├── Opción A: Data Value Sets (agregado, sin PII)
                    └── Opción B: FHIR / Tracker (si la instancia lo soporta)
```

### 4.3 Opciones de integración

#### Opción A — Agregado vía Data Value Sets (recomendada para el piloto)

- KIN calcula indicadores agregados por período, municipio y servicio.
- Un job programado envía `dataValueSets` a la API de DHIS2.
- **No se envían identificadores personales.**
- Ventajas: simple, bajo riesgo, compatible con cualquier instancia DHIS2.
- Requiere: mapeo de indicadores, autenticación, manejo de reintentos e idempotencia.

#### Opción B — FHIR / Tracker (estratégica)

- KIN envía recursos FHIR (`Patient`, `Encounter`, `Observation`) a un adaptador FHIR de DHIS2 o a un middleware.
- Permite datos a nivel de paciente en DHIS2 Tracker.
- Requiere: evaluar la versión de DHIS2, el adaptador FHIR disponible y las reglas de privacidad.
- **No se debe asumir que el adaptador FHIR de DHIS2 está disponible o configurado**; debe verificarse con HISP Colombia.

#### Opción C — Exportación CSV/JSON manual (respaldo)

- Para el arranque del piloto, si la API de DHIS2 no está disponible.
- KIN exporta un archivo agregado y la IPS lo carga en DHIS2.
- Sirve como plan de contingencia, no como solución definitiva.

---

## 5. Mapeo inicial propuesto

| Dato clínico en KIN | Recurso FHIR | Posible destino DHIS2 | Observación |
|---------------------|--------------|-----------------------|-------------|
| Paciente (sin PII para agregados) | `Patient` | No aplica en agregado | En Tracker, usar identificador seudonimizado |
| Encuentro / consulta | `Encounter` | Data element de atención | Fecha, servicio, tipo de atención |
| Signos vitales | `Observation` | Data elements de signos vitales | Presión, temperatura, frecuencia |
| Resultado de triaje | `Observation` / `Condition` | Indicador de triaje | Categoría de urgencia, condición sospechada |
| Diagnóstico CIE-10 | `Condition` | Data element de morbilidad | CIE-10 |
| Remisión | `ServiceRequest` / `Encounter` | Indicador de remisión | Traslado evitado / realizado |
| Telemedicina | `Encounter` (virtual) | Indicador de teleconsulta | Duración, especialidad |
| RDA enviado | `Bundle` + `interop_submissions` | Indicador de interoperabilidad | Estado del envío |

> El mapeo definitivo debe construirse con HISP Colombia y la IPS, usando el **diccionario de elementos de datos** de la instancia DHIS2. No se debe inventar un mapeo sin revisar la configuración local.

---

## 6. Modelo de colaboración propuesto

### Fase 1 — Descubrimiento técnico (2–3 semanas)

**HISP Colombia:**
- Compartir la versión de DHIS2, módulos activos y si existe adaptador FHIR.
- Identificar los elementos de datos e indicadores relevantes para la IPS.
- Revisar requisitos de seguridad y autenticación.

**KIN Medical:**
- Documentar el Bundle FHIR/RDA y los mappers existentes.
- Preparar un conjunto de datos sintéticos.
- Proponer el mapeo inicial.

**Entregable:** documento de mapeo y decisión de opción (A/B/C).

### Fase 2 — Conector mínimo (4–6 semanas)

**KIN Medical:**
- Implementar el conector (job programado, autenticación, reintentos, idempotencia).
- Agregar pruebas unitarias y de integración con una instancia DHIS2 de prueba.

**HISP Colombia:**
- Proveer una instancia de prueba o acceso sandbox.
- Validar la carga y la calidad del dato.

**IPS:**
- Validar que los indicadores reportados coinciden con su reporte manual.

**Entregable:** conector funcionando en entorno de prueba y validado por la IPS.

### Fase 3 — Piloto y evaluación (3–4 meses)

- Operación real con datos agregados.
- Monitoreo semanal de completitud y oportunidad.
- Evaluación conjunta de resultados.
- Documento de lecciones aprendidas y recomendaciones.

**Entregable:** informe de piloto y propuesta de escalamiento.

---

## 7. Evidencia técnica en el repositorio

| Afirmación | Evidencia |
|------------|-----------|
| KIN produce FHIR R4 | `kin-backend/src/main/java/com/kinplatform/kin/interop/application/RdaBundleBuilder.java` |
| KIN mapea Patient, Encounter y Observation | `kin-backend/.../interop/adapter/mapper/PatientFhirMapper.java`, `EncounterFhirMapper.java`, `ObservationFhirMapper.java` |
| KIN construye Bundle RDA Colombia | `RdaBundleBuilder.java`; commit `ee447f4` ("implementar perfil RDA Colombia (Composition, Bundle y validaciones CIE-10/CUPS)") |
| KIN persiste envíos y estados | `V87__create_interop_submissions.sql`; estados `ACCEPTED`, `REJECTED`, `FAILED`, `VALIDATION_FAILED`; `numero_vida` |
| KIN tiene cliente IHCE con OAuth2/Entra ID | `kin-backend/.../interop/adapter/transport/EntraIdTokenProvider.java`; `IhceHttpClient.java` |
| KIN usa HAPI FHIR 7.6.1 | `pom.xml` (propiedad `hapi-fhir.version` = 7.6.1) |
| KIN tiene pruebas de interoperabilidad | `kin-backend/src/test/java/com/kinplatform/kin/interop/application/RdaSubmissionServiceTest.java` |
| KIN tiene suite amplia | 4.369 tests en la última corrida completa registrada (commit `33e9717`) |

---

## 8. Brechas y límites

| Brecha | Estado real | Acción |
|--------|-------------|--------|
| **No existe conector DHIS2 en el repositorio** | Confirmado: búsqueda de `dhis2`/`DHIS` en el repo no arroja implementación | Desarrollar en la fase 2 con HISP |
| **No hay instancia DHIS2 de prueba** | No disponible en el repo | Solicitar a HISP Colombia un sandbox |
| **No hay mapeo de elementos de datos** | No existe | Construir con la IPS y HISP |
| **No hay acuerdo con HISP Colombia** | Confirmado | Enviar propuesta y agendar reunión |
| **FHIR en DHIS2 puede requerir adaptador** | Depende de la versión y configuración | Verificar antes de prometer Tracker |
| **Datos personales** | KIN maneja datos sensibles | Para el piloto, priorizar agregados sin PII; si se usa Tracker, firmar acuerdo de tratamiento de datos |
| **Identificadores de paciente** | Puede haber diferencias entre KIN y DHIS2 | Definir seudonimización y reglas de matching |

---

## 9. Propuesta de valor para HISP Colombia

1. **Caso de uso real** de DHIS2 + FHIR en Colombia, alineado con la agenda de interoperabilidad.
2. **Datos clínicos estructurados** que mejoran la calidad de los indicadores de DHIS2.
3. **Un módulo complementario** que no compite con DHIS2 y que puede ofrecerse a otras IPS.
4. **Evidencia de implementación** en un contexto rural, con métricas y lecciones aprendidas.
5. **Código abierto AGPL-3.0**, auditable y adaptable por HISP.

---

## 10. Qué se solicita a HISP Colombia

- Una reunión técnica de 60 minutos.
- Acceso a una instancia DHIS2 de prueba (sandbox) o a documentación de la configuración de la IPS.
- Validación del mapeo de indicadores.
- Retroalimentación sobre la opción A vs. B.
- Disponibilidad para participar en el informe de piloto.

**No se solicita dinero, personal ni compromiso de exclusividad.**

---

## 11. Borrador de correo de contacto

**Asunto:** Propuesta de colaboración técnica — KIN Medical + DHIS2 en una IPS de nivel II (Colombia)

Estimado Marko:

Mi nombre es Luis Orlando Guerra González, responsable de KIN Medical, una plataforma clínica de código abierto (AGPL-3.0) para IPS y profesionales de la salud. Estamos preparando un piloto de 6 meses en una IPS de nivel II en un municipio apartado de Colombia, con triaje determinista, telemedicina e interoperabilidad FHIR R4 / RDA.

Sabemos que HISP Colombia es el nodo colombiano de la red HISP y tiene amplia experiencia implementando DHIS2 en el sector salud. Nos gustaría explorar una colaboración técnica para que KIN Medical funcione como módulo complementario de triaje y telemedicina para IPS que reportan a DHIS2, sin reemplazarlo.

La propuesta concreta es:

1. Revisar el mapeo entre los recursos FHIR que ya produce KIN (`Patient`, `Encounter`, `Observation`) y los elementos de datos de DHIS2.
2. Evaluar una integración por Data Value Sets (agregado, sin datos personales) para el piloto.
3. Construir un conector mínimo y validarlo con una instancia de prueba.

Adjunto el documento de propuesta y el anexo técnico. ¿Tendría disponibilidad para una reunión de 60 minutos en las próximas dos semanas?

Quedo atento.

Cordialmente,
Luis Orlando Guerra González
KIN Medical
[lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com)
[https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical)

---

## 12. Anexo: preguntas para la reunión

1. ¿Qué versión de DHIS2 usa la IPS y qué módulos están activos?
2. ¿La instancia tiene adaptador FHIR o Tracker habilitado?
3. ¿Qué indicadores reporta hoy la IPS y con qué periodicidad?
4. ¿Cómo se digitan hoy los datos (papel, Excel, otro sistema)?
5. ¿Qué restricciones de privacidad aplican al envío de datos agregados?
6. ¿Qué nivel de soporte puede ofrecer HISP Colombia en el piloto?
7. ¿Qué evidencia necesitaría HISP para considerar el conector como reusable?

---

*Documento de trabajo. No representa un acuerdo con HISP Colombia ni con DHIS2.*
