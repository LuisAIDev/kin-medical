# 05 — Autoevaluación de los 9 indicadores DPG aplicados a KIN Medical

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Marco:** Digital Public Goods Standard, versión 1.1.6 (publicada el 4 de septiembre de 2024), con 9 indicadores y sub-indicadores 9A/9B/9C.
> **Naturaleza:** autoevaluación interna. **KIN Medical no es todavía un Bien Público Digital registrado en la DPGA.** Este documento no constituye una nominación ni una certificación.
> **Fuente del estándar:** [digitalpublicgoods.net/standard](https://digitalpublicgoods.net/standard); [github.com/DPGAlliance/DPG-Standard](https://github.com/DPGAlliance/DPG-Standard).

---

## 1. Resumen

La DPGA evalúa el **diseño del núcleo de la solución**, no una implementación local. KIN Medical tiene una base sólida para una futura nominación: licencia AGPL-3.0, interoperabilidad FHIR R4/RDA, documentación técnica y una suite de pruebas amplia. Sin embargo, **todavía no cumple los 9 indicadores**.

| Resultado | Indicadores |
|-----------|-------------|
| **Cumple** | 2 (Open Licensing) |
| **Cumple con brecha menor** | 8 (Standards & Best Practices) |
| **Cumple parcialmente** | 1 (SDG Relevance), 3 (Clear Ownership), 4 (Platform Independence), 5 (Documentation), 6 (Data Extraction), 7 (Privacy & Laws), 9A (Data Privacy & Security) |
| **Brecha de diseño** | 9B (Inappropriate & Illegal Content), 9C (Protection from Harassment) |

> **Conclusión honesta:** KIN Medical está en una etapa **“casi elegible, pero no lista”**. Las brechas principales son de gobernanza (propiedad legal), documentación para implementadores, exportación de datos no-PII, privacidad formal (DPIA/DPA) y políticas de “no hacer daño”.

---

## 2. Los 9 indicadores aplicados

### Indicador 1 — SDG Relevance (relevancia para los ODS)

**Requisito:** demostrar que la solución contribuye a los Objetivos de Desarrollo Sostenible.

**Evidencia en KIN Medical:**

- **ODS 3 (Salud y bienestar):** triaje, telemedicina e historia clínica para IPS con brechas de acceso (`kin-docs/ADR-028_TRIAGE_MODULE.md`, `kin-docs/ADR-032_TELEMEDICINE.md`).
- **ODS 10 (Reducción de desigualdades):** despliegue on-premise en municipios apartados, sin depender de conectividad permanente ni de un SaaS extranjero (`README_ON_PREMISE.md`).
- **ODS 9 (Industria, innovación e infraestructura):** infraestructura clínica abierta y reutilizable (AGPL-3.0).
- **ODS 17 (Alianzas):** propuestas de colaboración con HISP Colombia, OpenMRS, OHS-SF, DPGA y Digital Square (este paquete).

**Estado:** **Parcial.**

**Brecha:** no existe un documento formal de mapeo ODS con indicadores y teoría de cambio.

**Acción:** crear un documento de 2–3 páginas que vincule cada módulo de KIN con un ODS, un indicador y una población objetivo.

---

### Indicador 2 — Open Licensing (licencia abierta aprobada)

**Requisito:** usar una licencia abierta aprobada por la OSI.

**Evidencia en KIN Medical:**

- **AGPL-3.0** como licencia principal: `LICENSE`, `LICENSE-AGPL`.
- Modelo dual con licencia comercial: `COMMERCIAL-LICENSE.md`, `README-LICENSING.md`.
- Avisos de terceros: `NOTICE`, `THIRD_PARTY_NOTICES.md`.
- Política de marca: `TRADEMARK-POLICY.md`.
- Contribuciones: `CLA.md`, `CONTRIBUTING.md`.

**Estado:** **Cumple.**

**Nota:** la AGPL-3.0 es una licencia OSI aprobada. El modelo dual es compatible con el estándar DPG siempre que el núcleo permanezca bajo AGPL-3.0 y la licencia comercial no restrinja los derechos de la comunidad sobre el código abierto.

**Acción:** publicar una declaración clara de que el núcleo es AGPL-3.0 y que la licencia comercial es una alternativa, no una restricción del código abierto.

---

### Indicador 3 — Clear Ownership (propiedad clara)

**Requisito:** la propiedad de los activos debe estar claramente definida y documentada.

**Evidencia en KIN Medical:**

- Titular y responsable técnico identificado: Luis Orlando Guerra González (`README.md`, sección de contacto).
- Política de marca: `TRADEMARK-POLICY.md`.
- Acuerdo de contribución: `CLA.md`.
- Avisos de terceros: `NOTICE`, `THIRD_PARTY_NOTICES.md`.

**Estado:** **Parcial.**

**Brecha:** la propiedad está en una persona natural, no en una entidad legal con gobernanza (fundación, asociación o sociedad). Esto afecta la sostenibilidad y la sucesión.

**Acción:** definir una figura jurídica (por ejemplo, fundación sin ánimo de lucro o sociedad de beneficio e interés colectivo) y documentar la transferencia o licencia de los activos. Mientras tanto, publicar una declaración de gobernanza y un plan de sucesión.

---

### Indicador 4 — Platform Independence (independencia de plataforma)

**Requisito:** no tener dependencias obligatorias que impongan más restricciones que la licencia original.

**Evidencia en KIN Medical:**

- Stack abierto: Java 17, Spring Boot 3.2.5, PostgreSQL, Flyway, Next.js, Docker (`README.md`, `pom.xml`).
- Despliegue on-premise sin servicios propietarios obligatorios (`README_ON_PREMISE.md`).
- Servicios externos opcionales: Stripe, Google Cloud Vision, proveedores de IA (BYOK); no son necesarios para el núcleo clínico.
- Interoperabilidad FHIR R4 con HAPI FHIR 7.6.1 (`pom.xml`).

**Estado:** **Parcial.**

**Brechas:**

- El subconjunto `platform.*` incluido por dependencia de compilación (ver `README.md`, líneas 166–168; `kin-docs/TECH_DEBT.md`, ADR-042) debe desacoplarse.
- Algunos módulos opcionales (Stripe, Google Vision) pueden crear dependencias de facto si no se documentan como prescindibles.

**Acción:** completar el desacople de `platform.*`, publicar un inventario de dependencias y una guía de despliegue 100% sin servicios propietarios.

---

### Indicador 5 — Documentation (documentación)

**Requisito:** documentar el código fuente, los casos de uso y los requisitos funcionales, con instrucciones de uso.

**Evidencia en KIN Medical:**

- `README.md` (arquitectura, requisitos, inicio rápido, licenciamiento).
- `README_ON_PREMISE.md` (despliegue hospitalario).
- ADRs en `kin-docs/` (triaje, diagnóstico diferencial, telemedicina, HCE, RIPS, MIPRES, etc.).
- Guías: `kin-docs/GUIA_USUARIO_PILOTO.md`, `kin-docs/GUIA_TELEMEDICINA.md`, `kin-docs/GUIA_MONITOREO.md`, `kin-docs/GUIA_DESPLIEGUE_PRODUCCION.md`, `kin-docs/GUIA_VALIDACION_CLINICA.md`.
- Documentos legales: `docs/POLITICA_PRIVACIDAD.md`, `docs/retencion/`.
- Este paquete de piloto.

**Estado:** **Parcial.**

**Brechas:**

- No hay referencia de API publicada (OpenAPI/Swagger) para implementadores.
- No hay manual de administrador de IPS (roles, backups, incidentes) consolidado.
- No hay protocolo público de validación clínica con resultados.
- La documentación está en español; falta una versión en inglés para la comunidad global.

**Acción:** publicar OpenAPI, manual de administrador, protocolo de validación y un “quick start” en inglés.

---

### Indicador 6 — Mechanism for Extracting Data (mecanismo de extracción de datos no-PII)

**Requisito:** si el proyecto maneja información no personal, debe existir un mecanismo para extraer o importar datos no-PII en un formato no propietario.

**Evidencia en KIN Medical:**

- Exportación FHIR R4 (`Patient`, `Encounter`, `Observation`) y Bundle RDA Colombia (`RdaBundleBuilder.java`).
- Persistencia de envíos en `interop_submissions` (`V87`).
- Endpoints de privacidad ARCO (exportación, rectificación, supresión) según `README.md` (líneas 193–197) y `docs/POLITICA_PRIVACIDAD.md`.
- RIPS/MIPRES en formatos estándar del sector (`kin-docs/adr/ADR-051_RIPS_VALIDATION_RESOLUCION_2275.md`, `kin-docs/adr/ADR-052_MIPRES_INTEGRATION.md`).

**Estado:** **Parcial.**

**Brecha:** no hay un mecanismo documentado de **exportación agregada no-PII** para analítica o investigación (por ejemplo, CSV/JSON por período, municipio y servicio).

**Acción:** implementar un endpoint o job de exportación agregada, con documentación y pruebas, y publicar un esquema de datos.

---

### Indicador 7 — Privacy & Applicable Laws (privacidad y leyes aplicables)

**Requisito:** cumplir la legislación de privacidad y las leyes aplicables.

**Evidencia en KIN Medical:**

- Ley 1581 de 2012 (Habeas Data): consentimiento, exportación, rectificación y supresión (`README.md`, líneas 193–197).
- Política de privacidad: `docs/POLITICA_PRIVACIDAD.md`.
- Retención y backups: `docs/retencion/politica-retencion-backup.md`, `docs/retencion/procedimiento-recuperacion.md`.
- Modelo de consentimiento: `kin-docs/MODELO_CONSENTIMIENTO.md`.
- Cifrado de mensajes en reposo (AES/GCM) en telemedicina: `kin-docs/ADR-032_TELEMEDICINE.md`.
- Auditoría de accesos: `kin-docs/ADR-035_AUDIT.md`.

**Estado:** **Parcial.**

**Brechas:**

- No hay **DPIA** (Evaluación de Impacto en Protección de Datos) documentada.
- No hay plantilla de **DPA** (acuerdo de tratamiento de datos) para IPS.
- No hay evaluación de transferencias internacionales (aunque el despliegue on-premise las reduce).
- El checklist de seguridad reconoce pendientes: TLS, cifrado en reposo, backups probados (`kin-docs/SECURITY_HARDENING_CHECKLIST.md`, S33–S36).

**Acción:** elaborar DPIA y DPA, cerrar S33–S36 y publicar un resumen de cumplimiento.

---

### Indicador 8 — Standards & Best Practices (estándares y buenas prácticas)

**Requisito:** alinearse con estándares, buenas prácticas y principios relevantes.

**Evidencia en KIN Medical:**

- **HL7 FHIR R4** con HAPI FHIR 7.6.1 (`pom.xml`; `kin-backend/.../interop/`).
- **Perfil RDA Colombia** (Resolución 1888 de 2025): `RdaBundleBuilder.java`; commit `ee447f4`.
- **CIE-10** y **CUPS** en validaciones de interoperabilidad (`RdaBundleBuilder.java`, `README.md`).
- **RIPS** con validación XSD MinSalud (Resolución 2275): `kin-docs/adr/ADR-051_RIPS_VALIDATION_RESOLUCION_2275.md`.
- **MIPRES** (Resolución 740 de 2024): `kin-docs/adr/ADR-052_MIPRES_INTEGRATION.md` (propuesto; cliente real pendiente).
- **OWASP ASVS** y endurecimiento: `kin-docs/SECURITY_HARDENING_CHECKLIST.md`.
- **Clean Architecture + DDD** y pruebas: ADRs y suite de 4.369 tests (commit `33e9717`).

**Estado:** **Cumple con brecha menor.**

**Brecha menor:** no hay una **declaración de conformidad FHIR** publicada (perfiles soportados, versiones, limitaciones).

**Acción:** publicar un “FHIR Conformance Statement” y una matriz de estándares soportados.

---

### Indicador 9 — Do No Harm by Design (no hacer daño por diseño)

**Requisito:** anticipar, prevenir y no causar daño por diseño. Se divide en:

#### 9A — Data Privacy & Security

**Evidencia en KIN Medical:**

- JWT stateless, BCrypt, verificación de correo, rate limiting (`README.md`; `RateLimitingFilterTest.java`).
- Aislamiento por usuario y por organización (`TenantContext`; `TenantContextTest.java`).
- Cifrado en reposo de mensajes de telemedicina (AES/GCM) (`ADR-032`).
- Auditoría de accesos (`ADR-035`).
- Validación de secretos on-premise (`OnPremiseSecurityValidatorTest.java`).
- Checklist de seguridad con controles cumplidos y parciales (`kin-docs/SECURITY_HARDENING_CHECKLIST.md`).

**Estado:** **Parcial.**

**Brechas:** TLS y cifrado de volumen pendientes (S33–S34); token aún en localStorage (S10 parcial); backups/DR pendientes (S36).

**Acción:** cerrar S10, S33, S34 y S36 antes de manejar datos reales de pacientes.

#### 9B — Inappropriate & Illegal Content

**Requisito:** si el proyecto almacena o distribuye contenido, debe tener políticas para identificar y moderar contenido inapropiado o ilegal.

**Evidencia en KIN Medical:** KIN maneja documentos clínicos y mensajes, pero no es una red social ni un repositorio público de contenido.

**Estado:** **Brecha.**

**Acción:** publicar una política de contenido (qué se permite, cómo se reporta, cómo se elimina) y un procedimiento para casos de contenido ilegal. Aunque el riesgo sea bajo, el estándar lo exige.

#### 9C — Protection from Harassment

**Requisito:** si el proyecto facilita interacciones entre usuarios, debe haber un proceso para protegerlos del abuso y el acoso.

**Evidencia en KIN Medical:** la telemedicina permite mensajería entre paciente y médico asignado (`ADR-032`), pero no hay un proceso documentado de reporte de abuso.

**Estado:** **Brecha.**

**Acción:** publicar un código de conducta, un canal de reporte y un procedimiento de escalamiento. Incluir protección de menores si se atienden.

---

## 3. Plan de cierre de brechas

| # | Brecha | Acción | Responsable | Plazo |
|---|--------|--------|-------------|-------|
| 1 | Mapeo ODS | Documento de teoría de cambio | Luis | Mes 1 |
| 2 | Propiedad legal | Definir figura jurídica y gobernanza | Luis + asesor legal | Mes 1–2 |
| 3 | Desacople `platform.*` | Refactor y pruebas | Luis | Mes 2–3 |
| 4 | Documentación para implementadores | OpenAPI, manual de admin, quick start en inglés | Luis | Mes 2–3 |
| 5 | Exportación no-PII | Endpoint/job + esquema + pruebas | Luis | Mes 3 |
| 6 | DPIA/DPA | Documentos legales | Luis + asesor legal | Mes 2 |
| 7 | Seguridad | Cerrar S10, S33, S34, S36 | Luis | Mes 2 |
| 8 | Conformidad FHIR | Publicar statement | Luis | Mes 3 |
| 9 | 9B/9C | Política de contenido y código de conducta | Luis | Mes 2 |

---

## 4. Checklist de nominación (borrador)

Antes de nominar a KIN Medical a la DPGA:

- [ ] El repositorio es público y tiene una licencia OSI aprobada visible.
- [ ] La propiedad está documentada (persona o entidad legal).
- [ ] Hay documentación de arquitectura, uso y despliegue.
- [ ] Hay un mecanismo de exportación de datos no-PII documentado.
- [ ] Hay política de privacidad y cumplimiento legal.
- [ ] Hay declaración de estándares soportados (FHIR, CIE-10, RIPS).
- [ ] Hay política de contenido y código de conducta.
- [ ] Hay un proceso de reporte de vulnerabilidades (`SECURITY.md`).
- [ ] Hay una persona autorizada para responder a la DPGA.
- [ ] El nombre y la marca no infringen derechos de terceros.

---

## 5. Evidencia de que KIN Medical aún no es DPG

- No aparece en el registro público de la DPGA.
- No ha completado el cuestionario de nominación.
- No ha cerrado las brechas 9B/9C.
- No tiene una entidad legal con gobernanza.
- No tiene un estudio clínico publicado.

> **Nota:** la DPGA evalúa el núcleo de la solución, no las implementaciones locales. Un piloto en una IPS no convierte a KIN en DPG; lo que cuenta es el diseño, la licencia, la documentación y las salvaguardas.

---

## 6. Próximo paso recomendado

1. Cerrar las brechas 2, 6, 7 y 9 (propiedad, DPIA/DPA, seguridad, contenido/conducta).
2. Publicar la documentación para implementadores.
3. Usar la herramienta de elegibilidad de la DPGA: [digitalpublicgoods.net/eligibility](https://digitalpublicgoods.net/eligibility).
4. Nominar solo cuando los 9 indicadores estén documentados con evidencia.

---

*Documento de autoevaluación. No constituye una certificación ni una nominación oficial.*


