# 01 — Perfil de la IPS piloto ideal y criterios de selección

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Uso:** documento de prospección y abordaje. No identifica todavía una IPS concreta ni implica compromiso alguno.
> **Documento relacionado:** [`08-cronograma-6-meses.md`](08-cronograma-6-meses.md)

---

## 1. Objetivo

Seleccionar **una IPS de nivel II** en un municipio apartado de Colombia, con conectividad media y interés real en telemedicina o triaje, para ejecutar un piloto clínico de 6 meses con KIN Medical.

La IPS debe cumplir tres condiciones simultáneas:

1. **Necesidad clínica verificable:** población con barreras de acceso, traslados largos o especialista escaso.
2. **Capacidad operativa mínima:** historia clínica, conectividad, personal médico dispuesto a usar la herramienta.
3. **Gobernanza y legalidad:** representante legal, política de datos, comité de ética o mecanismo equivalente, y disposición a firmar un acuerdo de piloto.

---

## 2. Por qué una IPS de nivel II

| Nivel | Por qué sí / por qué no | Decisión |
|-------|--------------------------|----------|
| Nivel I (puesto de salud, centro de salud básico) | Poca capacidad resolutiva; puede no tener médico permanente ni infraestructura TI | No es el objetivo principal, aunque puede ser punto satélite |
| **Nivel II (hospital local / clínica de mediana complejidad)** | Tiene médicos generales, laboratorio básico, imagenología limitada y necesita apoyo de especialista; es el punto donde el triaje y la telemedicina generan más valor | **Objetivo** |
| Nivel III–IV (hospital de alta complejidad) | Ya tiene especialistas y sistemas robustos; la compra es más lenta y el piloto se diluye | No es el objetivo inicial |

El nivel II permite medir algo concreto: **cuántos traslados y remisiones se evitan** cuando hay triaje estructurado y telemedicina con un especialista.

---

## 3. Perfil demográfico y geográfico

| Dimensión | Rango ideal | Justificación |
|-----------|-------------|---------------|
| Población del municipio | 20.000–150.000 habitantes | Suficiente volumen para 40–60 pacientes en 6 meses, sin saturar |
| Distancia a la capital departamental | 2–6 horas por carretera | Los traslados son costosos y clínicamente relevantes |
| Categoría municipal | Municipios de categoría 3–5 (Ley 617 de 2000) | Menor capacidad institucional y mayor brecha de especialistas |
| Contexto | Municipio no capital, con presencia de población rural dispersa | Mayor impacto potencial de telemedicina |
| Conectividad | **Mínima:** 1 Mbps simétrico y latencia < 500 ms (triaje, mensajería, HCE). **Recomendada:** 5 Mbps simétrico y latencia < 150 ms (videollamada Jitsi 720p). **Fallback:** si la videollamada falla, audio por Jitsi o llamada telefónica; el triaje y la mensajería siguen operando | KIN usa videollamada Jitsi y API REST; no requiere fibra |
| Energía | Planta eléctrica o UPS en la sede | Continuidad del servicio |
| Idiomas | Español | El catálogo de triaje está en español |

> **Nota:** no se requieren nombres de municipios en esta fase. La selección debe basarse en datos verificables (DANE, MinSalud, secretaría de salud departamental), no en percepciones.

> **Nota sobre conectividad rural:** en municipios apartados de Colombia es común tener ≥ 5 Mbps de bajada y < 2 Mbps de subida. El triaje determinista, la mensajería y la HCE funcionan con 1 Mbps simétrico; solo la videollamada requiere ancho de banda estable en ambas direcciones. Si la IPS no puede garantizar video, el piloto puede operar en modo **triaje + mensajería + audio** sin bloquear el arranque.

---

## 4. Perfil clínico y de servicios

La IPS ideal tiene:

- **Médicos generales** (2–3) con disponibilidad para telemedicina.
- **Enfermería** con experiencia en triaje y clasificación de urgencias.
- **Laboratorio clínico básico** y, idealmente, imagenología básica.
- **Servicio de urgencias** o punto de atención 24/7, aunque sea limitado.
- **Remisiones frecuentes** a la capital departamental (indicador de necesidad).
- **Interés documentado** en telemedicina, triaje o atención extramural (actas, planes de desarrollo, proyectos previos).

