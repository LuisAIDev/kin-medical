<div align="center">

# KIN Medical

### Infraestructura clínica digital para profesionales de la salud y sus pacientes

**🌐 Sitio oficial:** [https://kin-platform-medical.com](https://kin-platform-medical.com)

> **KIN Medical es software libre para hospitales, clínicas, IPS y profesionales de la salud.**
> Licenciado bajo AGPL-3.0 (o licencia comercial).

</div>

---

## Descripción

KIN Medical es una plataforma de **infraestructura inteligente para la práctica médica**:
ayuda a médicos, pacientes, clínicas, IPS y equipos de salud a gestionar la atención
clínica con permisos granulares, trazabilidad y automatizaciones deterministas.

No es un marketplace ni un buscador de médicos. Cada profesional trabaja con **sus propios
pacientes**, dentro de relaciones médico-paciente verificadas y con aislamiento de datos.

El principio rector del proyecto es:

> **Java decide. El LLM únicamente comunica.**

Las reglas clínicas, de permisos, de agenda y de automatización se ejecutan de forma
determinista en Java. La inteligencia artificial se usa como capa de comunicación y
apoyo documental, nunca para diagnosticar ni decidir tratamientos.

---

## Capacidades principales

- **Identidad y acceso:** JWT stateless, BCrypt, verificación de correo, recuperación de
  contraseña, roles administrativos y capacidades de médico/paciente desacopladas del rol.
- **Relación médico-paciente:** invitaciones, aceptación, permisos granulares por relación
  y acceso únicamente a relaciones activas.
- **Triaje digital y diagnóstico diferencial:** herramientas informativas deterministas,
  con catálogos clínicos y validaciones en Java.
- **Telemedicina:** mensajería cifrada, citas y salas de videollamada.
- **Seguimiento, agenda y documentos clínicos:** planes, tareas, disponibilidad,
  documentos compartidos y centro documental del paciente.
- **Historia clínica electrónica (HCE):** encuentros, órdenes médicas y flujo clínico
  estructurado.
- **IA asistencial:** resúmenes, organización, explicación y redacción sobre datos
  existentes; sin diagnósticos ni recomendaciones clínicas automáticas.
- **Automatizaciones deterministas:** reglas condicionales escritas en Java para generar
  alertas, tareas y notificaciones.
- **Facturación y cumplimiento en salud:** RIPS, validación XSD MinSalud, MIPRES, glosas,
  cartera, contratos EPS y autorizaciones.
- **Auditoría y privacidad:** trazabilidad de accesos a datos de salud, consentimientos,
  exportación y solicitudes de privacidad.
- **Observabilidad y seguridad:** Actuator, Micrometer, Prometheus, logs estructurados,
  guardrails de IA, protección SSRF, CORS restringido y escaneo de secretos.

---

## Arquitectura

```text
kin-frontend-medical/        Next.js 16 + React 19 + TypeScript + Tailwind
            │  REST / SSE
            ▼
kin-backend/                 Spring Boot 3 + Java 17 + PostgreSQL + Flyway
            │
            ├── com.kinplatform.common.*   Identidad, seguridad, auditoría y servicios compartidos
            ├── com.kinplatform.kin.*      Dominio clínico, HCE, triaje, telemedicina, RIPS/MIPRES
            └── com.kinplatform.platform.* Subconjunto técnico incluido por dependencia de compilación
kin-license-generator/       Utilidad de generación de licencias
kin-docs/, docs/             Documentación médica, ADRs y guías operativas
```

- **Backend:** Spring Boot 3.2, Java 17, Maven Wrapper, PostgreSQL, Flyway, JPA,
  Spring Security, Stripe, Spring AI.
- **Frontend:** Next.js 16 (App Router), React 19, TypeScript, Tailwind CSS, Vitest,
  Playwright.
- **Despliegue:** Docker y guía on-premise para hospitales/IPS en
  [`README_ON_PREMISE.md`](README_ON_PREMISE.md).

---

## Requisitos

- **Java 17** (backend)
- **Node.js 20+** y npm (frontend)
- **PostgreSQL 16+**
- **Docker** (opcional, para despliegue on-premise o tests de integración)

---

## Inicio rápido

### Backend

```bash
# Desde la raíz del repositorio
./mvnw -DskipTests package

# En Windows
mvnw.cmd -DskipTests package
```

### Frontend

```bash
cd kin-frontend-medical
npm install
npm run build
```

### Tests

```bash
# Backend (puede requerir Docker/Testcontainers según el test)
cd kin-backend
./mvnw test

# Frontend
cd kin-frontend-medical
npm test
```

Los tests de integración que usan PostgreSQL real pueden necesitar Docker disponible.
Revise `kin-docs/TESTING_IPS.md` y `kin-docs/DEUDA_TECNICA_TESTS.md` para el alcance
actual de la suite.

---

## Licenciamiento

KIN Medical tiene **licenciamiento dual**:

- **AGPL-3.0:** uso gratuito para hospitales, clínicas, IPS, gobiernos, academia, ONG y
  cualquier uso que cumpla la AGPL-3.0.
- **Licencia comercial:** alternativa para proveedores que venden, alojan como SaaS o
  embeben KIN Medical sin publicar sus cambios.

Documentos principales:

- [`LICENSE`](LICENSE) — mapa del modelo dual
- [`LICENSE-AGPL`](LICENSE-AGPL) — texto oficial AGPL-3.0
- [`LICENSE-HISTORY.md`](LICENSE-HISTORY.md) — historia y separación del repositorio
- [`README-LICENSING.md`](README-LICENSING.md) — alcance por carpeta y componente
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md) — vía comercial
- [`BILLING-DISCLAIMER.md`](BILLING-DISCLAIMER.md) — facturación y servicios de terceros
- [`NOTICE`](NOTICE) — atribución de componentes de terceros
- [`TRADEMARK-POLICY.md`](TRADEMARK-POLICY.md) — uso de la marca
- [`CLA.md`](CLA.md) y [`CONTRIBUTING.md`](CONTRIBUTING.md) — contribuciones
- [`SECURITY.md`](SECURITY.md) — divulgación responsable

