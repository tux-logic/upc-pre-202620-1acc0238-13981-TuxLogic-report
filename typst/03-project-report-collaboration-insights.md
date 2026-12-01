```{=typst}
== Project Report Collaboration Insights

Esta sección documenta la infraestructura de repositorios, la metodología de trabajo colaborativo, la distribución del esfuerzo del equipo *TuxLogic* y las métricas finales de contribución registradas en la organización de GitHub al cierre del proyecto (*ShiftIq*).

#v(0.5em)
=== 1. Enlaces a Repositorios Oficiales del Proyecto

El desarrollo del ecosistema *ShiftIq* se gestiona bajo la organización oficial en GitHub:  
#text(weight: "bold", fill: rgb("#1e3a8a"))[Organización de GitHub:] #link("https://github.com/tux-logic")[https://github.com/tux-logic]

Como se resume en la *Tabla 1*, la organización centraliza los repositorios oficiales para el informe del proyecto, la landing page comercial, la plataforma backend y los dos aplicativos móviles completados al cierre del Sprint 3:

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 1] \
  #text(style: "italic")[Repositorios oficiales de la organización TuxLogic en GitHub]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (22%, 38%, 40%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 7pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Repositorio]],
    [#text(fill: white, weight: "bold")[Descripción / Propósito]],
    [#text(fill: white, weight: "bold")[Enlace Público]],
  ),
  [*Project Report*], [Informe académico oficial en formato Markdown (GFM) y Typst PDF.], [#link("https://github.com/tux-logic/upc-pre-202620-1acc0238-13981-TuxLogic-report.git")[https://github.com/tux-logic/upc-pre-202620-1acc0238-13981-TuxLogic-report.git]],
  [*Landing Page*], [Sitio web comercial e informativo del producto ShiftIq.], [#link("https://github.com/tux-logic/Shiftiq-Landing-Page.git")[https://github.com/tux-logic/Shiftiq-Landing-Page.git]],
  [*Backend API*], [Plataforma backend en arquitectura de Monolito Modular estructurada bajo Domain-Driven Design (7 Bounded Contexts + Shared Kernel y Analytics), con límites desacoplados que facilitan una futura evolución modular.], [#link("https://github.com/tux-logic/shiftiq-platform.git")[https://github.com/tux-logic/shiftiq-platform.git]],
  [*ShiftIQ Workshop App (Flutter - B2B)*], [Aplicación móvil multiplataforma para dueños y mecánicos de talleres automotrices (Segmento 1).], [#link("https://github.com/tux-logic/shiftiq-mobile-app-flutter")[https://github.com/tux-logic/shiftiq-mobile-app-flutter]],
  [*ShiftIQ Driver App (Kotlin nativo - B2C)*], [Aplicación móvil nativa en Kotlin con Jetpack Compose para conductores particulares (Segmento 2).], [#link("https://github.com/tux-logic/shiftiq-mobile-app")[https://github.com/tux-logic/shiftiq-mobile-app]],
)
]
#v(0.5em)

=== 2. Explicación del Proceso de Colaboración y Metodología Git

Para garantizar una trazabilidad rigurosa durante todo el ciclo del proyecto (Sprints 1, 2 y 3), el trabajo se rigió bajo las siguientes prácticas de ingeniería de software:

1. *Estrategia de Ramificación (Gitflow):*
   - `main`: Rama de producción donde residen las versiones estables y releases publicados (`v0.1.0`, `v0.2.0`).
   - `develop`: Rama principal de integración continua donde se consolidaron los avances de cada sprint.
   - Ramas de características (`feature/<nombre-caracteristica>`): Ramas aisladas para el desarrollo de funcionalidades, correcciones y secciones del informe.

2. *Control de Calidad mediante Pull Requests (PRs):*
   - Todo cambio hacia `develop` y `main` pasó por revisión de pares (*Peer Code Review*) mediante Pull Requests en GitHub.
   - Verificación automatizada mediante GitHub Actions, pruebas unitarias y compilación limpia del informe PDF con Pandoc y Typst.

3. *Estándar de Commits (Conventional Commits):*
   - Todos los integrantes aplicaron mensajes estructurados con prefijos estandarizados (`feat`, `fix`, `docs`, `test`, `ci`, `chore`), asegurando una auditoría clara en los cinco repositorios.

#v(0.5em)
=== 3. Demostración de Participación y Aportes del Equipo

Como se detalla en la *Tabla 2*, los 5 integrantes del equipo *TuxLogic* participaron activamente desde el levantamiento de requerimientos hasta el cierre del Sprint 3:

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 2] \
  #text(style: "italic")[Distribución de roles y aportes acumulados del equipo TuxLogic (AV1 -- Trabajo Final)]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (21%, 13%, 18%, 48%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 6pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Estudiante]],
    [#text(fill: white, weight: "bold")[Código]],
    [#text(fill: white, weight: "bold")[Rol Principal]],
    [#text(fill: white, weight: "bold")[Aportes Acumulados al Proyecto e Informe]],
  ),
  [*Machacca Soto, Aldo Jeanfranco*], [u202419485], [Backend & Flutter Lead], [Arquitectura DDD (Context Mapping, Bounded Contexts Tácticos), Modelado C4, Pipeline Typst/SVG, evolución del backend (`shiftiq-platform`), liderazgo de Flutter en Sprint 3 (Portal de Clientes, Mercado Pago, biometría, horarios, i18n) y publicación de releases `v0.1.0` y `v0.2.0`.],
  [*Mamani Vilca, Alan Jaivi*], [u20241e299], [Scrum & Mobile CI/CD Lead], [Entrevistas B2B, EventStorming, Bounded Context Canvases, planificación y gestión Scrum en Jira (Sprints 1, 2 y 3), liderazgo inicial de Flutter en Sprint 2, automatización de pipelines CI/CD en GitHub Actions y despliegues en Firebase App Distribution (`1.0.18-develop` y `1.0.5-develop`).],
  [*Mallqui Vilca, Dhilsen Armil*], [U202319440], [QA, Design & Android Dev], [Needfinding, Empathy Maps, User Personas, Impact Mapping, diseño y despliegue de Landing Page en Vercel y Docker, módulo de inventario en Kotlin, mapas interactivos MapLibre con coordenadas reales y videos demostrativos del producto.],
  [*Ramos Hinostroza, Diego Antonio*], [u202224130], [UI/UX, Android & QA Lead], [Startup/Solution Profile, Target Segments, wireframes, mockups y prototipo en Figma, desarrollo móvil Android (IAM/OTP, Mi Garaje, talleres), validación de suites de pruebas unitarias (`flutter test` y Gradle) y alineación de DTOs en ambos repositorios móviles.],
  [*Vidal Malaga, Jareth Beycker*], [u202316878], [Product Owner & Android Lead], [Análisis competitivo, SWOT, Product Backlog (60 User Stories), guías de estilo y arquitectura de información, liderazgo de ShiftIQ Driver App en Kotlin (Mi Garaje, vehículo principal, diagnóstico demostrativo DTC, i18n ES/EN, paridad multi-rol y promoción a `main`).],
)
]
#v(0.5em)

=== 4. Métricas de Colaboración y Analíticos de GitHub (Cierre del Proyecto)

A través de las herramientas de analítica de GitHub (*Insights / Contributors*), se constata la participación sostenida de todo el equipo a lo largo de los Sprints 1, 2 y 3 hasta el cierre del Trabajo Final, tal como se muestra en la *Figura 1* y en las métricas consolidadas de los repositorios móviles en la Sección 4.2.3.9:

#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-1/collaboration/github-insights.png", width: 92%),
    caption: [Analíticos de colaboración de GitHub e historial de contribuciones del equipo TuxLogic.]
  )
]
#v(0.4em)

==== Resumen Consolidado de Actividad al Cierre del Proyecto (Sprints 1 -- 3):
- *Repositorio del Informe (`upc-pre-202620-1acc0238-13981-TuxLogic-report`):* *297 commits acumulados* en `develop` con aportes de los 5 integrantes (`MarkOne-dev`: 118, `Alan Mamani`: 91, `Jareth Vidal`: 43, `Diego Ramos`: 29, `DhilsenDevs / Dhilsen18`: 16).
- *Aplicaciones Móviles (Cierre Sprint 3):* 6 Pull Requests cerrados y 18 ejecuciones de CI/CD en *Flutter* (`shiftiq-mobile-app-flutter`, deploy `1.0.18-develop (18)`), y 24 Pull Requests cerrados con participación de los 5 integrantes en *Kotlin* (`shiftiq-mobile-app`, deploy `1.0.5-develop (5)`).
- *Nivel de Participación:* Los 5 miembros del equipo registran aportes sostenidos en código fuente, pruebas automatizadas, despliegues en la nube y documentación final.

#v(0.5em)
=== 5. Avance Acumulativo del Proyecto

La documentación del informe cubre de manera integral todos los hitos completados por el equipo:
- *Entrega AV1 / Primer Hito (30/08/2026 - 16/09/2026):* Definición de la startup, problemática, investigación cualitativa de usuarios y mercado, catálogo de requerimientos con 60 historias de usuario, diagramas de Impact Mapping, modelado EventStorming, Bounded Context Canvases, Context Mapping, Arquitectura C4 y compilación nativa en Typst (`v1.0` -- `v1.13`).
- *Entrega TB1 / Segundo Hito (Sprint 1: 17/09/2026 - 10/10/2026):* Desarrollo y publicación de la Landing Page en Vercel, contenedorización y despliegue del Backend RESTful API en Render Cloud, pruebas unitarias con JUnit y documentación interactiva con OpenAPI/Swagger (`v2.0` -- `v2.1`).
- *Entrega AV2 / Tercer Hito (Sprint 2: 12/10/2026 - 15/11/2026):* Evolución del backend y desarrollo móvil dual con la aplicación Flutter para talleres (B2B) y la aplicación Kotlin nativa con Jetpack Compose para conductores (B2C), distribución inicial `0.1.0 (1)` en Firebase App Distribution, entrevistas de validación y evaluaciones de usabilidad según las 10 heurísticas de Nielsen (`v2.2` -- `v2.3`).
- *Entrega Final (Sprint 3: 16/11/2026 - 30/11/2026):* Cierre funcional y paridad multi-rol de las dos aplicaciones móviles (Flutter y Kotlin), pagos con Mercado Pago, internacionalización ES/EN, mapas MapLibre, bloqueo biométrico, pruebas unitarias y pipelines CI/CD automatizados en GitHub Actions hacia Firebase App Distribution (`1.0.18-develop (18)` en Flutter y `1.0.5-develop (5)` en Kotlin) (`v3.0`).
```