### 4.1 Señales de necesidad

- Tiempo promedio de remisión > 3 horas.
- Porcentaje de remisiones evitables > 20% (estimado por la IPS).
- Falta de especialista permanente en medicina interna, pediatría, ginecología o psiquiatría.
- Alto volumen de consultas por urgencias de baja complejidad.
- Población rural que llega en estado avanzado de enfermedad.

### 4.2 Señales de capacidad

- Historia clínica electrónica o, al menos, registros digitales.
- Área de sistemas/TI con responsable identificable.
- Política de tratamiento de datos personales publicada.
- Disposición a firmar un acuerdo de tratamiento de datos (Ley 1581 de 2012).
- Comité de ética o comité de historias clínicas activo.

---

## 5. Criterios de selección ponderados

Se propone una matriz de 100 puntos. La IPS debe alcanzar **≥ 70 puntos** y no tener ningún criterio eliminatorio en rojo.

| # | Criterio | Peso | Qué se evalúa | Evidencia |
|---|----------|------|---------------|-----------|
| 1 | Necesidad clínica | 25 | Traslados, tiempo de remisión, brecha de especialistas, población rural | Datos de la IPS, secretaría de salud, DANE |
| 2 | Liderazgo y compromiso | 20 | Gerente y director médico dispuestos a participar; contraparte técnica designada | Acta de intención, entrevistas |
| 3 | Gobernanza de datos y ética | 20 | Política de datos, consentimiento, comité de ética, capacidad de firmar acuerdo | Documentos legales |
| 4 | Conectividad e infraestructura | 15 | 4G/LTE, ancho de banda (mínimo 1 Mbps simétrico), UPS, servidor o VM para on-premise | Prueba de velocidad, inventario TI |
| 5 | Interoperabilidad | 10 | Uso de DHIS2, OpenMRS u otro sistema; disposición a compartir datos agregados | Entrevista TI |
| 6 | Sostenibilidad | 10 | Capacidad de continuar tras el piloto; modelo de financiamiento | Plan de la IPS |

### 5.1 Regla de puntuación

Cada criterio se puntúa con cinco niveles: **0% (no cumple)**, **25% (cumple mínimamente)**, **50% (cumple parcialmente)**, **75% (cumple sustancialmente)** y **100% (cumple plenamente con evidencia)**. El puntaje del criterio se multiplica por su peso y la puntuación final es la suma de los criterios ponderados.

Para los tres criterios de mayor peso se define un ancla cualitativa que reduce la subjetividad entre evaluadores:

| Criterio | 100% (peso completo) | 50% | 0% |
|---|---|---|---|
| **1. Necesidad clínica (25)** | Remisión > 6 h, > 30% de remisiones evitables, sin especialista permanente en medicina interna, pediatría, ginecología o psiquiatría | Remisión 3–6 h, 15–30% de remisiones evitables | Sin datos o sin necesidad demostrada |
| **2. Liderazgo y compromiso (20)** | Gerente y director médico firman carta de intención y designan líder clínico y líder técnico | Gerente o director firma carta, sin líderes designados | Sin carta ni contacto con la gerencia |
| **3. Gobernanza de datos y ética (20)** | Política de tratamiento de datos publicada, comité de ética o de historias clínicas activo, disposición a firmar acuerdo de tratamiento | Política en borrador o comité informal sin actas | Sin política ni comité |

Los criterios 4 a 6 se puntúan con la escala general de cinco niveles sin ancla específica.

### 5.2 Criterios eliminatorios

- No tiene representante legal identificable o está en proceso de liquidación.
- No puede garantizar consentimiento informado de pacientes.
- No tiene conectividad mínima (1 Mbps simétrico y latencia < 500 ms) ni alternativa (p. ej., satelital) en la sede.
- No acepta despliegue on-premise ni auditoría de seguridad.
- No designa un responsable clínico y un responsable técnico.

---

## 6. Ficha de evaluación (checklist)

Marcar con `Sí` / `No` / `Parcial`:

