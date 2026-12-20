# Paquete documental — Plan piloto de KIN Medical en Colombia

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Responsable:** Luis Orlando Guerra González (KIN Medical)
> **Naturaleza:** documentos de preparación y relacionamiento. **No constituyen acuerdos, compromisos ni propuestas vinculantes.** Ninguna de las organizaciones mencionadas ha firmado todavía un convenio con KIN Medical.

---

## 1. Qué es este paquete

Este paquete reúne los documentos necesarios para preparar un **piloto clínico de 6 meses** de KIN Medical en Colombia, con una IPS de nivel II en un municipio apartado, y para explorar colaboración técnica con organizaciones del ecosistema de salud digital abierta:

- **HISP Colombia / DHIS2**
- **OpenMRS** (con presencia en Colombia vía PECET, Universidad de Antioquia)
- **Open Health Stack Software Foundation (OHS-SF)**, pilar **AI Commons**
- **Digital Public Goods Alliance (DPGA)**
- **Digital Square** (iniciativa liderada por PATH, financiada —entre otros— por USAID y la Fundación Bill y Melinda Gates)

El objetivo es que un funcionario de una IPS, una universidad, una agencia de cooperación o una fundación pueda leer cada documento de forma autocontenida, verificar la evidencia técnica en el repositorio y decidir si desea avanzar a una conversación formal.

---

## 2. Índice del paquete

| # | Archivo | Propósito | Audiencia principal | Estado |
|---|---------|-----------|---------------------|--------|
| 1 | [`01-ips-piloto.md`](01-ips-piloto.md) | Perfil y criterios de selección de la IPS piloto; guion de abordaje | IPS, gerencia clínica, TI | Borrador |
| 2 | [`02-alianza-hisp-dhis2.md`](02-alianza-hisp-dhis2.md) | Propuesta de colaboración con HISP Colombia (DHIS2) e integración vía FHIR | HISP Colombia, IPS, MinSalud | Borrador |
| 3 | [`03-alianza-openmrs.md`](03-alianza-openmrs.md) | Integración con OpenMRS: triaje determinista e interoperabilidad FHIR/RDA | PECET/UdeA, OpenMRS, IPS | Borrador |
| 4 | [`04-carta-intencion-ohs-sf.md`](04-carta-intencion-ohs-sf.md) | Carta de intención para el Implementer Program de OHS-SF | OHS-SF | Borrador |
| 5 | [`05-registro-dpga.md`](05-registro-dpga.md) | Autoevaluación de los 9 indicadores DPG aplicados a KIN Medical | DPGA, donantes, gobiernos | Borrador |
| 6 | [`06-aplicacion-digital-square.md`](06-aplicacion-digital-square.md) | Nota de concepto para Digital Square | Digital Square, PATH, donantes | Borrador |
| 7 | [`07-metricas-piloto.md`](07-metricas-piloto.md) | Marco de métricas de éxito del piloto | IPS, universidad, donantes | Borrador |
| 8 | [`08-cronograma-6-meses.md`](08-cronograma-6-meses.md) | Cronograma detallado, hitos, responsables y entregables | Todos los actores | Borrador |

---

## 3. Resumen del plan de 6 meses

### 3.1 Objetivo general

Validar, en condiciones reales y con supervisión clínica, que KIN Medical puede:

1. Mejorar el acceso oportuno a triaje y telemedicina en una IPS de nivel II de un municipio apartado.
2. Reducir traslados evitables y tiempos de respuesta clínica.
3. Producir información clínica interoperable (FHIR R4 / RDA Colombia) que pueda integrarse con DHIS2 u OpenMRS sin duplicar la historia clínica.
4. Demostrar un modelo de despliegue **on-premise**, con datos bajo control de la IPS y licencia **AGPL-3.0**.

### 3.2 Alcance operativo propuesto

