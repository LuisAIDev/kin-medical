# 03 — Propuesta de integración con OpenMRS

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Naturaleza:** propuesta técnica y académica. **No existe acuerdo firmado con OpenMRS, PECET ni la Universidad de Antioquia.**
> **Contexto:** OpenMRS es un sistema de historia clínica electrónica de código abierto. En Colombia, PECET (Programa de Estudio y Control de Enfermedades Tropicales, Universidad de Antioquia) ha usado OpenMRS para investigación clínica y enfermedades tropicales (proyecto NTD Health, referencia OpenMRS 2.3).

---

## 1. Resumen ejecutivo

KIN Medical propone integrarse con **instalaciones existentes de OpenMRS** en Colombia como **módulo de triaje determinista y capa de interoperabilidad FHIR/RDA**, sin reemplazar OpenMRS.

La propuesta tiene dos componentes:

1. **Triaje determinista:** KIN aporta un motor de triaje y diagnóstico diferencial que se ejecuta en Java, con catálogo clínico validable y resultados explicables. OpenMRS sigue siendo el sistema de historia clínica.
2. **Interoperabilidad FHIR/RDA:** KIN mapea `Patient`, `Encounter` y `Observation` a HL7 FHIR R4 y construye el Bundle RDA Colombia. OpenMRS puede exponer y consumir FHIR R4 a través de su módulo FHIR2 (R4), lo que permite intercambio bidireccional.

La integración se plantea en modo **side-by-side** (recomendado para el piloto): ambos sistemas coexisten, OpenMRS es la fuente de verdad clínica y KIN aporta triaje, telemedicina y generación RDA.

---

## 2. Contexto: OpenMRS en Colombia

### 2.1 Qué es OpenMRS

OpenMRS es una plataforma de historia clínica electrónica de código abierto, con una comunidad global y módulos extensibles. Su módulo **FHIR2** expone recursos HL7 FHIR R4, lo que facilita la interoperabilidad con otros sistemas.

### 2.2 Presencia en Colombia

- **PECET / Universidad de Antioquia:** usa OpenMRS para gestionar datos de pacientes en estudios clínicos de leishmaniasis cutánea y enfermedades tropicales. El proyecto **NTD Health** adaptó OpenMRS Reference Application 2.3 para dengue, chikungunya, Zika y leishmaniasis (artículo publicado en SciELO Colombia, 2022).
- **Mención en el ecosistema de MinSalud:** el brief de este piloto indica que OpenMRS ha sido mencionado por el Ministerio de Salud en el contexto de interoperabilidad. **Esta referencia debe documentarse con el acto administrativo o documento oficial correspondiente antes de enviar la propuesta.** No se cita aquí un documento específico porque no se ha verificado.

> **Regla de honestidad:** no afirmamos que MinSalud haya adoptado OpenMRS ni que exista un convenio. Solo describimos una presencia académica verificable y una mención pendiente de documentar.

---

## 3. Problema

Una IPS o un grupo de investigación que ya usa OpenMRS enfrenta tres limitaciones para triaje y telemedicina:

1. **Triaje no determinista o inexistente:** el triaje se hace en papel o con criterios informales; no queda estructurado en la historia clínica.
2. **Telemedicina desconectada:** la videollamada y la mensajería no están integradas con el encuentro clínico.
3. **Reporte RDA manual:** la generación del Resumen Digital de Atención (Resolución 1888 de 2025) es manual o no existe.

KIN puede cubrir esas tres brechas sin obligar a migrar la historia clínica.

---

## 4. Solución propuesta

### 4.1 Arquitectura side-by-side

```text
┌─────────────────────────────────────────────────────────────┐
│                         IPS / PECET                          │
│                                                             │
│  ┌──────────────┐        FHIR R4        ┌────────────────┐  │
│  │   OpenMRS    │◄─────────────────────►│  KIN Medical   │  │
│  │  (FHIR2 R4)  │   Patient/Encounter/  │  (on-premise)  │  │
│  │              │   Observation/        │                │  │
│  │  Historia    │   Condition           │  Triaje        │  │
│  │  clínica     │                       │  Telemedicina  │  │
│  │  (fuente de  │                       │  RDA / FHIR    │  │
│  │   verdad)    │                       │                │  │
│  └──────────────┘                       └───────┬────────┘  │
│                                                 │           │
└─────────────────────────────────────────────────┼───────────┘
                                                  │
                                                  ▼
                                         IHCE / RDA Colombia
```

### 4.2 Flujo clínico

