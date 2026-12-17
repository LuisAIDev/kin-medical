@echo off
setlocal

if not defined FLYWAY_URL if defined DATABASE_URL set "FLYWAY_URL=%DATABASE_URL%"

if not defined FLYWAY_URL (
  echo ERROR: Defina FLYWAY_URL ^(o DATABASE_URL^) en el entorno. >&2
  exit /b 1
)
if not defined FLYWAY_USER (
  echo ERROR: Defina FLYWAY_USER en el entorno. >&2
  exit /b 1
)
if not defined FLYWAY_PASSWORD (
  echo ERROR: Defina FLYWAY_PASSWORD en el entorno. >&2
  exit /b 1
)

cd /d "%~dp0"
call mvnw.cmd flyway:migrate "-Dflyway.url=%FLYWAY_URL%" "-Dflyway.user=%FLYWAY_USER%" "-Dflyway.password=%FLYWAY_PASSWORD%"