| Dimensión | Meta propuesta | Nota |
|-----------|----------------|------|
| IPS | 1 IPS de nivel II | Sede principal + punto satélite en municipio apartado |
| Municipios | 2 | Sede principal y punto satélite |
| Médicos | 2–3 | Médicos generales con supervisión de especialista |
| Pacientes | 40–60 | Adultos y población general, con consentimiento informado |
| Duración | 6 meses | Incluye preparación, operación y evaluación |
| Modalidad | On-premise en la IPS | Docker + Caddy TLS; ver [`README_ON_PREMISE.md`](../../README_ON_PREMISE.md) |
| Interoperabilidad | FHIR R4 / RDA | Perfil RDA Colombia y Bundle FHIR del módulo `kin.interop` |

> El piloto técnico inicial descrito en `kin-docs/BRIEF_PILOTO.md` (10–20 pacientes, 2–3 médicos, 4 semanas) se usa como **piloto de usabilidad**. El piloto Colombia de 6 meses es la siguiente etapa: más pacientes, más municipios y evaluación de impacto.

### 3.3 Fases

| Fase | Meses | Foco | Puerta de decisión |
|------|-------|------|--------------------|
| Fase 0 — Preparación | Mes 1 | Gobernanza, acuerdos, ética, línea base, infraestructura | ¿IPS y comité de ética aprueban? |
| Fase 1 — Despliegue y entrenamiento | Mes 2 | Instalación on-premise, capacitación, integración inicial | ¿Sistema estable y equipo entrenado? |
| Fase 2 — Operación temprana | Mes 3 | Primeros pacientes, monitoreo semanal, ajustes | ¿Métricas mínimas y seguridad clínica? |
| Fase 3 — Operación extendida | Mes 4–5 | Segundo municipio, integración DHIS2/OpenMRS, validación clínica | ¿Resultados intermedios positivos? |
| Fase 4 — Evaluación y sostenibilidad | Mes 6 | Evaluación final, diseminación, solicitudes DPGA/Digital Square | ¿Continuidad y escalamiento? |

---

## 4. Organizaciones aliadas y estado real de la relación

