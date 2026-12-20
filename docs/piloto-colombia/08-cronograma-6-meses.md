# 08 — Cronograma detallado del piloto (6 meses)

> **Estado:** borrador de trabajo · versión 0.1 · diciembre de 2026
> **Uso:** plan operativo del piloto Colombia. Las fechas son relativas al **mes 1** (inicio del proyecto), no fechas calendario.
> **Documentos relacionados:** [`01-ips-piloto.md`](01-ips-piloto.md), [`07-metricas-piloto.md`](07-metricas-piloto.md).

---

## 1. Resumen

| Elemento | Descripción |
|----------|-------------|
| Duración | 6 meses |
| IPS | 1 IPS de nivel II |
| Municipios | 2 (sede principal + punto satélite) |
| Médicos | 2–3 |
| Pacientes | 40–60 |
| Modalidad | On-premise en la IPS |
| Interoperabilidad | FHIR R4 / RDA; conectores DHIS2 y OpenMRS |
| Validación clínica | Estudio de concordancia con universidad |
| Puertas de decisión | Fin de mes 2, 4 y 6 |

---

## 2. Hitos

| Hito | Mes | Descripción | Criterio de cumplimiento |
|------|-----|-------------|--------------------------|
| H1 | 1 | IPS seleccionada y acuerdo firmado | Acuerdo de piloto firmado |
| H2 | 1 | Comité de ética aprueba el protocolo | Acta de aprobación |
| H3 | 1 | Línea base levantada | Documento de línea base |
| H4 | 2 | KIN desplegado on-premise | Sistema operativo y health check OK |
| H5 | 2 | Personal capacitado | Asistencia ≥ 90% y evaluación |
| H6 | 2 | Seguridad mínima cerrada | S10, S33, S34, S36 cerrados |
| H7 | 3 | Primer paciente atendido | Registro en HCE |
| H8 | 3 | Primer reporte mensual | Reporte con métricas |
| H9 | 4 | Segundo municipio activo | Primer encuentro en punto satélite |
| H10 | 5 | Conector DHIS2/OpenMRS validado | Carga/intercambio exitoso |
| H11 | 5 | Validación clínica intermedia | Kappa y eventos adversos |
| H12 | 6 | Informe final y plan de sostenibilidad | Informe aprobado |

---

## 3. Cronograma por mes

### Mes 1 — Preparación y gobernanza

**Objetivo:** seleccionar la IPS, firmar el acuerdo, aprobar ética y levantar la línea base.

| Semana | Actividad | Responsable | Entregable |
|--------|-----------|-------------|------------|
| 1 | Mapeo de 5–8 IPS candidatas; verificación de habilitación | Luis | Lista larga |
| 1 | Contacto con HISP Colombia, PECET/UdeA y OHS-SF | Luis | Correos enviados |
| 2 | Conversaciones exploratorias con 3 IPS | Luis | Actas |
| 2 | Due diligence de datos, ética y conectividad | Luis + IPS | Informe de due diligence |
| 3 | Selección de la IPS; acuerdo de piloto | Luis + IPS + legal | Acuerdo firmado (H1) |
| 3 | Protocolo de validación clínica | Luis + universidad | Protocolo |
| 4 | Comité de ética | Universidad + IPS | Acta de aprobación (H2) |
| 4 | Línea base de métricas | Universidad + IPS | Documento de línea base (H3) |
| 4 | Plan de seguridad y DPIA | Luis + asesor | Plan + DPIA |

**Entregables del mes 1:**

- E1: Lista larga y matriz de evaluación.
- E2: Acuerdo de piloto firmado.
- E3: Protocolo de validación clínica.
- E4: Aprobación del comité de ética.
- E5: Línea base.
- E6: Plan de seguridad y DPIA.

**Puerta de decisión 1 (fin de mes 1):** ¿IPS, ética y línea base listas? Si no, se extiende la preparación o se cambia de IPS.

---

### Mes 2 — Despliegue y capacitación

**Objetivo:** instalar KIN, capacitar al personal, cerrar brechas de seguridad y preparar la operación.