### 6.1 Institucional
- [ ] Personería jurídica vigente y representante legal identificado.
- [ ] La IPS está habilitada por la Secretaría de Salud (Resolución 3100 de 2019 o la vigente).
- [ ] Tiene política de tratamiento de datos personales.
- [ ] Tiene comité de ética o comité de historias clínicas.
- [ ] Designa un líder clínico y un líder técnico para el piloto.

### 6.2 Clínico
- [ ] Tiene servicio de urgencias o punto de atención.
- [ ] Tiene al menos 2 médicos generales.
- [ ] Realiza remisiones frecuentes a la capital departamental.
- [ ] Tiene laboratorio básico.
- [ ] Está dispuesta a registrar datos de traslados y tiempos de atención.

### 6.3 Técnico
- [ ] Conectividad mínima: 1 Mbps simétrico y latencia < 500 ms (triaje, mensajería, HCE).
- [ ] Capacidad de videollamada Jitsi (recomendado 5 Mbps simétrico) o plan de respaldo a audio/llamada telefónica.
- [ ] UPS o planta eléctrica.
- [ ] Servidor físico o VM con 2 vCPU / 4 GB RAM / 40 GB disco (ver `README_ON_PREMISE.md`).
- [ ] Posibilidad de abrir 443/TCP y configurar DNS.
- [ ] Responsable de TI disponible para la instalación.

### 6.4 Interoperabilidad
- [ ] Usa DHIS2 para reportes (o está dispuesta a usar un conector agregado).
- [ ] Usa OpenMRS u otro sistema de historia clínica (o acepta coexistencia).
- [ ] Puede exportar datos agregados sin identificadores personales.
- [ ] Acepta validar el Bundle FHIR/RDA con KIN.

---

## 7. Cómo abordar la IPS

### Paso 1 — Mapeo y precontacto (semana 1)

- Identificar 5–8 IPS candidatas con datos públicos (REPS, secretarías de salud, DANE).
- Verificar habilitación, nivel, servicios y municipio.
- Buscar un introductor: universidad, HISP Colombia, secretaría de salud, gremio (ACEMI, ANDI, ACHC) o colega médico.

### Paso 2 — Conversación exploratoria (semana 2)

Reunión de 45 minutos con gerencia y director médico. Guion:

1. ¿Cuáles son los tres problemas de acceso más frecuentes en su municipio?
2. ¿Cuántas remisiones hacen al mes y cuántas podrían resolverse con telemedicina?
3. ¿Qué sistemas de información usan hoy (DHIS2, OpenMRS, otro)?
4. ¿Qué pasaría si el piloto no funciona? ¿Qué necesitarían para continuar?
5. ¿Quién sería el líder clínico y el líder técnico?

### Paso 3 — Demostración técnica (semana 3)

Demostrar en vivo, con datos ficticios:

- Triaje determinista y resultado explicable.
- Telemedicina (mensajería, cita, sala Jitsi).
- Bundle FHIR/RDA de ejemplo.
- Panel de métricas del piloto.

No usar datos reales de pacientes en la demo.

### Paso 4 — Due diligence (semana 4)

- Revisar política de datos, consentimiento y comité de ética.
- Verificar conectividad e infraestructura.
- Acordar alcance, responsabilidades y cronograma.
- Revisar el acuerdo de piloto con abogado.

### Paso 5 — Acuerdo de piloto (semana 5–6)

Documento mínimo:

- Objeto y alcance.
- Roles y responsabilidades (IPS, KIN, universidad, HISP).
- Tratamiento de datos personales (Ley 1581 de 2012).
- Propiedad de los datos: de la IPS y de los pacientes; KIN no los usa para entrenar modelos sin consentimiento.
- Licencia AGPL-3.0 y despliegue on-premise.
- Seguridad, auditoría y notificación de incidentes.
- Métricas y reportes.
- Causales de terminación.
- Vigencia y renovación.

#### Ciclo de vida de los datos