1. El paciente llega a la IPS. OpenMRS ya tiene su identidad y su historia.
2. KIN recibe el `Patient` (FHIR) desde OpenMRS o lo crea con un identificador seudonimizado.
3. El paciente completa el triaje en KIN (o el personal de enfermería lo hace).
4. KIN ejecuta el motor determinista y devuelve condiciones candidatas, severidad, urgencia y recomendación.
5. El médico revisa el resultado en KIN o en OpenMRS.
6. KIN crea un `Encounter` y `Observation` (o `Condition`) y los envía a OpenMRS vía FHIR.
7. Al cerrar el encuentro, KIN construye el Bundle RDA y lo envía al IHCE (si la IPS está habilitada).
8. OpenMRS conserva la historia clínica completa; KIN conserva la trazabilidad del triaje y del envío RDA.

### 4.3 Modos de integración

| Modo | Descripción | Complejidad | Recomendación |
|------|-------------|-------------|---------------|
| **Side-by-side (FHIR)** | OpenMRS y KIN coexisten; intercambio FHIR R4 | Media | **Recomendado para el piloto** |
| **Embebido** | KIN se usa como front-end de triaje; OpenMRS como backend | Alta | Fase 2 |
| **Batch** | Exportación periódica de encuentros/triajes | Baja | Solo contingencia |

---

## 5. Mapeo FHIR propuesto

| Dato clínico | Recurso FHIR | Dirección | Notas |
|--------------|--------------|-----------|-------|
| Identidad del paciente | `Patient` | OpenMRS → KIN | Usar identificador nacional o seudónimo; evitar duplicados |
| Encuentro / consulta | `Encounter` | Bidireccional | KIN crea el encuentro de triaje/telemedicina |
| Signos vitales | `Observation` | KIN → OpenMRS | Código LOINC cuando sea posible |
| Resultado de triaje | `Observation` / `Condition` | KIN → OpenMRS | Incluir categoría de urgencia y condición sospechosa |
| Diagnóstico CIE-10 | `Condition` | Bidireccional | CIE-10; validar contra catálogo |
| Orden médica | `ServiceRequest` | KIN → OpenMRS | Pruebas, remisiones |
| Documento RDA | `Bundle` (Composition + recursos) | KIN → IHCE | Perfil RDA Colombia |
| Estado del envío | `interop_submissions` (tabla KIN) | Interno | `ACCEPTED`, `REJECTED`, `FAILED`, `VALIDATION_FAILED` |

> El mapeo debe validarse contra el diccionario de conceptos de OpenMRS (CIEL/SNOMED/CIE-10) de la instalación concreta. No se debe asumir que los conceptos existen.

---

## 6. Evidencia técnica en el repositorio

| Afirmación | Evidencia |
|------------|-----------|
| KIN mapea Patient, Encounter y Observation a FHIR R4 | `kin-backend/src/main/java/com/kinplatform/kin/interop/adapter/mapper/` |
| KIN construye Bundle RDA Colombia | `kin-backend/.../interop/application/RdaBundleBuilder.java` |
| KIN valida y persiste envíos RDA | `kin-backend/.../interop/application/RdaSubmissionService.java`; `V87__create_interop_submissions.sql` |
| KIN tiene cliente IHCE con OAuth2/Entra ID | `kin-backend/.../interop/adapter/transport/EntraIdTokenProvider.java`; `IhceHttpClient.java` |
| KIN usa HAPI FHIR 7.6.1 | `pom.xml` (`hapi-fhir.version` = 7.6.1) |
| KIN tiene pruebas de RDA | `kin-backend/src/test/java/com/kinplatform/kin/interop/application/RdaSubmissionServiceTest.java` |
| KIN tiene triaje determinista | `kin-docs/ADR-028_TRIAGE_MODULE.md`; `TriageEngineTest.java` |
| KIN tiene diagnóstico diferencial determinista | `kin-docs/ADR-029_DIFFERENTIAL_MODULE.md` |
| KIN tiene HCE | `kin-docs/adr/ADR-053_HCE_ARCHITECTURE.md`; `HceSchemaValidationTest.java` |
| KIN tiene suite amplia | 4.369 tests en la última corrida completa registrada (commit `33e9717`) |

---

## 7. Validación clínica con universidad

La integración con OpenMRS es una oportunidad para un **estudio de validación clínica** con una universidad colombiana (PECET/UdeA u otra). Se propone:

### 7.1 Diseño

- **Tipo:** estudio prospectivo, observacional, de viabilidad y concordancia.
- **Población:** pacientes adultos que consultan a la IPS piloto.
- **Intervención:** triaje con KIN + revisión médica ciega.
- **Comparador:** triaje habitual de la IPS (o clasificación de enfermería).
- **Desenlace primario:** concordancia entre la categoría de urgencia de KIN y la clasificación clínica del médico (kappa).
- **Desenlaces secundarios:** tiempo de triaje, completitud, satisfacción, eventos adversos, traslados evitados.

### 7.2 Requisitos éticos

- Aprobación del comité de ética de la universidad y de la IPS.
- Consentimiento informado (ver `kin-docs/MODELO_CONSENTIMIENTO.md`).
- Manejo de datos conforme a la Ley 1581 de 2012.
- Registro de eventos adversos y mecanismo de interrupción del estudio.
- Publicación de resultados, positivos o negativos.