| Semana | Actividad | Responsable | Entregable |
|--------|-----------|-------------|------------|
| 5 | Preparación del servidor/VM, DNS, TLS, UPS | IPS + Luis | Infraestructura lista |
| 5 | Instalación on-premise (Docker + Caddy) | Luis | Sistema operativo (H4) |
| 5 | Validación de secretos y backups | Luis | Checklist de seguridad |
| 6 | Carga de catálogo clínico y configuración | Luis | Catálogo configurado |
| 6 | Capacitación de médicos y enfermería | Luis + IPS | Material y asistencia |
| 7 | Capacitación de administradores y TI | Luis + IPS | Manual de admin |
| 7 | Simulación de flujo completo con datos ficticios | Luis + IPS | Acta de simulación |
| 8 | Cierre de brechas S10, S33, S34, S36 | Luis | Evidencia de cierre (H6) |
| 8 | Prueba de conectividad y latencia | IPS | Reporte de conectividad |
| 8 | Ajustes finales y go-live | Luis + IPS | Autorización de inicio |

**Entregables del mes 2:**

- E7: Infraestructura on-premise.
- E8: Sistema operativo con health check.
- E9: Material de capacitación.
- E10: Manual de administrador.
- E11: Evidencia de cierre de seguridad.
- E12: Acta de simulación.

**Puerta de decisión 2 (fin de mes 2):** ¿Sistema estable, personal entrenado y seguridad mínima cerrada? Si no, se retrasa el go-live.

---

### Mes 3 — Operación temprana

**Objetivo:** atender los primeros pacientes, monitorear semanalmente y ajustar.

| Semana | Actividad | Responsable | Entregable |
|--------|-----------|-------------|------------|
| 9 | Inicio de operación; primeros pacientes | IPS | Primer encuentro (H7) |
| 9 | Soporte en sitio | Luis | Registro de incidencias |
| 10 | Monitoreo semanal de métricas | Luis + IPS | Reporte semanal |
| 10 | Revisión de alertas de triaje | IPS | Registro de acknowledge |
| 11 | Entrevistas de experiencia | Universidad | Notas cualitativas |
| 11 | Ajustes de usabilidad | Luis | Backlog priorizado |
| 12 | Primer reporte mensual | Luis + IPS | Reporte mensual (H8) |
| 12 | Revisión de seguridad y eventos adversos | IPS + Luis | Acta de seguridad |

**Entregables del mes 3:**

- E13: Primer reporte mensual.
- E14: Registro de incidencias y ajustes.
- E15: Notas cualitativas.
- E16: Acta de seguridad.

---

### Mes 4 — Operación extendida y segundo municipio

**Objetivo:** ampliar la cobertura al punto satélite y avanzar en interoperabilidad.

| Semana | Actividad | Responsable | Entregable |
|--------|-----------|-------------|------------|
| 13 | Preparación del punto satélite | IPS | Infraestructura del satélite |
| 13 | Capacitación del personal del satélite | Luis + IPS | Asistencia |
| 14 | Primer encuentro en el satélite | IPS | Registro (H9) |
| 14 | Reunión técnica con HISP Colombia | Luis + HISP | Acta y mapeo DHIS2 |
| 15 | Desarrollo del conector DHIS2 (opción A) | Luis + HISP | Conector en prueba |
| 15 | Reunión técnica con OpenMRS/PECET | Luis + OpenMRS | Acta y mapeo |
| 16 | Desarrollo del conector OpenMRS | Luis + OpenMRS | Conector en prueba |
| 16 | Reporte mensual | Luis + IPS | Reporte |

**Entregables del mes 4:**

- E17: Punto satélite operativo.
- E18: Mapeo DHIS2 y conector en prueba.
- E19: Mapeo OpenMRS y conector en prueba.
- E20: Reporte mensual.

**Puerta de decisión 3 (fin de mes 4):** ¿Resultados intermedios positivos? Si hay eventos adversos graves o subtriaje > 15%, se detiene y se revisa.

---

### Mes 5 — Consolidación e interoperabilidad

**Objetivo:** validar conectores, completar la validación clínica intermedia y consolidar la operación.

