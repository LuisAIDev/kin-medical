# 04 — Carta de intención para el Implementer Program de OHS-SF

> **Estado:** borrador · versión 0.1 · diciembre de 2026
> **Destinatario:** Open Health Stack Software Foundation (OHS-SF), `membership@ohs.foundation`
> **Naturaleza:** carta de intención **no vinculante**. No constituye una solicitud de financiamiento ni un compromiso de membresía. La admisión al Implementer Program está sujeta a la aprobación del Board de OHS-SF.
> **Fuente pública:** [ohs.foundation](https://ohs.foundation/), [ohs.foundation/members](https://ohs.foundation/members), comunicado de Linux Foundation (julio de 2026) y nota de la OMS (julio de 2026).

---

## 1. Datos del solicitante

| Campo | Información |
|-------|-------------|
| Nombre | Luis Orlando Guerra González |
| Proyecto | KIN Medical |
| Rol | Titular y responsable técnico |
| Email | [lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com) |
| GitHub | [https://github.com/LuisAIDev](https://github.com/LuisAIDev) |
| Repositorio | [https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical) |
| Sitio | [https://kin-platform-medical.com](https://kin-platform-medical.com) |
| País | Colombia |
| Licencia | AGPL-3.0 (con opción comercial) |
| Etapa | Proyecto pre-revenue, liderado por su fundador; no es todavía una sociedad con empleados |
| Tamaño | < 10 personas |
| Programa de interés | **Implementer Program** (tier de $0/año para startups pre-revenue con < 10 empleados) |

> **Nota de elegibilidad:** el Implementer Program está descrito públicamente para “commercial, pre-revenue builders with under 10 consolidated employees”, aprobados por el Board. KIN Medical es hoy un proyecto individual pre-revenue; la elegibilidad y la forma jurídica deben confirmarse con OHS-SF antes de cualquier adhesión.

---

## 2. Carta

**A la atención del Governing Board y del equipo de membresía de la Open Health Stack Software Foundation:**

Me dirijo a ustedes para expresar el interés de **KIN Medical** en participar en el **Implementer Program** de la Open Health Stack Software Foundation.

KIN Medical es una plataforma clínica de código abierto (AGPL-3.0) para IPS, clínicas y profesionales de la salud. Su principio rector es:

> **“Java decide. El LLM únicamente comunica.”**

Las reglas clínicas, de permisos, de agenda y de triaje se ejecutan de forma determinista en Java. La inteligencia artificial se usa como capa de comunicación y apoyo documental, nunca para diagnosticar ni decidir tratamientos. Esta arquitectura es deliberadamente conservadora: busca que cada decisión clínica sea auditable, reproducible y verificable.

### 2.1 Por qué OHS-SF

Compartimos la misión de OHS-SF de construir bloques abiertos, basados en estándares, para soluciones de salud digital con IA. Nos interesan especialmente:

1. **FHIR Foundations:** KIN ya usa HL7 FHIR R4 (HAPI FHIR 7.6.1) y produce un Bundle RDA Colombia (Resolución 1888 de 2025).
2. **AI Commons:** creemos que la IA en salud debe ser verificable, model-agnostic y evaluada con evidencia. Nuestro enfoque “Java decide, LLM comunica” es una contribución concreta a esa agenda: separa la decisión clínica determinista de la comunicación generativa.
3. **Implementer Program:** queremos participar en los working groups y aprender de la comunidad, sin barreras financieras.

### 2.2 Qué aporta KIN Medical

- **Un caso de uso real** de triaje determinista y telemedicina en una IPS de nivel II en Colombia.
- **Interoperabilidad FHIR R4 / RDA** con mappers de `Patient`, `Encounter` y `Observation`, y un cliente IHCE con OAuth2/Entra ID.
- **Despliegue on-premise** con Docker, Caddy TLS y control de datos por parte de la IPS.
- **Una suite de pruebas amplia:** 4.369 tests en la última corrida completa registrada (commit `33e9717`), 555 archivos de test backend y 232 archivos de test frontend.
- **Licencia AGPL-3.0**, auditable y adaptable por otras organizaciones.
- **Experiencia de campo** en un contexto rural colombiano, con métricas y lecciones aprendidas que pueden alimentar los evals de AI Commons.

### 2.3 Qué solicita KIN Medical

- Participar en el **Implementer Program** como miembro implementador.
- Acceso a los **working groups** abiertos, en particular los relacionados con FHIR Foundations y AI Commons.
- Orientación sobre **conformidad FHIR** y buenas prácticas de interoperabilidad.
- Posibilidad de contribuir con **casos de uso, datos sintéticos y lecciones aprendidas** a los evals y benchmarks de AI Commons.

**No solicitamos financiamiento.** No solicitamos un asiento con voto. No solicitamos exclusividad ni endoso comercial.

### 2.4 Compromisos

Si somos admitidos:

1. Participaremos de buena fe en los working groups y compartiremos aprendizajes del piloto colombiano.
2. Contribuiremos con código, documentación o casos de uso cuando sea útil para la comunidad.
3. Respetaremos la gobernanza, el charter y las políticas de OHS-SF.
4. No usaremos la marca OHS-SF ni la marca AI Commons sin autorización.
5. Mantendremos la licencia AGPL-3.0 del núcleo de KIN Medical y documentaremos cualquier componente con otra licencia.
6. Reportaremos honestamente las brechas y los resultados negativos.

### 2.5 Alcance de esta carta

Esta carta es una **expresión de intención**, no un contrato. No crea obligaciones jurídicas para ninguna de las partes. Cualquier adhesión se formalizará con los documentos que OHS-SF defina.

Quedo a disposición para una conversación, para compartir una demostración técnica o para responder cualquier pregunta.

Cordialmente,

**Luis Orlando Guerra González**
Titular y responsable técnico, KIN Medical
[lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com)
[https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical)

---

## 3. Anexo A — Alineación con los pilares de OHS-SF

| Pilar de OHS-SF | Qué es (fuente pública) | Cómo se alinea KIN Medical | Evidencia |
|-----------------|-------------------------|----------------------------|-----------|
| **FHIR Foundations** | Librerías y SDKs FHIR-nativos | KIN usa HAPI FHIR 7.6.1 y produce Bundle RDA Colombia | `pom.xml`; `kin-backend/.../interop/application/RdaBundleBuilder.java` |
| **OHS Player** | Runtime de referencia multiplataforma | KIN es una aplicación web on-premise; puede integrarse con el runtime | `README_ON_PREMISE.md`; `docker-compose.onpremise.yml` |
| **AI Commons** | Espacio neutral, model-agnostic, para IA segura y verificable; evals, benchmarks y Health MCPs, co-desarrollado con la OMS | “Java decide, LLM comunica”: la decisión clínica es determinista y la IA solo comunica | `README.md` (líneas 25–31); `kin-docs/ADR-028_TRIAGE_MODULE.md` |

---

## 4. Anexo B — Evidencia técnica

| Afirmación | Evidencia en el repositorio |
|------------|-----------------------------|
| Licencia AGPL-3.0 | `LICENSE`, `LICENSE-AGPL`, `README-LICENSING.md` |
| Principio “Java decide. El LLM únicamente comunica.” | `README.md` (líneas 25–31) |
| Triaje determinista | `kin-docs/ADR-028_TRIAGE_MODULE.md`; `TriageEngineTest.java` |
| Diagnóstico diferencial determinista | `kin-docs/ADR-029_DIFFERENTIAL_MODULE.md` |
| Telemedicina con Jitsi | `kin-docs/ADR-032_TELEMEDICINE.md`; `TelemedicineController.java` (líneas 149–192) |
| FHIR R4 / RDA | `README.md` (líneas 49–52); `RdaBundleBuilder.java`; `V87__create_interop_submissions.sql` |
| HAPI FHIR 7.6.1 | `pom.xml` |
| Suite de pruebas | Commit `33e9717` (“BUILD SUCCESS 100% (4369 tests)”); 555 archivos de test backend y 232 frontend |
| On-premise | `README_ON_PREMISE.md`; `docker-compose.onpremise.yml` |
| Seguridad | `kin-docs/SECURITY_HARDENING_CHECKLIST.md`; `kin-docs/PRODUCTION_READINESS_CHECKLIST.md` |

---

## 5. Anexo C — Brechas declaradas

| Brecha | Estado | Cómo la abordaría el piloto |
|--------|--------|------------------------------|
| SSO institucional | No implementado para usuarios finales | Login local en el piloto; SSO en fase 2 |
| Multi-tenant completo | Parcial (`TenantContext`); multi-tenant B2B pendiente | Una IPS en el piloto; diseño multi-tenant antes de escalar |
| Validación clínica formal | Proceso documentado, sin estudio publicado | Protocolo con universidad y comité de ética |
| Conectores DHIS2/OpenMRS | No existen en el repo | Desarrollo conjunto con HISP/OpenMRS |
| Endurecimiento de producción | Checklist con ítems pendientes | Plan de cierre en el mes 1–2 |
| Gobernanza legal | Proyecto individual, sin sociedad | Definir figura jurídica antes de escalar |

---

## 6. Anexo D — Texto corto para el formulario de contacto

> KIN Medical (Colombia) solicita participar en el Implementer Program de OHS-SF. Somos un proyecto pre-revenue (<10 personas), AGPL-3.0, con triaje determinista, telemedicina e interoperabilidad FHIR R4/RDA. Nuestro principio es “Java decide. El LLM únicamente comunica.” Queremos contribuir a AI Commons con casos de uso reales, evals y lecciones de un piloto rural en Colombia. No solicitamos financiamiento; buscamos participar en los working groups y aprender de la comunidad. Repositorio: https://github.com/LuisAIDev/kin-medical. Contacto: lguerragonzalez42@gmail.com.

---

*Esta carta es un borrador de trabajo. No ha sido enviada ni aceptada por OHS-SF.*
