# Historia de Licencias — KIN Medical

Este documento registra la evolución del licenciamiento del proyecto y la separación
del repositorio de KIN Medical respecto del repositorio histórico de KIN Platform.

## 1. Publicación inicial

La versión inicial **v1.0.0** (commit `c0c786c`) se publicó bajo la **GNU Affero General
Public License v3.0 (AGPL-3.0)**. El texto íntegro de esa licencia se conserva en
[`LICENSE-AGPL`](LICENSE-AGPL).

## 2. Derechos ya concedidos

La separación del repositorio **no revoca ni modifica** los derechos y licencias ya
otorgados de forma irrevocable sobre versiones publicadas con anterioridad. Quien haya
recibido o utilizado una versión anterior bajo AGPL-3.0 conserva los derechos que esa
licencia le reconoce, conforme a sus términos.

## 3. Separación del repositorio (17 de diciembre de 2026)

Con fecha **17 de diciembre de 2026**, KIN Medical se separa como repositorio propio:

- **Repositorio canónico de KIN Medical:**
  [https://github.com/LuisAIDev/kin-medical](https://github.com/LuisAIDev/kin-medical).
  Desde esta fecha, KIN Medical se publica y mantiene en dicho repositorio.
- **Repositorio histórico `kin-platform`:** continúa como proyecto independiente para
  las versiones nuevas de KIN Empresas, sujeto a la licencia comercial o propietaria
  que su titular establezca por escrito.

El subconjunto `platform.*` incluido en este repositorio (engines
reporting/scoring/enterprise) se conserva por dependencia técnica de compilación; está
bajo AGPL-3.0 por herencia de v1.0.0 y será refactorizado en futuras versiones.

## 4. Documentos vigentes

- [`LICENSE`](LICENSE): mapa del modelo dual de KIN Medical.
- [`LICENSE-AGPL`](LICENSE-AGPL): texto oficial de la AGPL-3.0.
- [`README-LICENSING.md`](README-LICENSING.md): alcance y gobernanza del licenciamiento.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): vía comercial de KIN Medical.

---

*Este documento es informativo y no sustituye los textos completos de las licencias ni
los contratos aplicables.*