| Semana | Actividad | Responsable | Entregable |
|--------|-----------|-------------|------------|
| 17 | Validación de carga DHIS2 con datos agregados | HISP + IPS | Reporte de validación |
| 17 | Validación de intercambio OpenMRS | OpenMRS + IPS | Reporte de validación |
| 18 | Revisión de calidad de datos | Luis + IPS | Informe de calidad |
| 18 | Validación clínica intermedia (kappa) | Universidad | Informe intermedio (H11) |
| 19 | Entrevistas y grupos focales | Universidad | Informe cualitativo |
| 19 | Análisis de costos | Luis + IPS | Informe de costos |
| 20 | Reporte mensual | Luis + IPS | Reporte |
| 20 | Preparación de la evaluación final | Universidad | Plan de evaluación |

**Entregables del mes 5:**

- E21: Reporte de validación DHIS2.
- E22: Reporte de validación OpenMRS.
- E23: Informe de calidad de datos.
- E24: Informe de validación clínica intermedia.
- E25: Informe cualitativo.
- E26: Informe de costos.

---

### Mes 6 — Evaluación y sostenibilidad

**Objetivo:** evaluar resultados, documentar lecciones, diseminar y definir continuidad.

| Semana | Actividad | Responsable | Entregable |
|--------|-----------|-------------|------------|
| 21 | Cierre de recolección de datos | IPS + universidad | Base de datos final |
| 21 | Análisis final de métricas | Universidad + Luis | Resultados |
| 22 | Informe final | Luis + universidad | Informe final (H12) |
| 22 | Plan de sostenibilidad | Luis + IPS | Plan |
| 23 | Presentación a la IPS y actores locales | Luis + IPS | Acta de presentación |
| 23 | Envío a DPGA/Digital Square/OHS-SF | Luis | Solicitudes enviadas |
| 24 | Difusión (artículo, evento, web) | Luis + universidad | Publicación |
| 24 | Lecciones aprendidas y backlog | Luis | Documento de cierre |

**Entregables del mes 6:**

- E27: Informe final.
- E28: Plan de sostenibilidad.
- E29: Presentación a actores.
- E30: Solicitudes a DPGA/Digital Square/OHS-SF.
- E31: Documento de lecciones aprendidas.
- E32: Backlog de producto.

---

## 4. Diagrama de Gantt (resumen)

```text
Mes:            1    2    3    4    5    6
Gobernanza     ███
IPS/acuerdo    ███
Ética          ███
Línea base     ███
Despliegue          ███
Capacitación        ███
Seguridad           ███
Operación                ████████████
Satélite                      ████
DHIS2                              ████
OpenMRS                            ████
Validación             ████████████
Evaluación                          ████
Difusión                            ████
```

---

## 5. Matriz RACI

**R** = responsable de ejecutar · **A** = aprueba · **C** = consultado · **I** = informado.

| Actividad | Luis (KIN) | IPS | Universidad | HISP | OpenMRS/PECET | OHS-SF |
|-----------|------------|-----|-------------|------|---------------|--------|
| Selección de IPS | R | A | C | I | I | I |
| Acuerdo de piloto | R | A | C | I | I | I |
| Protocolo de ética | C | C | R/A | I | C | I |
| Línea base | C | R | A | I | I | I |
| Despliegue on-premise | R/A | C | I | I | I | I |
| Capacitación | R | A | C | I | I | I |
| Seguridad/DPIA | R/A | C | I | I | I | C |
| Operación clínica | C | R/A | I | I | I | I |
| Monitoreo de métricas | R | A | C | I | I | I |
| Conector DHIS2 | R | C | I | A | I | I |
| Conector OpenMRS | R | C | C | I | A | I |
| Validación clínica | C | C | R/A | I | C | I |
| Informe final | R | A | C | C | C | I |
| Solicitud DPGA | R/A | I | I | I | I | C |
| Solicitud Digital Square | R/A | C | C | C | C | C |
| Carta OHS-SF | R/A | I | I | I | I | C |

---

## 6. Dependencias críticas

| Dependencia | Impacto si falla | Plan B |
|-------------|------------------|--------|
| Acuerdo con la IPS | No hay piloto | Cambiar de IPS |
| Aprobación de ética | No se pueden usar datos reales | Piloto con datos sintéticos; posponer |
| Conectividad | Telemedicina inviable | Modo offline + llamada telefónica |
| Servidor/VM | No hay on-premise | Nube local o servidor donado |
| HISP Colombia | No hay conector DHIS2 | Exportación CSV manual |
| OpenMRS/PECET | No hay conector OpenMRS | Integración FHIR genérica |
| Comité de ética | No hay validación clínica | Estudio observacional sin intervención |
| Personal de la IPS | Baja adopción | Capacitar a 2 personas por rol |

