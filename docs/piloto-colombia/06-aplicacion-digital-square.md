# 06 — Nota de concepto para Digital Square

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Destinatario:** Digital Square (iniciativa liderada por PATH; financiada, entre otros, por USAID y la Fundación Bill y Melinda Gates)
> **Naturaleza:** nota de concepto para alineación y retroalimentación. **No es una propuesta formal, no solicita un monto específico y no ha sido presentada.**
> **Fuente pública:** [digitalsquare.org](https://digitalsquare.org/), [PATH — About Digital Square](https://www.path.org/who-we-are/programs/digital-health/about-digital-square), [Digital Health Global Goods](https://digitalsquare.org/digital-health-global-goods).

---

## 1. Resumen

**KIN Medical** es una plataforma clínica de código abierto (AGPL-3.0) para IPS y profesionales de la salud, con triaje determinista, telemedicina, historia clínica electrónica e interoperabilidad FHIR R4 / RDA Colombia. Su principio rector es **“Java decide. El LLM únicamente comunica.”**

Se propone un **piloto de 6 meses** en una IPS de nivel II de un municipio apartado de Colombia, con 2–3 médicos y 40–60 pacientes, para medir acceso, calidad, traslados evitados y satisfacción, y para construir conectores con DHIS2 y OpenMRS.

La nota busca **alineación con Digital Square** y retroalimentación sobre elegibilidad, madurez y ruta de financiamiento. No se solicita un monto en esta etapa.

---

## 2. Problema

### 2.1 Brecha de acceso en municipios apartados

En municipios colombianos de categoría 3–5, la atención especializada suele estar a 2–6 horas de distancia. Los pacientes enfrentan:

- **Traslados largos y costosos** para consultas que podrían resolverse por telemedicina.
- **Triaje informal** (papel, criterios no estructurados) que retrasa la atención urgente.
- **Fragmentación de la información:** la IPS, la secretaría de salud y el nivel nacional usan sistemas distintos.
- **Reporte manual** a DHIS2, RIPS y MIPRES, con doble digitación y errores.

### 2.2 Brecha de herramientas abiertas y clínicamente seguras

Muchas soluciones de telemedicina o triaje son:

- Cerradas o SaaS, con datos fuera del control de la IPS.
- No interoperables con DHIS2/OpenMRS.
- Basadas en IA generativa sin trazabilidad clínica.
- Costosas para una IPS de nivel II.

### 2.3 Por qué ahora

- Colombia avanza en interoperabilidad con la **Resolución 1888 de 2025 (RDA sobre FHIR R4)**.
- DHIS2 y OpenMRS tienen presencia y comunidad en Colombia.
- La OMS y OHS-SF impulsan IA verificable y estándares abiertos.
- Digital Square busca bienes globales maduros, interoperables y liderados por países.

---

## 3. Solución: KIN Medical

### 3.1 Qué es

KIN Medical es una plataforma de infraestructura clínica digital que se despliega **on-premise** en la IPS (Docker + Caddy TLS) y que cubre:

| Módulo | Función | Evidencia |
|--------|---------|-----------|
| **Triaje determinista** | Catálogo de 100 condiciones, 95 síntomas y ~253 relaciones; motor en Java; NLP solo para extraer síntomas | `kin-docs/ADR-028_TRIAGE_MODULE.md`; migración `V26`; `TriageEngineTest.java` |
| **Diagnóstico diferencial** | Ajuste por factores de riesgo y pruebas recomendadas; determinista | `kin-docs/ADR-029_DIFFERENTIAL_MODULE.md`; migración `V23` |
| **Telemedicina** | Mensajería cifrada en reposo, citas y salas Jitsi Meet | `kin-docs/ADR-032_TELEMEDICINE.md`; `TelemedicineController.java` (líneas 149–192); migración `V27` |
| **Historia clínica electrónica** | Encuentros, anamnesis, diagnósticos, órdenes, planes, referencias | `kin-docs/adr/ADR-053_HCE_ARCHITECTURE.md`; `HceSchemaValidationTest.java` |
| **Interoperabilidad FHIR/RDA** | `Patient`, `Encounter`, `Observation`; Bundle RDA; cliente IHCE OAuth2/Entra ID | `RdaBundleBuilder.java`; `EntraIdTokenProvider.java`; `V87__create_interop_submissions.sql` |
| **Facturación y cumplimiento** | RIPS, MIPRES, glosas, cartera, contratos EPS | `kin-docs/adr/ADR-051_RIPS_VALIDATION_RESOLUCION_2275.md`; `ADR-052_MIPRES_INTEGRATION.md` |
| **Seguridad y auditoría** | JWT, BCrypt, rate limiting, aislamiento por organización, auditoría | `kin-docs/SECURITY_HARDENING_CHECKLIST.md`; `TenantContextTest.java`; `RateLimitingFilterTest.java` |

### 3.2 Principio de diseño: “Java decide. El LLM únicamente comunica.”

- Las reglas clínicas, de permisos, de agenda y de triaje se ejecutan en **Java determinista**.
- La IA se usa para **comunicar, resumir, organizar y explicar**, nunca para diagnosticar ni decidir tratamientos.
- Cada resultado de triaje es **explicable y reproducible**: síntomas coincidentes, pesos y umbrales.
- Esto reduce el riesgo de alucinación y facilita la auditoría clínica.

### 3.3 Modelo de despliegue y sostenibilidad

- **On-premise:** los datos quedan en la IPS; no dependen de un SaaS extranjero.
- **AGPL-3.0:** uso gratuito para IPS, gobiernos, academia y ONG; licencia comercial para proveedores que no quieran publicar cambios.
- **BYOK:** cada institución aporta sus propias credenciales para servicios externos opcionales.
- **Docker/Caddy:** instalación reproducible, TLS automático, secretos validados.

---

## 4. Evidencia técnica

| Afirmación | Evidencia verificable |
|------------|------------------------|
| **~4.400 tests** | 4.369 tests en la última corrida completa registrada (commit `33e9717`: “BUILD SUCCESS 100% (4369 tests)”); 555 archivos de test backend y 232 frontend |
| **Licencia AGPL-3.0** | `LICENSE`, `LICENSE-AGPL`, `README-LICENSING.md` |
| **FHIR R4** | HAPI FHIR 7.6.1 (`pom.xml`); mappers `PatientFhirMapper`, `EncounterFhirMapper`, `ObservationFhirMapper` |
| **RDA Colombia** | `RdaBundleBuilder.java`; commit `ee447f4`; `V87__create_interop_submissions.sql` |
| **Triaje determinista** | `kin-docs/ADR-028_TRIAGE_MODULE.md`; `TriageEngineTest.java` |
| **Telemedicina** | `kin-docs/ADR-032_TELEMEDICINE.md`; `TelemedicineController.java` |
| **On-premise** | `README_ON_PREMISE.md`; `docker-compose.onpremise.yml` |
| **91 migraciones** | `kin-backend/src/main/resources/db/migration/` (V1–V91) |
| **Seguridad** | `kin-docs/SECURITY_HARDENING_CHECKLIST.md`; `kin-docs/PRODUCTION_READINESS_CHECKLIST.md`; tests de seguridad |

> **Honestidad:** la cifra “4.400+” es un redondeo. La evidencia más reciente es **4.369 tests**. No todos los tests son de integración clínica; la suite incluye unitarios, integración y frontend. Los tests de integración HCE que requieren Docker están `@Disabled` (ver `kin-docs/TECH_DEBT.md`).

---

## 5. Alineación con Digital Square

Digital Square define los **bienes globales de salud digital** como herramientas adaptables, interoperables, de código abierto, con gobernanza clara, comunidad, despliegue a escala y evidencia de efectividad. KIN Medical se alinea en:

| Criterio de bien global | Estado de KIN Medical |
|-------------------------|-----------------------|
| Código abierto | AGPL-3.0 |
| Interoperable | FHIR R4 / RDA; propuestas DHIS2 y OpenMRS |
| Adaptable a países | On-premise, multi-idioma pendiente; configuración por entorno |
| Gobernanza clara | Pendiente: figura legal y gobernanza |
| Comunidad | Incipiente; busca alianzas con HISP, OpenMRS y OHS-SF |
| Evidencia de efectividad | Pendiente: el piloto la producirá |
| Escala | Piloto de 1 IPS y 2 municipios; no hay escala todavía |

**Conclusión:** KIN Medical es un **candidato temprano** a bien global, no un bien global maduro. El piloto y las alianzas buscan cerrar esa brecha.

---

## 6. Plan piloto en Colombia (6 meses)

| Fase | Mes | Actividades | Entregable |
|------|-----|-------------|------------|
| Preparación | 1 | Acuerdo con IPS, comité de ética, línea base, infraestructura | Acuerdo firmado; línea base |
| Despliegue | 2 | Instalación on-premise, capacitación, seguridad | Sistema operativo; personal entrenado |
| Operación temprana | 3 | Primeros pacientes, monitoreo semanal | Reporte mensual |
| Operación extendida | 4–5 | Segundo municipio, integración DHIS2/OpenMRS, validación clínica | Conectores; resultados intermedios |
| Evaluación | 6 | Análisis, informe, diseminación, solicitudes DPGA/Digital Square | Informe final; plan de sostenibilidad |

**Socios propuestos:** IPS piloto, universidad (validación clínica), HISP Colombia (DHIS2), PECET/OpenMRS (interoperabilidad), OHS-SF (mentoría FHIR/AI Commons).

> Ninguno de estos socios ha firmado un acuerdo. El plan depende de que se concreten las conversaciones descritas en los documentos 01–04.

---

## 7. Métricas de impacto

| Métrica | Definición | Meta propuesta | Fuente |
|---------|------------|----------------|--------|
| Pacientes atendidos | Pacientes únicos con al menos un encuentro | 40–60 | KIN/HCE |
| Municipios cubiertos | Municipios con al menos un encuentro | 2 | Registro del piloto |
| Tasa de finalización de triaje | Triajes completados / iniciados | ≥ 80% | `GET /admin/health/pilot/metrics` |
| Tiempo de respuesta médica | Mediana de minutos hasta primera respuesta | < 4 horas | `avgPhysicianResponseMinutes` |
| Pacientes con al menos un triaje | Pacientes con triaje / pacientes activos | ≥ 90% | `patientsWithTriage` |
| Traslados evitados | Remisiones evitadas / remisiones evaluadas | 20–30% | Registro manual de la IPS |
| Satisfacción de médicos | Encuesta Likert 1–5 | ≥ 4/5 | Encuesta del piloto |
| Satisfacción de pacientes | Encuesta Likert 1–5 | ≥ 4/5 | Encuesta del piloto |
| Calidad FHIR/RDA | Bundles válidos / generados | ≥ 95% | `interop_submissions` |
| Completitud RDA | Campos obligatorios completos | ≥ 90% | Validación RDA |
| Incidentes de seguridad | Incidentes críticos | 0 | Registro de seguridad |
| Cobertura de telemedicina | Citas realizadas / agendadas | ≥ 80% | Módulo de telemedicina |

> Las metas son **hipótesis** a validar contra una línea base. No hay evidencia previa de efectividad; el piloto debe medirla.

---

## 8. Sostenibilidad

1. **Licencia AGPL-3.0:** uso gratuito para IPS públicas y ONG; licencia comercial para proveedores.
2. **On-premise:** menor costo recurrente; la IPS controla sus datos.
3. **Capacitación local:** la universidad y la IPS forman usuarios; HISP apoya DHIS2.
4. **Reutilización:** conectores FHIR/DHIS2/OpenMRS reutilizables por otras IPS.
5. **Gobernanza:** figura legal y comunidad de práctica (pendiente).
6. **Financiamiento:** Digital Square, cooperación internacional, gobiernos locales y licencias comerciales.

---

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Baja adopción clínica | Media | Alto | Capacitación, campeones clínicos, métricas semanales |
| Conectividad inestable | Media | Alto | Offline-first, fallback telefónico, prueba previa |
| Comité de ética lento | Media | Medio | Iniciar en mes 1; usar modelo existente |
| Brechas de seguridad | Media | Alto | Cerrar S10/S33/S34/S36 antes de datos reales |
| Falta de acuerdo con HISP/OpenMRS | Media | Medio | Iniciar conversaciones en paralelo; plan B con exportación CSV |
| Expectativas de financiamiento | Alta | Medio | Ser explícito: el piloto no financia a la IPS |
| Rotación de personal | Media | Medio | Documentar y capacitar a 2 personas por rol |
| Sesgo del catálogo | Media | Alto | Validación clínica y revisión por especialistas |

---

## 10. Qué se solicita a Digital Square

- **Retroalimentación** sobre la alineación con la agenda de bienes globales.
- **Orientación** sobre la ruta de madurez y elegibilidad.
- **Conexión** con HISP, OpenMRS y otras comunidades de bienes globales.
- **Información** sobre próximas convocatorias del Open Application Process (OAP).
- **No se solicita un monto específico en esta etapa.**

---

## 11. Anexo: categorías presupuestales a cotizar

| Categoría | Qué incluye | Nota |
|-----------|-------------|------|
| Personal | Tiempo de Luis, coordinador clínico, TI de la IPS | No se incluyen montos |
| Validación clínica | Protocolo, comité de ética, análisis estadístico | Universidad |
| Integración | Conectores DHIS2/OpenMRS, pruebas | HISP/OpenMRS |
| Infraestructura | Servidor/VM, UPS, conectividad | IPS |
| Capacitación | Talleres, materiales, soporte | KIN + IPS |
| Seguridad | Auditoría, DPIA, pruebas de penetración | Tercero |
| Monitoreo y evaluación | Instrumentos, análisis, informe | Universidad |
| Difusión | Informe, artículo, eventos | KIN + universidad |

---

## 12. Contacto

**Luis Orlando Guerra González**
KIN Medical
[lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com)
[https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical)
[https://kin-platform-medical.com](https://kin-platform-medical.com)

---

*Nota de concepto. No ha sido presentada a Digital Square ni representa un compromiso de financiamiento.*