**Subconjunto `platform.*`:** el subconjunto `platform.*` incluido (engines
reporting/scoring/enterprise) se conserva por dependencia técnica de compilación; está
bajo AGPL-3.0 por herencia de v1.0.0 y será refactorizado en futuras versiones.

### Credenciales propias (BYOK)

Cada institución u operador despliega KIN Medical en su propia infraestructura y aporta
sus propias credenciales para los servicios externos que decida activar. El repositorio
no incluye credenciales reales de producción. Consulte
[`BILLING-DISCLAIMER.md`](BILLING-DISCLAIMER.md).

---

## Documentación

- [`README_ON_PREMISE.md`](README_ON_PREMISE.md) — despliegue on-premise para hospitales/IPS
- [`GUIA_IA_ASISTENCIAL.md`](GUIA_IA_ASISTENCIAL.md) — guía de IA asistencial para médicos
- [`GUIA_PLANES_PACIENTE.md`](GUIA_PLANES_PACIENTE.md) — planes de paciente
- [`kin-docs/GUIA_DESPLIEGUE_PRODUCCION.md`](kin-docs/GUIA_DESPLIEGUE_PRODUCCION.md)
- [`kin-docs/GUIA_RECUPERACION.md`](kin-docs/GUIA_RECUPERACION.md)
- [`kin-docs/TECH_DEBT.md`](kin-docs/TECH_DEBT.md) — deuda técnica conocida
- ADRs médicos y compartidos en `kin-docs/`

---

## Contacto

- **Titular y responsable técnico:** Luis Orlando Guerra González
- **Email:** [lguerragonzalez42@gmail.com](mailto:lguerragonzalez42@gmail.com)
- **GitHub:** [https://github.com/LuisAIDev](https://github.com/LuisAIDev)
- **Repositorio canónico:** [https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical)

---

*KIN Medical es una herramienta de apoyo a la práctica clínica y a la gestión de
información. No sustituye el juicio, diagnóstico ni tratamiento de un profesional de la
salud.*