---

## 7. Riesgos del cronograma

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Retraso en acuerdo con IPS | Media | Alto | Iniciar con 3 candidatas |
| Retraso en ética | Media | Alto | Iniciar en semana 3; usar modelo existente |
| Retraso en conectores | Alta | Medio | Priorizar opción A (agregado) |
| Baja adopción | Media | Alto | Campeones clínicos y soporte en sitio |
| Rotación de personal | Media | Medio | Documentar y capacitar |
| Problemas de conectividad | Media | Alto | Prueba previa y fallback |
| Incidente de seguridad | Baja | Alto | Cerrar brechas antes de datos reales |

---

## 8. Criterios de go/no-go

### Puerta 1 (fin de mes 1)

- [ ] IPS seleccionada y acuerdo firmado.
- [ ] Comité de ética aprobado.
- [ ] Línea base levantada.
- [ ] Plan de seguridad y DPIA.

### Puerta 2 (fin de mes 2)

- [ ] KIN desplegado y estable.
- [ ] Personal capacitado.
- [ ] Seguridad mínima cerrada.
- [ ] Simulación exitosa.

### Puerta 3 (fin de mes 4)

- [ ] Pacientes atendidos ≥ 20.
- [ ] Sin eventos adversos graves.
- [ ] Subtriaje ≤ 15%.
- [ ] Satisfacción ≥ 3,5/5.
- [ ] Conectores en prueba.

### Puerta 4 (fin de mes 6)

- [ ] Pacientes atendidos ≥ 40.
- [ ] Municipios cubiertos = 2.
- [ ] Métricas de éxito cumplidas (ver `07-metricas-piloto.md`).
- [ ] Informe final y plan de sostenibilidad.
- [ ] Decisión de continuidad.

---

## 9. Entregables consolidados

| # | Entregable | Mes |
|---|------------|-----|
| E1 | Lista larga y matriz de evaluación | 1 |
| E2 | Acuerdo de piloto | 1 |
| E3 | Protocolo de validación clínica | 1 |
| E4 | Aprobación de ética | 1 |
| E5 | Línea base | 1 |
| E6 | Plan de seguridad y DPIA | 1 |
| E7 | Infraestructura on-premise | 2 |
| E8 | Sistema operativo | 2 |
| E9 | Material de capacitación | 2 |
| E10 | Manual de administrador | 2 |
| E11 | Evidencia de cierre de seguridad | 2 |
| E12 | Acta de simulación | 2 |
| E13 | Primer reporte mensual | 3 |
| E14 | Registro de incidencias y ajustes | 3 |
| E15 | Notas cualitativas | 3 |
| E16 | Acta de seguridad | 3 |
| E17 | Punto satélite operativo | 4 |
| E18 | Mapeo DHIS2 y conector en prueba | 4 |
| E19 | Mapeo OpenMRS y conector en prueba | 4 |
| E20 | Reporte mensual | 4 |
| E21 | Reporte de validación DHIS2 | 5 |
| E22 | Reporte de validación OpenMRS | 5 |
| E23 | Informe de calidad de datos | 5 |
| E24 | Informe de validación clínica intermedia | 5 |
| E25 | Informe cualitativo | 5 |
| E26 | Informe de costos | 5 |
| E27 | Informe final | 6 |
| E28 | Plan de sostenibilidad | 6 |
| E29 | Presentación a actores | 6 |
| E30 | Solicitudes DPGA/Digital Square/OHS-SF | 6 |
| E31 | Lecciones aprendidas | 6 |
| E32 | Backlog de producto | 6 |

---

## 10. Supuestos

- La IPS tiene conectividad mínima y servidor/VM.
- La IPS designa un líder clínico y un líder técnico.
- El comité de ética aprueba el protocolo en el mes 1.
- HISP Colombia y OpenMRS/PECET aceptan al menos una reunión técnica.
- Luis tiene disponibilidad para el piloto.
- No hay cambios regulatorios que afecten el despliegue.

Si un supuesto falla, el cronograma se ajusta y se documenta.

---

*Cronograma en borrador. Las fechas son relativas y dependen de la disponibilidad de la IPS, la universidad y las organizaciones aliadas.*
