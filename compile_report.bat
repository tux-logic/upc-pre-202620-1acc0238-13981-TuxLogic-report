@echo off
setlocal enabledelayedexpansion

echo =======================================================
echo Compilando informe_final.pdf con Pandoc y Typst...
echo =======================================================

:: Resolver rutas portables de Pandoc y Typst en el perfil actual o sistema
if exist "%LOCALAPPDATA%\Pandoc" set "PATH=%LOCALAPPDATA%\Pandoc;%PATH%"
if exist "%ProgramFiles%\Pandoc" set "PATH=%ProgramFiles%\Pandoc;%PATH%"
if exist "%LOCALAPPDATA%\Microsoft\WindowsApps" set "PATH=%LOCALAPPDATA%\Microsoft\WindowsApps;%PATH%"
for /d %%D in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\Typst.Typst*") do (
    for /d %%S in ("%%~fD\typst-*") do (
        set "PATH=%%~fS;%PATH%"
    )
)
for /d %%D in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\JohnMacFarlane.Pandoc*") do (
    for /d %%S in ("%%~fD\pandoc-*") do (
        set "PATH=%%~fS;%PATH%"
    )
)

pandoc --template=typst/template.typ ^
  typst/01-cover.md ^
  typst/02-report-version-log.md ^
  typst/03-project-report-collaboration-insights.md ^
  typst/04-student-outcome.md ^
  typst/05-smart-goals.md ^
  typst/06-content.md ^
  typst/07-startup-profile.md ^
  typst/08-solution-profile.md ^
  typst/09-target-segments.md ^
  typst/10-competitors.md ^
  typst/11-interviews.md ^
  typst/12-needfinding.md ^
  typst/13-requirements-specification.md ^
  typst/14-strategic-level-domain-driven-design.md ^
  typst/15-tactical-level-domain-driven-design.md ^
  typst/16-solution-ui-ux-design.md ^
  typst/17-product-implementation-and-validation.md ^
  typst/18-conclusions-and-recommendations.md ^
  typst/19-references.md ^
  typst/20-appendices.md ^
  -o informe_final.pdf --pdf-engine=typst

if %ERRORLEVEL% EQU 0 (
    echo =======================================================
    echo [EXITO] informe_final.pdf generado correctamente.
    echo =======================================================
) else (
    echo =======================================================
    echo [ERROR] Hubo un error al compilar el informe.
    echo =======================================================
)
exit /b %ERRORLEVEL%