- **Residencia:** los datos clínicos viven en el servidor de la IPS (on-premise). No salen a ningún SaaS sin consentimiento explícito de la IPS.
- **Backups:** el volumen `kin_pgdata` (PostgreSQL) y el volumen `kin_documents` (documentos clínicos) se respaldan periódicamente. Frecuencia recomendada: diaria con retención de 30 días. La IPS designa un responsable de backups y documenta su ubicación.
- **Backups de terceros:** si la IPS contrata un proveedor de backups externo, es responsabilidad de la IPS y debe regirse por su propia política de datos personales.
- **Entrega al finalizar el piloto:** la IPS puede exportar todos sus datos en formato **FHIR R4 / JSON** y **CSV** (mecanismo de exportación ya implementado). KIN entrega un archivo comprimido con la base de datos y los documentos en un plazo máximo de **30 días** desde la firma del acta de cierre.
- **Borrado al finalizar el piloto:** si la IPS no requiere conservar los datos, KIN elimina los volúmenes `kin_pgdata` y `kin_documents` en un plazo de **15 días** tras la firma del acta de cierre y emite un certificado de borrado.
- **Terminación anticipada:** los mismos mecanismos de entrega y borrado aplican con **30 días de preaviso**.
- **Datos agregados para investigación o informes:** los datos agregados sin identificadores personales (PII) que KIN quiera usar para publicaciones o informes requieren consentimiento explícito de la IPS y anonimización documentada.

### Paso 6 — Arranque (mes 2)

- Instalación on-premise.
- Capacitación (ver `kin-docs/GUIA_USUARIO_PILOTO.md`).
- Firma de consentimientos (ver `kin-docs/MODELO_CONSENTIMIENTO.md`).
- Línea base de métricas.

---

## 8. Qué evidencia del repositorio puede mostrar a la IPS

| Necesidad de la IPS | Evidencia en KIN Medical |
|---------------------|--------------------------|
| Triaje estructurado y explicable | `kin-docs/ADR-028_TRIAGE_MODULE.md`; catálogo de 100 condiciones, 95 síntomas y ~253 relaciones (migración `V26`) |
| Telemedicina con videollamada | `kin-docs/ADR-032_TELEMEDICINE.md`; `TelemedicineController.java` (Jitsi Meet, líneas 149–192) |
| Historia clínica electrónica | `kin-docs/adr/ADR-053_HCE_ARCHITECTURE.md`; wizard HCE en `kin-docs/adr/ADR-055_FRONTEND_WIZARD_HCE.md` |
| Interoperabilidad FHIR/RDA | `kin-backend/.../interop/application/RdaBundleBuilder.java`; `V87__create_interop_submissions.sql` |
| Despliegue dentro de la IPS | `README_ON_PREMISE.md`; `docker-compose.onpremise.yml` |
| Seguridad y auditoría | `kin-docs/SECURITY_HARDENING_CHECKLIST.md`; `kin-docs/PRODUCTION_READINESS_CHECKLIST.md` |
| Métricas del piloto | `kin-docs/BRIEF_PILOTO.md`; `GET /admin/health/pilot/metrics` |

---

## 9. Riesgos de selección y mitigaciones

| Riesgo | Mitigación |
|--------|------------|
| La IPS espera que KIN reemplace su historia clínica | Posicionar KIN como módulo complementario (triaje + telemedicina + interoperabilidad), no como reemplazo |
| Conectividad inestable | Modo offline-first del triaje y fallback a llamada telefónica; validar antes de firmar |
| Rotación de personal | Capacitar a 2 personas por rol; dejar guías escritas |
| Comité de ética lento | Iniciar el trámite en el mes 1; usar el modelo de consentimiento existente |
| Expectativas de financiamiento | Dejar claro que el piloto no incluye pago a la IPS; los costos se acuerdan por separado |
| Datos sensibles | Cifrado en tránsito y en reposo, minimización, auditoría y acuerdo de tratamiento de datos |

---

## 10. Entregables de esta fase

1. Lista larga de 5–8 IPS candidatas con datos públicos.
2. Matriz de evaluación diligenciada para las 3 mejores.
3. Acta de la conversación exploratoria.
4. Due diligence de datos y ética.
5. Acuerdo de piloto firmado (o decisión documentada de no avanzar).
6. Línea base de métricas.

---

*Este documento no constituye una oferta comercial ni un compromiso de la IPS. Cualquier acuerdo requerirá revisión legal y aprobación de las partes.*