| Organización | Qué aporta | Estado de la relación | Evidencia / contacto público |
|--------------|------------|-----------------------|------------------------------|
| **HISP Colombia** | Implementación y configuración de DHIS2; conocimiento del sector salud colombiano; clientes como OPS, Gobernación del Cauca, NRC y MSF | **Sin acuerdo.** Contacto inicial pendiente | [hispcolombia.org](https://hispcolombia.org/); contacto público en la red HISP: `mgarcia@hispcolombia.org` |
| **OpenMRS / PECET (UdeA)** | OpenMRS es usado por PECET (Universidad de Antioquia) para investigación clínica y enfermedades tropicales (NTD Health, referencia OpenMRS 2.3) | **Sin acuerdo.** Contacto académico pendiente | PECET: [pecet-colombia.org](https://pecet-colombia.org/); artículo NTD Health (SciELO Colombia, 2022) |
| **OHS-SF** | Fundación alojada en Linux Foundation; pilares FHIR Foundations, OHS Player y AI Commons (co-desarrollado con OMS) | **Sin acuerdo.** Carta de intención en preparación | [ohs.foundation](https://ohs.foundation/); `membership@ohs.foundation` |
| **DPGA** | Estándar de 9 indicadores y registro de bienes públicos digitales | **Sin registro.** Autoevaluación en preparación | [digitalpublicgoods.net/standard](https://digitalpublicgoods.net/standard) |
| **Digital Square** | Iniciativa de PATH para bienes globales de salud digital; OAP y financiamiento | **Sin aplicación.** Nota de concepto en preparación | [digitalsquare.org](https://digitalsquare.org/); `digitalsquare@path.org` |

> **Regla de honestidad:** este paquete no afirma que exista una alianza, un memorando de entendimiento ni financiamiento aprobado. Cada documento describe una **propuesta** y un **estado de relación**.

---

## 5. Evidencia técnica real del repositorio

KIN Medical es un repositorio real, con historial de commits y una suite de pruebas verificable. La evidencia principal es:

| Afirmación | Evidencia en el repositorio |
|------------|-----------------------------|
| Licencia AGPL-3.0 (con opción comercial) | `LICENSE`, `LICENSE-AGPL`, `README-LICENSING.md`, `COMMERCIAL-LICENSE.md` |
| Principio "Java decide. El LLM únicamente comunica." | `README.md` (líneas 25–31); `kin-docs/ADR-028_TRIAGE_MODULE.md`; `kin-docs/ADR-029_DIFFERENTIAL_MODULE.md` |
| Triaje determinista con catálogo clínico | `kin-docs/ADR-028_TRIAGE_MODULE.md`; migraciones `V21`, `V22`, `V26`; `kin-backend/src/test/java/com/kinplatform/kin/health/triage/engine/TriageEngineTest.java` |
| Diagnóstico diferencial determinista | `kin-docs/ADR-029_DIFFERENTIAL_MODULE.md`; migración `V23` |
| Telemedicina (mensajería cifrada, citas y Jitsi Meet) | `kin-docs/ADR-032_TELEMEDICINE.md`; `kin-backend/.../telemedicine/api/TelemedicineController.java` (video-room Jitsi, líneas 149–192); migración `V27` |
| FHIR R4 / RDA Colombia | `README.md` (líneas 49–52); `kin-backend/.../interop/application/RdaBundleBuilder.java`; mappers `PatientFhirMapper`, `EncounterFhirMapper`, `ObservationFhirMapper`; `V87__create_interop_submissions.sql` |
| Cliente IHCE con OAuth2/Entra ID | `kin-backend/.../interop/adapter/transport/EntraIdTokenProvider.java`; `IhceHttpClient.java` |
| Suite de pruebas | 555 archivos de test backend y 232 archivos de test frontend; última corrida completa registrada: **4.369 tests** en el commit `33e9717` ("BUILD SUCCESS 100% (4369 tests)") |
| 91 migraciones Flyway | `kin-backend/src/main/resources/db/migration/` (V1–V91) |
| Despliegue on-premise | `README_ON_PREMISE.md`; `docker-compose.onpremise.yml`; `.env.onprem.example` |
| Endurecimiento de seguridad | `kin-docs/SECURITY_HARDENING_CHECKLIST.md`; `kin-docs/PRODUCTION_READINESS_CHECKLIST.md`; tests `OnPremiseSecurityValidatorTest`, `RateLimitingFilterTest`, `SecurityConfigCorsTest` |
| Piloto técnico y KPIs | `kin-docs/BRIEF_PILOTO.md`; endpoints `POST /admin/health/pilot/setup` y `GET /admin/health/pilot/metrics` |

---

## 6. Brechas que este paquete declara explícitamente

KIN Medical **no está listo para producción a gran escala**. Las brechas relevantes para el piloto son:

| Brecha | Estado real | Impacto en el piloto | Mitigación propuesta |
|--------|-------------|----------------------|----------------------|
| **SSO institucional** | No implementado para usuarios finales. Solo existe OAuth2 *client credentials* saliente para el IHCE (`EntraIdTokenProvider`) | La IPS usará login local con JWT; no hay integración con Active Directory/Entra ID | Mantener login local en el piloto; documentar SSO como fase 2 |
| **Multi-tenant completo** | Parcial: existe `TenantContext` y aislamiento por organización en módulos institucionales, pero el multi-tenant B2B está listado como pendiente en `docs/CIERRE_SESION_2026-09-12.md` (línea 112) | Un piloto con una IPS no requiere multi-tenant; escalar a varias IPS sí | Diseñar aislamiento por organización antes de escalar |
| **Validación clínica formal** | Proceso documentado en `kin-docs/GUIA_VALIDACION_CLINICA.md`; el catálogo usa estados `PENDING`/`REVIEWED`/`APPROVED`/`REJECTED`, pero no hay estudio clínico externo publicado | El piloto debe incluir revisión clínica y comité de ética | Protocolo de validación con universidad y supervisión médica |
| **Conectores DHIS2/OpenMRS** | No existen en el repositorio. La interoperabilidad es FHIR/RDA genérica | La integración con DHIS2/OpenMRS requiere trabajo de adaptación | Desarrollo conjunto con HISP/OpenMRS durante el piloto |
| **Endurecimiento de producción** | Checklist con ítems pendientes: TLS/volumen cifrado, backups probados, SLO/SLA, HttpOnly completo | El piloto on-premise debe cerrar estos ítems antes de datos reales | Plan de endurecimiento en el mes 1–2 |
| **Pruebas de integración HCE** | 13 tests `@Disabled` que requieren Docker/Testcontainers (`kin-docs/TECH_DEBT.md`) | No bloquea el piloto, pero limita la confianza en HCE | Habilitar Docker en CI y ejecutar la suite |
| **Frontend: 9 tests en rojo preexistentes** | Documentado en `kin-docs/TECH_DEBT.md` (TD-FE-TESTS-1) | No bloquea, pero debe triarse | Corrección durante el piloto |

---

## 7. Cómo usar este paquete

1. **Con la IPS:** empezar por [`01-ips-piloto.md`](01-ips-piloto.md) y [`08-cronograma-6-meses.md`](08-cronograma-6-meses.md).
2. **Con HISP Colombia:** enviar [`02-alianza-hisp-dhis2.md`](02-alianza-hisp-dhis2.md) y la [sección 7 — Evidencia técnica en el repositorio](02-alianza-hisp-dhis2.md#7-evidencia-técnica-en-el-repositorio).
3. **Con OpenMRS/PECET:** enviar [`03-alianza-openmrs.md`](03-alianza-openmrs.md) y el protocolo de validación clínica.
4. **Con OHS-SF:** enviar [`04-carta-intencion-ohs-sf.md`](04-carta-intencion-ohs-sf.md).
5. **Con DPGA:** usar [`05-registro-dpga.md`](05-registro-dpga.md) como autoevaluación previa a la nominación.
6. **Con Digital Square:** usar [`06-aplicacion-digital-square.md`](06-aplicacion-digital-square.md) como nota de concepto.
7. **Con la universidad:** usar [`07-metricas-piloto.md`](07-metricas-piloto.md) y [`08-cronograma-6-meses.md`](08-cronograma-6-meses.md) para el protocolo de evaluación.

---

## 8. Próximas 3 acciones (semana 1)

1. **Contactar a HISP Colombia** con [02-alianza-hisp-dhis2.md](02-alianza-hisp-dhis2.md): enviar el correo de la [sección 11 — Borrador de correo](02-alianza-hisp-dhis2.md#11-borrador-de-correo-de-contacto) a `mgarcia@hispcolombia.org` y solicitar una reunión técnica de 60 minutos.
2. **Escribir a PECET/UdeA (o a una universidad aliada)** con [`03-alianza-openmrs.md`](03-alianza-openmrs.md): proponer una reunión académica y un protocolo de validación clínica con comité de ética.
3. **Registrarte en la DPGA** y completar la autoevaluación con [`05-registro-dpga.md`](05-registro-dpga.md): usar la herramienta de elegibilidad ([digitalpublicgoods.net/eligibility](https://digitalpublicgoods.net/eligibility)) y cerrar las brechas 9B/9C antes de nominar.

> Acción adicional recomendada para la semana 2: enviar [`04-carta-intencion-ohs-sf.md`](04-carta-intencion-ohs-sf.md) a `membership@ohs.foundation`.

---

## 9. Contacto

- **Titular y responsable técnico:** Luis Orlando Guerra González
- **Email:** [lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com)
- **GitHub:** [https://github.com/LuisAIDev](https://github.com/LuisAIDev)
- **Repositorio canónico:** [https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical)
- **Sitio:** [https://kin-platform-medical.com](https://kin-platform-medical.com)

---

*KIN Medical es una herramienta de apoyo a la práctica clínica. No sustituye el juicio, diagnóstico ni tratamiento de un profesional de la salud.*