### 7.3 Entregables académicos

- Protocolo de investigación.
- Base de datos anonimizada.
- Informe de resultados.
- Artículo o reporte técnico.
- Recomendaciones para el catálogo clínico.

> **Brecha declarada:** KIN no tiene un estudio clínico publicado. El piloto debe producir la primera evidencia formal. No se debe afirmar eficacia clínica sin ese estudio.

---

## 8. Brechas y límites

| Brecha | Estado real | Acción |
|--------|-------------|--------|
| **No existe conector OpenMRS en el repositorio** | Confirmado: búsqueda de `openmrs` en el repo no arroja implementación | Desarrollar en el piloto |
| **No hay instancia OpenMRS de prueba** | No disponible | Solicitar a PECET/UdeA o montar una instancia local |
| **Mapeo de conceptos** | No existe | Validar CIEL/SNOMED/CIE-10 con la instalación |
| **Matching de pacientes** | No implementado | Definir identificador y reglas de deduplicación |
| **FHIR2 de OpenMRS** | Depende de la versión y módulos | Verificar versión y capacidades R4 |
| **Consentimiento para compartir historia** | Documentado como requisito en `GUIA_VALIDACION_CLINICA.md` | Implementar consentimiento explícito antes de compartir |
| **Validación clínica formal** | No existe | Protocolo con comité de ética |
| **Acuerdo con PECET/UdeA** | No existe | Contacto académico pendiente |

---

## 9. Modelo de colaboración propuesto

### Fase 1 — Descubrimiento (3 semanas)

- Reunión con PECET/UdeA y el equipo de OpenMRS de la IPS.
- Revisión de la versión de OpenMRS, módulos y FHIR2.
- Identificación de conceptos y flujos.
- Definición del alcance del estudio de validación.

### Fase 2 — Conector y protocolo (6–8 semanas)

- Implementación del conector FHIR KIN ↔ OpenMRS.
- Pruebas con datos sintéticos.
- Aprobación del comité de ética.
- Capacitación del personal.

### Fase 3 — Piloto clínico (12–16 semanas)

- Reclutamiento de pacientes.
- Triaje con KIN y revisión médica.
- Monitoreo semanal.
- Registro de eventos adversos.

### Fase 4 — Análisis y publicación (4–6 semanas)

- Análisis de concordancia y métricas.
- Informe y artículo.
- Recomendaciones para OpenMRS y KIN.

---

## 10. Propuesta de valor para OpenMRS/PECET

1. **Caso de uso real** de OpenMRS + FHIR R4 en Colombia.
2. **Triaje determinista** como módulo complementario, sin reemplazar la historia clínica.
3. **Generación RDA** alineada con la Resolución 1888 de 2025.
4. **Evidencia académica** publicable.
5. **Código AGPL-3.0** y componentes reutilizables por la comunidad OpenMRS.

---

## 11. Borrador de correo de contacto

**Asunto:** Propuesta de colaboración académica — OpenMRS + KIN Medical para triaje e interoperabilidad FHIR/RDA

Estimado/a [nombre]:

Mi nombre es Luis Orlando Guerra González, responsable de KIN Medical, una plataforma clínica de código abierto (AGPL-3.0) con triaje determinista, telemedicina e interoperabilidad FHIR R4 / RDA Colombia.

Conocemos el trabajo de PECET con OpenMRS (proyecto NTD Health, Reference Application 2.3) y nos gustaría explorar una colaboración académica para:

1. Integrar KIN Medical con una instalación existente de OpenMRS vía FHIR R4.
2. Validar clínicamente el triaje determinista en un estudio prospectivo.
3. Generar evidencia publicable sobre triaje, telemedicina e interoperabilidad en Colombia.

La propuesta incluye un protocolo de validación con comité de ética, consentimiento informado y publicación de resultados, positivos o negativos.

Adjunto el documento de propuesta. ¿Tendría disponibilidad para una reunión de 45 minutos?

Cordialmente,
Luis Orlando Guerra González
KIN Medical
[lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com)
[https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical)

---

## 12. Anexo: preguntas para la reunión

1. ¿Qué versión de OpenMRS usan y qué módulos tienen activos?
2. ¿El módulo FHIR2 está habilitado y expone R4?
3. ¿Qué diccionario de conceptos usan (CIEL, SNOMED, CIE-10)?
4. ¿Cómo gestionan identidad de pacientes y deduplicación?
5. ¿Qué comité de ética evaluaría el estudio?
6. ¿Qué desenlaces clínicos les interesarían?
7. ¿Qué restricciones de datos aplican a la investigación?

---

*Documento de trabajo. No representa un acuerdo con OpenMRS, PECET ni la Universidad de Antioquia.*
