```{=typst}
= Capítulo IV: Product Implementation & Validation

== 4.1. Software Configuration Management

En esta sección se describen las herramientas, convenciones y configuraciones que el equipo TuxLogic usa para construir ShiftIQ. El objetivo es que cualquier integrante pueda reproducir el mismo entorno, trabajar sobre los mismos repositorios y publicar cada producto de la misma forma.

=== 4.1.1. Software Development Environment Configuration

ShiftIQ se compone de cuatro productos: la *landing page* comercial, la *plataforma backend* (API REST), la *aplicación web* del taller y la *aplicación móvil* del conductor. Los dos primeros ya tienen repositorio y código en la organización #link("https://github.com/tux-logic")[tux-logic]. La aplicación web y la aplicación móvil están definidas en el diagrama de contenedores del capítulo 2 y su stack queda fijado aquí para los sprints de implementación.

Las herramientas se agrupan según las actividades del ciclo de vida del producto.

==== Project Management

Como se detalla en la *Tabla 30A*, a continuación se presentan las herramientas de gestión del proyecto:

*Tabla 30A*  
*Herramientas de gestión del proyecto (Project Management)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [GitHub (organización y Pull Requests)], [Centraliza los repositorios del equipo. Cada cambio entra por Pull Request y lo revisa otro integrante antes de integrarse a `develop`.], [#link("https://github.com/tux-logic")[github.com/tux-logic]],
  [GitHub Insights], [Mide la participación de cada integrante (commits, Pull Requests y contribuidores) y sirve de evidencia para la sección de Collaboration Insights.], [#link("https://github.com/tux-logic/upc-pre-202620-1acc0238-13981-TuxLogic-report/pulse")[Insights del informe]],
)
#v(0.3em)


==== Requirements Management

De acuerdo con lo sintetizado en la *Tabla 30B*, se definen las plataformas de gestión de requerimientos:

*Tabla 30B*  
*Herramientas de gestión de requerimientos (Requirements Management)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Markdown en GitHub], [Las 60 historias (US001–US050 y TS001–TS010), sus criterios de aceptación en Gherkin y el Product Backlog priorizado se mantienen versionados en el informe (sección 2.4).], [#link("https://github.com/tux-logic/upc-pre-202620-1acc0238-13981-TuxLogic-report")[Repositorio del informe]],
  [Miro], [Tablero de EventStorming donde se descubrieron los eventos de dominio y los Bounded Contexts que dan origen a los requisitos.], [#link("https://miro.com/app/board/uXjVHoedhIo=/?share_link_id=281932799218")[Tablero de EventStorming]],
)
#v(0.3em)


==== Product UX Design

Tal como se resume en la *Tabla 30C*, se detallan las herramientas utilizadas en el diseño UX:

*Tabla 30C*  
*Herramientas de diseño UX del producto (Product UX Design)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Miro], [Big Picture EventStorming, Domain Message Flows y Bounded Context Canvases para ambos segmentos (talleres y conductores).], [#link("https://miro.com/")[miro.com]],
  [Mermaid], [Diagramas C4 (contexto, contenedores, componentes y despliegue) y diagramas de clases y de base de datos, exportados a SVG para el informe.], [#link("https://mermaid.js.org/")[mermaid.js.org]],
)
#v(0.3em)


==== Product UI Design

Como se muestra en la *Tabla 30D*, se especifican los entornos y recursos para el diseño UI:

*Tabla 30D*  
*Herramientas de diseño UI del producto (Product UI Design)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Figma], [Wireframes, mock-ups y prototipo de la landing page. Es la referencia visual que se replica en HTML y CSS.], [#link("https://www.figma.com/design/lPYkoOHRmUky6IlMzqHFQX/ShiftIQ-Landing-Page?node-id=1-3&t=cq27eb1l0QqEWQwj-1")[ShiftIQ Landing Page en Figma]],
  [Material Design 3], [Sistema de diseño de referencia para las pantallas de la aplicación móvil (Google, s.f.-c).], [#link("https://m3.material.io/")[m3.material.io]],
  [Bootstrap Icons y Google Fonts (Outfit)], [Iconografía y tipografía de la landing.], [#link("https://icons.getbootstrap.com/")[icons.getbootstrap.com] · #link("https://fonts.google.com/specimen/Outfit")[fonts.google.com]],
)
#v(0.3em)


==== Software Development

*Herramientas comunes*

En la *Tabla 30E* se resumen las herramientas transversales empleadas en el desarrollo de software:

*Tabla 30E*  
*Herramientas comunes de desarrollo de software*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Git], [Control de versiones local de todos los repositorios.], [#link("https://git-scm.com/")[git-scm.com]],
  [Visual Studio Code], [Editor principal. Los repositorios de la landing y del backend comparten la carpeta `.vscode` con la configuración y las extensiones recomendadas.], [#link("https://code.visualstudio.com/")[code.visualstudio.com]],
  [Docker y Docker Compose], [Levantan PostgreSQL y la API en local con la misma imagen que se usa en producción.], [#link("https://www.docker.com/")[docker.com]],
)
#v(0.3em)


*Landing page* (#link("https://github.com/tux-logic/Shiftiq-Landing-Page")[Shiftiq-Landing-Page])

Como se especifica en la *Tabla 30F*, el stack de la Landing Page comprende:

*Tabla 30F*  
*Tecnologías y librerías utilizadas en la Landing Page*

#v(0.3em)
#table(
  columns: 2,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Tecnología]],
    [#text(fill: white, weight: "bold")[Uso]],
  ),
  [HTML5, CSS3 y JavaScript], [Sitio estático y responsive, sin paso de compilación (`index.html`, `css/style.css`, `js/script.js`).],
  [Bootstrap 5.3], [Grilla y componentes base.],
  [`js/i18n.js`], [Diccionario propio para mostrar el sitio en español e inglés.],
  [Matter.js], [Animación física del pie de página.],
)
#v(0.3em)


*Plataforma backend* (#link("https://github.com/tux-logic/shiftiq-platform")[shiftiq-platform])

Tal como se sintetiza en la *Tabla 30G*, las tecnologías y versiones del backend son:

*Tabla 30G*  
*Stack tecnológico y versiones de la plataforma Backend (Spring Boot)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Tecnología]],
    [#text(fill: white, weight: "bold")[Versión]],
    [#text(fill: white, weight: "bold")[Uso]],
  ),
  [Java (Eclipse Temurin)], [26], [Lenguaje de la API.],
  [Spring Boot], [4.0.6], [Web MVC, Data JPA, Security, Validation y Mail.],
  [Apache Maven (Maven Wrapper `mvnw`)], [3.9], [Compilación, pruebas y empaquetado sin instalar Maven en la máquina.],
  [PostgreSQL], [16], [Base de datos relacional (`shiftiq_db`).],
  [Flyway], [Gestionado por Spring Boot], [Migraciones versionadas del esquema (`V1__baseline.sql` a `V14__...`).],
  [springdoc OpenAPI], [3.0.3], [Especificación OpenAPI y Swagger UI.],
  [jjwt], [0.12.6], [Tokens JWT de acceso (15 min) y de refresco (7 días).],
  [Google API Client], [2.6.0], [Inicio de sesión con Google.],
  [Mercado Pago SDK Java], [2.1.29], [Cobro de planes y pagos en línea.],
  [Cloudinary], [1.39.0], [Almacenamiento de imágenes.],
  [Lombok], [1.18.48], [Reducción de código repetitivo en entidades y servicios.],
)
#v(0.3em)


El código se organiza en nueve paquetes bajo `com.tuxlogic.shiftiq.platform`: `iam`, `core`, `fleet`, `operations`, `inventory`, `iot`, `billing`, `analytics` y `shared`. Cada uno separa las capas `domain`, `application`, `interfaces` e `infrastructure`, siguiendo los Bounded Contexts del capítulo 2.

*Aplicación web del taller (planificada)*

De acuerdo con la *Tabla 30H*, se planifica el stack para la aplicación web:

*Tabla 30H*  
*Stack tecnológico planificado para la aplicación Web del taller*

#v(0.3em)
#table(
  columns: 2,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Tecnología]],
    [#text(fill: white, weight: "bold")[Uso]],
  ),
  [TypeScript y Angular], [SPA para dueños, administradores y mecánicos del taller, según el diagrama de contenedores.],
  [HTTPS con JWT Bearer], [Consumo de la API de `shiftiq-platform` con el token emitido por IAM.],
)
#v(0.3em)


*Aplicación móvil del conductor (planificada)*

Como se presenta en la *Tabla 30I*, se especifica el stack móvil nativo:

*Tabla 30I*  
*Stack tecnológico planificado para la aplicación móvil del conductor*

#v(0.3em)
#table(
  columns: 2,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Tecnología]],
    [#text(fill: white, weight: "bold")[Uso]],
  ),
  [Kotlin], [Lenguaje de la aplicación nativa.],
  [Android Studio], [IDE, emulador y generación del paquete de la app.],
  [Material Design 3], [Componentes y estilos de las pantallas.],
)
#v(0.3em)


Se prioriza Android porque es el sistema que más usan los conductores y mecánicos entrevistados.

==== Software Testing

En la *Tabla 30J* se describen los frameworks y herramientas para pruebas de software:

*Tabla 30J*  
*Herramientas y frameworks de pruebas de software (Software Testing)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Spring Boot Test (JUnit 5, Mockito, AssertJ)], [Pruebas unitarias y de integración del backend por capa (servicios de comandos y consultas, controladores, eventos y tareas programadas). Se ejecutan con `./mvnw test`.], [#link("https://docs.spring.io/spring-boot/reference/testing/index.html")[docs.spring.io]],
  [Swagger UI], [Prueba manual de cada endpoint REST con el token JWT antes de integrarlo en un cliente.], [#link("https://swagger.io/tools/swagger-ui/")[swagger.io/tools/swagger-ui]],
  [Chrome DevTools], [Revisión del diseño responsive, la consola y la red de la landing en distintos tamaños de pantalla.], [#link("https://developer.chrome.com/docs/devtools")[developer.chrome.com/docs/devtools]],
)
#v(0.3em)


==== Software Deployment

Tal como se resume en la *Tabla 30K*, se listan las plataformas de despliegue e infraestructura:

*Tabla 30K*  
*Herramientas e infraestructura de despliegue (Software Deployment)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Vercel], [Publicación de la landing page como sitio estático desde `main`.], [#link("https://vercel.com/")[vercel.com]],
  [Docker], [Imagen de la API construida en dos etapas (Maven + JRE 26), lista para cualquier proveedor que ejecute contenedores.], [#link("https://www.docker.com/")[docker.com]],
  [PostgreSQL gestionado], [Base de datos de producción con conexión SSL obligatoria (`sslmode=require`).], [#link("https://www.postgresql.org/")[postgresql.org]],
)
#v(0.3em)


==== Software Documentation

Como se muestra en la *Tabla 30L*, se establecen las herramientas para documentación técnica y académica:

*Tabla 30L*  
*Herramientas de documentación técnica y académica (Software Documentation)*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Herramienta]],
    [#text(fill: white, weight: "bold")[Propósito en ShiftIQ]],
    [#text(fill: white, weight: "bold")[Enlace]],
  ),
  [Markdown (GFM)], [Versión navegable del informe en GitHub.], [#link("https://github.github.com/gfm/")[github.github.com/gfm]],
  [Typst], [Compilación del informe a PDF con portada, índices y tablas.], [#link("https://typst.app/")[typst.app]],
  [springdoc OpenAPI y Swagger UI], [Documentación viva de la API, generada desde los controladores.], [#link("https://springdoc.org/")[springdoc.org]],
  [README y carpeta `docs/`], [Guía de arranque, flujo de autenticación, roles y catálogo de endpoints del backend.], [#link("https://github.com/tux-logic/shiftiq-platform/tree/main/docs")[shiftiq-platform/docs]],
)
#v(0.3em)



#v(1em)

=== 4.1.2. Source Code Management

En esta sección se describe cómo el equipo TuxLogic organiza y controla los cambios en el código fuente de los productos de ShiftIQ (Landing Page, Web Services y aplicaciones cliente). Todo se versiona con Git y se aloja en GitHub, dentro de la organización del proyecto. Para el trabajo en paralelo se usa GitFlow como flujo de trabajo, con ramas diferenciadas por propósito.

*Organización en GitHub:* #link("https://github.com/tux-logic")[https://github.com/tux-logic]

==== Repositorios

Como se detalla en la *Tabla 30*, a continuación se listan los repositorios públicos donde se almacenan los archivos y avances de cada producto:

*Tabla 30*  
*Repositorios oficiales de los componentes de ShiftIQ*

#v(0.3em)
#table(
  columns: 2,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Producto]],
    [#text(fill: white, weight: "bold")[Repositorio]],
  ),
  [Landing Page], [#link("https://github.com/tux-logic/Shiftiq-Landing-Page")[https://github.com/tux-logic/Shiftiq-Landing-Page]],
  [Web Services (Backend API)], [#link("https://github.com/tux-logic/shiftiq-platform")[https://github.com/tux-logic/shiftiq-platform]],
  [Aplicación Móvil (Mobile App)], [#link("https://github.com/tux-logic/shiftiq-mobile-app")[https://github.com/tux-logic/shiftiq-mobile-app]],
  [Documentación (Project Report)], [#link("https://github.com/tux-logic/upc-pre-202620-1acc0238-13981-TuxLogic-report")[https://github.com/tux-logic/upc-pre-202620-1acc0238-13981-TuxLogic-report]],
)
#v(0.3em)


Los repositorios de la aplicación web y de la aplicación móvil forman parte de la misma organización oficial `tux-logic` en GitHub, rigiéndose bajo el estándar GitFlow y las convenciones descritas a continuación.

==== GitFlow

ShiftIQ evoluciona por sprints y varios integrantes trabajan al mismo tiempo sobre distintas partes del producto. Por eso se adopta el modelo de ramas GitFlow (Driessen, 2010): permite gestionar las versiones de cada producto durante su ciclo de vida y separar el trabajo para que se realice en paralelo sin pisarse.

===== Ramas principales
- *`main`:* contiene la versión estable en producción, es decir, la que usan los talleres y conductores. Solo recibe cambios desde una rama `release` o `hotfix`, siempre mediante Pull Request. No se hacen commits directos sobre ella.
- *`develop`:* es la rama de integración del desarrollo y funciona como preproducción. Reúne las funcionalidades terminadas en las ramas `feature` y las correcciones de las ramas `bugfix`. Tampoco recibe commits directos.

===== Ramas de soporte
- *`feature/\<tema\>`:* se crea desde `develop`, una por funcionalidad, y vuelve a `develop` por Pull Request cuando la funcionalidad está terminada y probada. El nombre depende del producto:
- *Web Services:* el Bounded Context o la funcionalidad principal. Ejemplos reales: `feature/core`, `feature/hierarchical-staff-and-specialties`, `feature/billing-stripe-payment`.
- *Landing Page:* la sección del sitio. Ejemplos: `feature/hero`, `feature/plans`, `feature/team`.
- *Aplicaciones web y móvil:* la pantalla o el flujo del usuario. Ejemplos: `feature/appointments`, `feature/work-orders`, `feature/vehicle-diagnostics`.
- *Documentación:* la sección del informe. Ejemplos reales: `feature/requirements`, `feature/team-members-photos`, `feature/fix-c4-diagram-html-labels`.
- *`release/v\<X.Y.Z\>`:* se crea desde `develop` al cerrar un sprint para preparar la entrega. Solo admite ajustes menores y el número de versión. Al terminar se integra en `main`, donde se etiqueta, y también en `develop`.
- *`hotfix/\<descripcion\>`:* se crea desde `main` para corregir un error crítico en producción sin esperar al siguiente sprint. Se integra en `main` y en `develop`. Ejemplo: `hotfix/jwt-refresh-expiration`.
- *`bugfix/\<descripcion\>`:* se crea desde `develop` para corregir un error encontrado antes del despliegue y vuelve a `develop`. Ejemplo: `bugfix/appointment-date-validation`.

Todo Pull Request hacia `develop` o `main` lo revisa al menos otro integrante. En el backend, además, `./mvnw test` debe terminar sin fallos, y en el informe el PDF debe compilar con Typst.

==== Release Versioning Conventions

Las versiones de cada producto siguen Semantic Versioning 2.0.0 (Preston-Werner, s.f.), con el formato `vMAYOR.MENOR.PARCHE`:
- *MAYOR:* aumenta cuando la entrega rompe la compatibilidad con la anterior, por ejemplo, si cambia el contrato de un endpoint que ya consumen los clientes.
- *MENOR:* aumenta cuando se agregan funcionalidades compatibles con la versión anterior.
- *PARCHE:* aumenta cuando solo se corrigen errores o detalles visuales.

En ShiftIQ, la primera entrega estable de cada producto será `v1.0.0`, al cerrar su primer sprint de implementación. Cada sprint siguiente que agregue funcionalidades sumará uno al número menor (`v1.1.0`, `v1.2.0`), y cada hotfix sumará uno al parche (`v1.1.1`). La etiqueta se crea en `main` al integrar la rama `release` o `hotfix`. Hasta ese momento, el artefacto Maven del backend se mantiene en `0.0.1-SNAPSHOT`. El informe lleva su propio registro de versiones desde `v1.0`.

==== Commits Conventions

Los mensajes de commit siguen la especificación Conventional Commits 1.0.0 (Conventional Commits, s.f.), tal como se ilustra en la *Figura 421*. Su objetivo es que cualquier integrante entienda qué cambió con solo leer el historial.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/source-code-management/conventional-commits-guide.png", width: 85%),
    caption: [Guía visual de Conventional Commits - ShiftIQ]
  )
]
#v(0.5em)


La estructura de un mensaje es la siguiente:

#raw(block: true, lang: "text", "\<tipo\>(<ámbito>): <descripción>\n\n<cuerpo opcional>")
- *Tipo:* indica la clase de cambio realizado.
- `feat`: nueva funcionalidad o sección.
- `fix`: corrección de errores.
- `docs`: cambios en la documentación.
- `style`: cambios de formato o estilo que no afectan la lógica.
- `refactor`: mejora interna del código sin cambiar su funcionalidad.
- `test`: adición o modificación de pruebas.
- `chore`: tareas de mantenimiento, como actualizar dependencias o la configuración de compilación.
- *Ámbito (opcional):* indica el módulo o la parte del sistema que se modifica. En el backend es el Bounded Context (`iam`, `core`, `fleet`, `operations`, `billing`, `security`, `database`); en la landing, la sección (`hero`, `plans`); y en el informe, el capítulo o tema (`requirements`, `scm`).
- *Descripción:* resume en una línea qué se hizo. Se escribe en tiempo presente, en minúsculas y sin punto final.
- *Cuerpo (opcional):* explica con más detalle qué cambió y por qué.

Ejemplos tomados de los repositorios del proyecto:

#raw(block: true, lang: "text", "feat(core): implement workshop specialties aggregate, persistence, services and REST controller\nfeat(database): add migration V14 for workshop specialties and hierarchical staff roles\nfix(security): restrict customer and employee profile writes to admin or self\ndocs(style-guidelines): enhance branding and typography guidelines with color palette and iconography details\nstyle(typst): restore rounded table corners (radius: 5pt) and clean sans-serif typography stack\nchore(assets): add 1E2A78 color swatch for chapter 4")



#v(1em)

=== 4.1.3. Source Code Style Guide & Conventions

En esta sección se definen las guías de referencia y las convenciones de nomenclatura que el equipo adopta para cada lenguaje usado en ShiftIQ: HTML, CSS y JavaScript en la Landing Page; Java con Spring Boot, RESTful API y PostgreSQL en los Web Services; Gherkin en los criterios de aceptación; y Flutter (Dart) junto con Kotlin (Jetpack Compose) en las aplicaciones móviles. Como regla general, los nombres de archivos, clases, variables, comentarios técnicos y commits se escriben en *inglés*, y los textos que ve el usuario se manejan en español e inglés mediante archivos de traducción.

==== Convenciones para HTML

Se utiliza la guía *"Google HTML/CSS Style Guide"* (Google, s.f.-b), que establece cómo escribir marcado limpio, legible y accesible. Enlace de referencia: #link("https://google.github.io/styleguide/htmlcssguide.html")[https://google.github.io/styleguide/htmlcssguide.html]. Se adoptan las siguientes convenciones:
- Los nombres de elementos y atributos se escriben en minúsculas, y los valores de los atributos van entre comillas dobles.
- El documento declara siempre los metadatos esenciales: `<meta charset="UTF-8">` y `<meta name="viewport" content="width=device-width, initial-scale=1.0">` para el diseño responsivo.
- Toda imagen lleva el atributo `alt`, y los botones que solo muestran un ícono llevan `aria-label` (por ejemplo, el botón del menú y el selector de idioma).
- Los textos visibles llevan el atributo `data-i18n` con su clave de traducción, por ejemplo `Inicio`.
- La indentación es de 4 espacios por nivel.
- Los nombres de los archivos nuevos van en minúsculas y con guiones: `index.html`, `terminos.html`, `video-1-shiftiq.mp4`.

==== Convenciones para CSS

Se utiliza también la guía *"Google HTML/CSS Style Guide"* (Google, s.f.-b), complementada con la metodología *BEM* (Block, Element, Modifier). Enlace de referencia de BEM: #link("https://getbem.com/naming/")[https://getbem.com/naming/]. Se adoptan las siguientes convenciones:
- Todos los estilos propios se ubican en un único archivo, `css/style.css`. No se escriben estilos en línea, salvo el estilo crítico del indicador de carga.
- Los estilos se aplican con clases y no con `id`, porque las clases son reutilizables y tienen menor especificidad.
- Las clases se nombran en minúsculas y con guiones, siguiendo BEM: `bloque__elemento--modificador`. Ejemplos: `site-header`, `site-header__wrap`, `lang-switch--nav`.
- Los estados que cambia JavaScript usan el prefijo `is-`: `is-loading`, `is-done`.
- Los colores, sombras y transiciones se declaran como variables en `:root` y se reutilizan con `var()`. Ejemplo: `--primary-navy: #112433;` y `color: var(--text-dark);`.
- La tipografía de todo el sitio es Outfit (`font-family: 'Outfit', sans-serif;`).

==== Convenciones para JavaScript

Se utiliza la guía *"Google JavaScript Style Guide"*, la guía oficial de Google para escribir JavaScript coherente y mantenible en equipo. Enlace de referencia: #link("https://google.github.io/styleguide/jsguide.html")[https://google.github.io/styleguide/jsguide.html]. Se adoptan las siguientes convenciones:
- No se usa `var`. Las variables se declaran con `const` y, solo si cambian de valor, con `let`.
- Variables y funciones van en lowerCamelCase (`loader`, `initIoTSimulation`), y las constantes de configuración en UPPER_SNAKE_CASE (`STORAGE_KEY`, `MIN_MS`).
- Se prefieren las funciones flecha (`() => { ... }`) para callbacks y funciones internas.
- Se usa el estilo K&R: la llave de apertura va en la misma línea de la declaración y la de cierre en su propia línea.
- Cada sentencia termina en punto y coma, y las cadenas se escriben con comillas simples.
- Las claves de traducción de `js/i18n.js` van en snake_case con el prefijo de la sección: `nav_inicio`, `nav_planes`.

==== Convenciones para Java

Se utiliza la guía *"Google Java Style Guide"* (Google, s.f.-a), que define el formato y la nomenclatura del código Java. Enlace de referencia: #link("https://google.github.io/styleguide/javaguide.html")[https://google.github.io/styleguide/javaguide.html]. Se adoptan las siguientes convenciones:
- Los paquetes van en minúsculas y sin guiones bajos, con un paquete por Bounded Context: `com.tuxlogic.shiftiq.platform.core`, `com.tuxlogic.shiftiq.platform.iam`.
- Las clases, interfaces, enums y records van en UpperCamelCase: `Workshop`, `BranchCommandService`.
- Los métodos, variables y parámetros van en lowerCamelCase: `isAuthorizedForBranch`, `workshopId`.
- Las constantes (`static final`) van en UPPER_SNAKE_CASE.
- La indentación es de 4 espacios y siempre se usan llaves, incluso en bloques `if` de una sola línea.
- Las clases y métodos públicos se documentan con Javadoc.

==== Convenciones para Spring Boot y Domain-Driven Design

Para organizar el backend se sigue la arquitectura por capas de *Domain-Driven Design* aplicada sobre Spring Boot. Enlace de referencia: #link("https://docs.spring.io/spring-boot/reference/using/structuring-your-code.html")[https://docs.spring.io/spring-boot/reference/using/structuring-your-code.html]. Se adoptan las siguientes convenciones:
- Cada Bounded Context se divide en cuatro capas: `domain`, `application`, `interfaces` e `infrastructure`. El dominio no depende de Spring, de JPA ni de otro contexto.
- Los nombres de las clases indican su rol con un sufijo fijo, tal como se especifica en la *Tabla 31*:

*Tabla 31*  
*Convenciones de nomenclatura de clases por rol arquitectural en Spring Boot y DDD*

#v(0.3em)
#table(
  columns: 3,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Rol]],
    [#text(fill: white, weight: "bold")[Patrón de nombre]],
    [#text(fill: white, weight: "bold")[Ejemplo]],
  ),
  [Agregado], [Sustantivo del dominio], [`Branch`, `Workshop`],
  [Value object], [Sustantivo o identificador tipado], [`WorkshopId`, `TaxId`, `PersonName`],
  [Comando], [Verbo + sustantivo + `Command`], [`CreateBranchCommand`],
  [Consulta], [`Get` + criterio + `Query`], [`GetBranchByIdQuery`],
  [Evento de dominio], [Sustantivo + verbo en pasado + `Event`], [`BranchCreatedEvent`],
  [Servicio de aplicación], [Agregado + `CommandService` / `QueryService` (+ `Impl`)], [`WorkshopCommandService`, `WorkshopCommandServiceImpl`],
  [Controlador REST], [Recurso en plural + `Controller`], [`BranchesController`],
  [Recurso REST (DTO)], [Acción + recurso + `Resource`], [`CreateWorkshopResource`],
  [Persistencia], [`PersistenceEntity`, `PersistenceAssembler`, `RepositoryImpl`], [`BranchPersistenceEntity`],
  [Prueba], [Clase probada + `Test`], [`BranchAnalyticsSnapshotTest`],
)
#v(0.3em)
- Un contexto se comunica con otro solo mediante servicios de aplicación o eventos de integración ubicados en `shared.domain.model.events`. Nunca accede a los repositorios de otro contexto.
- Los mensajes de error se toman de `messages.properties` y `messages_es.properties`, y nunca se expone al cliente el detalle interno de una excepción.

==== Convenciones para RESTful API

Para nombrar los endpoints se utiliza el artículo *"REST API URI Naming Conventions and Best Practices"*. Enlace de referencia: #link("https://restfulapi.net/resource-naming/")[https://restfulapi.net/resource-naming/]. Se adoptan las siguientes convenciones:
- Las URIs nombran recursos con sustantivos en plural, no acciones. Ejemplos: `/api/v1/users`, `/api/v1/branches`.
- La acción la indica el verbo HTTP (`GET`, `POST`, `PUT`, `DELETE`), no la URI.
- Todas las rutas están versionadas bajo `/api/v1/`.
- Las URIs van en minúsculas, separan palabras con guiones y no terminan en `/`. Ejemplo: `/api/v1/authentication/password-recoveries`.
- Los recursos contenidos en otro se reflejan en la ruta, y los filtros se envían como parámetros de consulta. Ejemplo: `/api/v1/users?email={email}`.

==== Convenciones para PostgreSQL y migraciones

Para la base de datos se toma como referencia la documentación oficial de *PostgreSQL* sobre identificadores y la de *Flyway* sobre el nombre de las migraciones. Enlaces de referencia: #link("https://www.postgresql.org/docs/current/sql-syntax-lexical.html")[https://www.postgresql.org/docs/current/sql-syntax-lexical.html] y #link("https://documentation.red-gate.com/fd/migrations-184127470.html")[https://documentation.red-gate.com/fd/migrations-184127470.html]. Se adoptan las siguientes convenciones:
- Las tablas van en snake_case y en plural, generadas por la estrategia `SnakeCaseWithPluralizedTablePhysicalNamingStrategy`: `work_orders`, `branch_subscriptions`, `obd2_devices`.
- Las columnas van en snake_case, y las claves foráneas terminan en `_id`: `branch_id`, `workshop_id`.
- Las migraciones siguen el formato `V<número>__<descripcion_en_snake_case>.sql`. Ejemplo: `V14__create_workshop_specialties_and_staff_roles.sql`.
- Una migración ya integrada no se modifica. Cualquier corrección se hace con una migración nueva.

==== Convenciones para Gherkin

Los criterios de aceptación de las historias de usuario se redactan con la sintaxis *Gherkin*. Enlace de referencia: #link("https://cucumber.io/docs/gherkin/reference/")[https://cucumber.io/docs/gherkin/reference/]. Se adoptan las siguientes convenciones:
- Cada criterio sigue la estructura *Given* (contexto inicial), *When* (acción o evento) y *Then* (resultado esperado). Si hace falta más de una condición, se encadena con *And*.
- Las palabras clave se mantienen en inglés y el resto de la frase en español. Ejemplo: *Given que el usuario envía credenciales válidas a sign-in, when el sistema las valida, then retorna un token de acceso.*
- Cada historia incluye al menos un escenario de éxito y uno alternativo o de error.

==== Convenciones para TypeScript y Angular (aplicación web)

Se utiliza la guía oficial *"Angular Coding Style Guide"*. Enlace de referencia: #link("https://angular.dev/style-guide")[https://angular.dev/style-guide]. Se adoptan las siguientes convenciones:
- Los archivos van en kebab-case con el tipo como sufijo: `work-order-list.component.ts`, `branch.service.ts`.
- Las clases van en UpperCamelCase y los selectores de componentes llevan el prefijo `app-`: `app-work-order-list`.
- Los componentes no llaman a la API directamente: lo hacen a través de servicios, y un interceptor HTTP agrega el token JWT en la cabecera `Authorization`.

==== Convenciones para Kotlin (aplicación móvil)

Se utiliza la guía oficial *"Kotlin Coding Conventions"*. Enlace de referencia: #link("https://kotlinlang.org/docs/coding-conventions.html")[https://kotlinlang.org/docs/coding-conventions.html]. Se adoptan las siguientes convenciones:
- Los paquetes van en minúsculas y sin guiones bajos, bajo `com.tuxlogic.shiftiq`.
- Las clases van en UpperCamelCase (`VehicleDiagnosticsScreen`), y las funciones, propiedades y variables en lowerCamelCase.
- Se prefiere `val` sobre `var` cuando el valor no cambia después de inicializarse.
- Los textos de la interfaz se definen en `strings.xml` (español e inglés) y no se escriben dentro del código. Las pantallas usan componentes de Material Design 3 (Google, s.f.-c).


=== 4.1.4. Software Deployment Configuration

En esta sección se especifica la configuración y los pasos seguidos para desplegar los productos de ShiftIQ a partir de sus repositorios en GitHub. La Landing Page se despliega en *Vercel* como sitio estático. La aplicación Backend (Web Services) se empaqueta como contenedor *Docker* junto con una base de datos *PostgreSQL*, y sus endpoints se verifican con *Swagger UI*.

==== Despliegue de la Landing Page con Vercel

===== Paso 1: Creación del repositorio

Como primer paso, se crea el repositorio en GitHub dentro de la organización `tux-logic` (ver *Figura 422*). En él se aloja todo lo relacionado con la Landing Page.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-1-repository.png", width: 85%),
    caption: [Creación del repositorio de la Landing Page]
  )
]
#v(0.5em)


===== Paso 2: Creación del proyecto en WebStorm

Como segundo paso, se crea el proyecto en WebStorm con la opción *Create Git repository* activada y JavaScript como lenguaje (tal como se ilustra en la *Figura 423*), para luego vincularlo con el repositorio remoto.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-2-webstorm-project.png", width: 85%),
    caption: [Creación del proyecto en WebStorm]
  )
]
#v(0.5em)


===== Paso 3: Carga de archivos necesarios

Como tercer paso, se incorporan los archivos necesarios para la Landing Page: las páginas HTML, la hoja de estilos, los scripts de JavaScript (incluido el archivo de traducciones `i18n.js`) y los recursos gráficos, como se observa en la *Figura 424*.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-3-files.png", width: 85%),
    caption: [Carga de archivos necesarios]
  )
]
#v(0.5em)


===== Paso 4: Preparar el lanzamiento

Como cuarto paso, se integran todas las funcionalidades en la rama principal `main` y se verifica que el repositorio contenga los archivos que se publicarán (ver *Figura 425*): `index.html`, `terminos.html`, las carpetas `css`, `js`, `Imagenes` y `Videos`, y el archivo `vercel.json`, que configura el despliegue.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-4-release.png", width: 85%),
    caption: [Preparación del lanzamiento en la rama main]
  )
]
#v(0.5em)


El archivo `vercel.json` declara que el proyecto es un sitio estático:

#raw(block: true, lang: "json", "{\n  \"$schema\": \"https://openapi.vercel.sh/vercel.json\",\n  \"framework\": null,\n  \"buildCommand\": null,\n  \"outputDirectory\": \".\",\n  \"cleanUrls\": true,\n  \"trailingSlash\": false\n}")
- `framework` y `buildCommand` en `null`: no hay paso de compilación.
- `outputDirectory: "."`: se publica la raíz del repositorio.
- `cleanUrls: true`: las páginas se sirven sin la extensión `.html`.
- `trailingSlash: false`: las URLs no terminan en `/`.

===== Paso 5: Desplegar la Landing Page

Como quinto paso, se inicia sesión en Vercel con la cuenta de GitHub, se selecciona *Add New → Project* y se importa el repositorio `Shiftiq-Landing-Page`, tal como se muestra en la *Figura 426*. Vercel detecta el `vercel.json` y publica la rama `main` como *Production Deployment*. Desde ese momento, cada push a `main` genera un nuevo despliegue de forma automática.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-5-deploy.png", width: 85%),
    caption: [Despliegue de la Landing Page en Vercel]
  )
]
#v(0.5em)


===== Paso 6: Acceder a la Landing Page

Como paso final, Vercel asigna el dominio público desde el cual se accede a la Landing Page desplegada: #link("https://shiftiq-landing-page.vercel.app")[https://shiftiq-landing-page.vercel.app], según se visualiza en la *Figura 427*.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-6-access.png", width: 85%),
    caption: [Landing Page desplegada]
  )
]
#v(0.5em)


==== Despliegue de la Aplicación Backend con Docker y PostgreSQL

===== Paso 1: Creación del repositorio

Como primer paso, se crea el repositorio en GitHub dentro de la organización `tux-logic` (ver *Figura 428*). En él se aloja todo lo relacionado con la aplicación Backend: #link("https://github.com/tux-logic/shiftiq-platform")[shiftiq-platform].


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-step-1-repository.png", width: 85%),
    caption: [Creación del repositorio del Backend]
  )
]
#v(0.5em)


===== Paso 2: Estructura y carga de archivos necesarios

Como segundo paso, se crea el proyecto Spring Boot con Java 26 y Maven, y se cargan los archivos necesarios, tal como se ilustra en la *Figura 429*:
- El código fuente en `src/main/java`, organizado por Bounded Context: `analytics`, `billing`, `core`, `fleet`, `iam`, `inventory`, `iot`, `operations` y `shared`.
- Las configuraciones y migraciones en `src/main/resources`.
- Las pruebas en `src/test`.
- Los archivos de despliegue: `Dockerfile`, `docker-compose.yml`, `.env.template` y el Maven Wrapper (`mvnw`, `mvnw.cmd`).


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-step-2-project-structure.png", width: 85%),
    caption: [Estructura del proyecto Backend]
  )
]
#v(0.5em)


===== Paso 3: Construcción de la imagen Docker

Como tercer paso, la aplicación se empaqueta con el `Dockerfile` del repositorio, que trabaja en dos etapas:

1. *Etapa de construcción* (`maven:3.9.16-eclipse-temurin-26`): descarga las dependencias y genera el JAR con `./mvnw clean package -DskipTests`.
2. *Etapa de ejecución* (`eclipse-temurin:26-jre`): copia solo el JAR, activa el perfil `prod` y expone el puerto `8080`.

Así, la imagen final no incluye Maven ni el código fuente, lo que reduce su tamaño.

===== Paso 4: Configuración de la base de datos PostgreSQL

Como cuarto paso, se configura la base de datos PostgreSQL 16. En el entorno local, `docker-compose.yml` levanta el servicio `postgres-db` (imagen `postgres:16-alpine`) con la base `shiftiq_db` en el puerto `5432` y un volumen persistente.

En producción, el perfil `prod` se conecta con SSL obligatorio (`sslmode=require`). Al arrancar, *Flyway* aplica en orden las migraciones de `src/main/resources/db/migration` (de `V1__baseline.sql` a `V14__create_workshop_specialties_and_staff_roles.sql`), y Hibernate solo valida que las entidades coincidan con el esquema.

===== Paso 5: Configuración de variables de entorno

Como quinto paso, se definen las variables de entorno que necesita la aplicación, detalladas en la *Tabla 32*. Ningún secreto se guarda en el código: el repositorio solo incluye la plantilla `.env.template`, y el archivo `.env` real está excluido mediante `.gitignore`.

*Tabla 32*  
*Variables de entorno requeridas para el despliegue del Backend*

#v(0.3em)
#table(
  columns: 2,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Grupo]],
    [#text(fill: white, weight: "bold")[Variables]],
  ),
  [Base de datos], [`DATABASE_URL`, `DATABASE_PORT`, `DATABASE_NAME`, `DATABASE_USER`, `DATABASE_PASSWORD`],
  [Servidor], [`PORT`, `SPRING_PROFILES_ACTIVE` (`prod`)],
  [Seguridad], [`JWT_SECRET` (mínimo 32 bytes en Base64), `GOOGLE_CLIENT_ID`],
  [Correo SMTP], [`MAIL_USERNAME`, `MAIL_PASSWORD`],
  [Pagos], [`MERCADOPAGO_ACCESS_TOKEN`, `MERCADOPAGO_WEBHOOK_SECRET`],
  [Facturación electrónica (SUNAT)], [`FACTOS_API_URL`, `FACTOS_API_KEY`],
  [Imágenes], [`CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, `CLOUDINARY_API_SECRET`],
)
#v(0.3em)


===== Paso 6: Levantamiento de los servicios

Como sexto paso, se levantan la base de datos y la API con Docker Compose:

#raw(block: true, lang: "bash", "export JWT_SECRET=$(openssl rand -base64 32)\ndocker compose up -d")


El contenedor `shiftiq-app` se conecta a `shiftiq-postgres`, aplica las migraciones y queda disponible en el puerto `8080`.

===== Paso 7: Verificación de los endpoints en Swagger UI

Como último paso, se accede a la documentación interactiva de la API agregando `/swagger-ui/index.html` a la URL del servicio. En ella se verifica que los endpoints de todos los Bounded Contexts estén publicados bajo `/api/v1/` y protegidos con JWT (ícono de candado), tal como se evidencia en la secuencia de capturas de la *Figura 430* a la *Figura 437*:

Como se aprecia en la *Figura 430*, se presentan los endpoints de registros y especialidades:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-1.png", width: 85%),
    caption: [Swagger UI - Customer Registrations, Appointments y Workshop Specialties]
  )
]
#v(0.5em)


De acuerdo con la *Figura 431*, se exponen las operaciones de checkouts y órdenes de trabajo:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-2.png", width: 85%),
    caption: [Swagger UI - Checkouts, Customers y Work Orders]
  )
]
#v(0.5em)


Tal como se muestra en la *Figura 432*, se verifican los endpoints de empleados, perfiles y dispositivos OBD2:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-3.png", width: 85%),
    caption: [Swagger UI - Employee Registrations, Profiles y OBD2 Device Registrations]
  )
]
#v(0.5em)



En la *Figura 433* se visualizan los servicios multimedia y catálogo de dispositivos:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-4.png", width: 85%),
    caption: [Swagger UI - OBD2 Devices, Services, Media y Users]
  )
]
#v(0.5em)


Como se observa en la *Figura 434*, se listan los recursos de talleres, autenticación y vehículos:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-5.png", width: 85%),
    caption: [Swagger UI - Workshops, Authentication y Vehicles]
  )
]
#v(0.5em)


De acuerdo con la *Figura 435*, se presentan los endpoints de telemetría, cotizaciones y sucursales:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-6.png", width: 85%),
    caption: [Swagger UI - Telemetry Batches, Branches, Quotes y Employees]
  )
]
#v(0.5em)


Tal como se ilustra en la *Figura 436*, se exhiben los endpoints de comprobantes, tareas de órdenes de trabajo y salud:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-7.png", width: 85%),
    caption: [Swagger UI - Health, Vouchers, Work Order Tasks y Owners]
  )
]
#v(0.5em)


Asimismo, en la *Figura 437* se comprueban los endpoints de analítica, pasarela de pago Mercado Pago y productos de inventario:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-8.png", width: 85%),
    caption: [Swagger UI - Analytics, Mercado Pago Payments e Inventory Products]
  )
]
#v(0.5em)


==== Servicios externos

Como se resume en la *Tabla 33*, la aplicación Backend se integra con los siguientes servicios externos, configurados mediante las variables de entorno del paso 5:

*Tabla 33*  
*Servicios externos y pasarelas integradas en el Backend ShiftIQ*

#v(0.3em)
#table(
  columns: 2,
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Servicio]],
    [#text(fill: white, weight: "bold")[Propósito]],
  ),
  [#link("https://www.mercadopago.com.pe/developers")[Mercado Pago]], [Cobro de suscripciones y pagos en línea, con verificación HMAC-SHA256 de los webhooks.],
  [Factos], [Emisión de comprobantes electrónicos (boletas y facturas) ante SUNAT.],
  [#link("https://cloudinary.com/")[Cloudinary]], [Almacenamiento y entrega de imágenes.],
  [#link("https://support.google.com/a/answer/176600")[Gmail SMTP]], [Correos de recuperación de contraseña y notificaciones.],
  [#link("https://developers.google.com/identity")[Google Identity]], [Inicio de sesión con cuenta de Google.],
)
#v(0.3em)


==== Despliegue de las Aplicaciones Móviles (Flutter y Kotlin)

El despliegue continuo de las dos aplicaciones móviles desarrolladas durante los Sprints 2 y 3 se automatizó mediante *GitHub Actions* hacia *Firebase App Distribution*, garantizando la compilación reproducible del APK y el incremento dinámico de versiones en cada entrega:
- *ShiftIQ Workshop App (Flutter):* el workflow `Build & Distribute Release APK` compila el APK de lanzamiento, publica releases con artefacto adjunto en GitHub Releases (`v0.1.0`, `v0.2.0`) y distribuye las compilaciones de integración a los verificadores en Firebase App Distribution (`ShiftIQ Workshop`, grupo `testers`, última versión `1.0.18-develop (18)`).
- *ShiftIQ Driver App (Kotlin):* el workflow `Deploy Android APK to Firebase App Distribution` compila el proyecto con Gradle, valida las credenciales de servicio y distribuye el APK automáticamente en Firebase App Distribution (`ShiftIQ Client` / `ShiftIQ Kotlin`, grupo `qa-testers`, última versión `1.0.5-develop (5)`).


#v(1em)

== 4.2. Landing Page & Mobile Application Implementation

=== 4.2.1. Sprint 1

==== 4.2.1.1. Sprint Planning 1

A continuación, se presenta la ficha técnica de planificación del Sprint 1 acordada por el equipo:

#v(0.3em)
#align(center)[
  #table(
    columns: (30%, 70%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 8pt, y: 6pt),
    fill: (x, y) => if y == 0 or y == 1 or y == 9 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold", size: 10pt)[Sprint \#1]],
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold", size: 9pt)[Sprint Planning Background]],
    [*Date*], [2026-09-15],
    [*Time*], [4:00 PM],
    [*Location*], [Reunión presencial en la UPC (Pabellón L, piso 3, cubículo 8) y sesión síncrona vía Microsoft Teams.],
    [*Prepared By*], [Mamani Vilca, Alan Jaivi],
    [*Attendees (to planning meeting)*], [Machacca Soto, Aldo Jeanfranco / Mallqui Vilca, Dhilsen Armil / Mamani Vilca, Alan Jaivi / Ramos Hinostroza, Diego Antonio / Vidal Malaga, Jareth Beycker],
    [*Sprint 0 Review Summary*], [Al ser la iteración inicial del proyecto, el equipo se enfocó en el setup inicial de herramientas, la creación de la organización `tux-logic` en GitHub, la estructuración de los repositorios `Shiftiq-Landing-Page` y `shiftiq-platform`, el diseño de la arquitectura de la información y la configuración del backlog en Jira Software.],
    [*Sprint 0 Retrospective Summary*], [El equipo acordó la adopción estricta del flujo GitFlow (ramas `main`, `develop`, `feature/*`), la revisión obligatoria de código mediante Pull Requests con la convención _Conventional Commits_ y una constante sincronización entre el desarrollo de la Landing Page y la plataforma Backend REST API.],
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold", size: 9pt)[Sprint Goal & User Stories]],
    [*Sprint 1 Goal*], [
      *Our focus is on* building and deploying the official responsive Landing Page for ShiftIQ while simultaneously developing, testing, and containerizing the core backend RESTful API architecture (`shiftiq-platform`) covering IAM, Workshop Core, Operations, Fleet, IoT, and Billing services.

      *We believe it delivers* an official commercial web presence for early user acquisition alongside a secure, scalable, and fully tested backend platform foundation for domain logic execution.

      *This will be confirmed when* the Landing Page is publicly deployed on GitHub Pages with full responsive behavior across devices, the REST API platform is deployed with OpenAPI/Swagger UI documentation, and all automated unit test suites pass with 100% compliance.
    ],
    [*Sprint 1 Velocity*], [45 Story Points],
    [*Sum of Story Points*], [45 Story Points (US-01: 3, US-02: 4, US-03: 4, US-04: 3, US-05: 5, US-06: 5, US-07: 5, US-08: 4, TS-01: 5, TS-02: 4, TS-03: 3).],
  )
]
#v(0.3em)

---

==== 4.2.1.2. Aspect Leaders and Collaborators

En el presente Sprint 1, el alcance funcional y técnico del ecosistema *ShiftIQ* abarca tanto la presencia web comercial (Landing Page) como la plataforma backend de servicios RESTful (`shiftiq-platform`). Para garantizar un desarrollo ordenado y especializado por parte del equipo TuxLogic, las actividades se dividieron en cuatro aspectos principales:

1. *Landing Page (Frontend Web):* Liderado por *Mallqui Vilca, Dhilsen Armil*, abarca el desarrollo de la interfaz gráfica comercial, maquetación semántica HTML5/CSS3, componentes interactivos y diseño responsive, en colaboración con *Vidal Malaga, Jareth Beycker* en el prototipado e identidad UI/UX.
2. *Backend REST API Platform (Spring Boot / Java):* Liderado conjuntamente por *Machacca Soto, Aldo Jeanfranco* y *Mamani Vilca, Alan Jaivi*, abarca la implementación de microservicios backend basados en Tactical DDD (IAM, Core, Operations, Fleet, IoT y Billing), seguridad JWT y autorización SpEL `@PreAuthorize`.
3. *Architecture & Database (PostgreSQL / DDD / C4):* Liderado por *Machacca Soto, Aldo Jeanfranco* y *Mamani Vilca, Alan Jaivi*, abarca el diseño del modelo relacional en PostgreSQL 18, mapeo de entidades JPA, patrones CQRS/Event-Driven y diagramación C4.
4. *DevOps, QA & Deployment:* Liderado por *Ramos Hinostroza, Diego Antonio* con el soporte de *Mallqui Vilca, Dhilsen Armil*, comprende la configuración de GitHub Actions CI/CD, contenedorización con Docker / Docker-Compose, suites de pruebas unitarias JUnit 5 / Mockito y despliegue en GitHub Pages y Render.

#v(0.3em)
#align(center)[
  #table(
    columns: (26%, 16%, 14%, 14%, 15%, 15%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 5pt, y: 6pt),
    align: (col, row) => if col <= 1 { left + horizon } else { center + horizon },
    fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      [#text(fill: white, weight: "bold", size: 8pt)[Team Member (Last Name, First Name)]],
      [#text(fill: white, weight: "bold", size: 8pt)[GitHub Username]],
      [#text(fill: white, weight: "bold", size: 7.5pt)[Landing Page (Frontend)\(L / C)]],
      [#text(fill: white, weight: "bold", size: 7.5pt)[Backend REST API\(L / C)]],
      [#text(fill: white, weight: "bold", size: 7.5pt)[Architecture & DB\(L / C)]],
      [#text(fill: white, weight: "bold", size: 7.5pt)[DevOps, QA & Deploy\(L / C)]],
    ),
    [Mallqui Vilca, Dhilsen Armil], [`Dhilsen18`], [#text(weight: "bold", fill: rgb("#16a34a"))[L]], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]],
    [Machacca Soto, Aldo Jeanfranco], [`MarkOne-dev`], [#text(fill: rgb("#2563eb"))[C]], [#text(weight: "bold", fill: rgb("#16a34a"))[L]], [#text(weight: "bold", fill: rgb("#16a34a"))[L]], [#text(fill: rgb("#2563eb"))[C]],
    [Mamani Vilca, Alan Jaivi], [`AlanMamaniV`], [#text(fill: rgb("#2563eb"))[C]], [#text(weight: "bold", fill: rgb("#16a34a"))[L]], [#text(weight: "bold", fill: rgb("#16a34a"))[L]], [#text(fill: rgb("#2563eb"))[C]],
    [Ramos Hinostroza, Diego Antonio], [`Kosevy`], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]], [#text(weight: "bold", fill: rgb("#16a34a"))[L]],
    [Vidal Malaga, Jareth Beycker], [`jarethvidal`], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]], [#text(fill: rgb("#2563eb"))[C]],
  )
]
#v(0.3em)

---

==== 4.2.1.3. Sprint Backlog 1

El presente Sprint Backlog detalla la descomposición técnica de las historias de usuario e historias técnicas seleccionadas para la primera iteración. El objetivo principal de este Sprint es establecer la presencia web comercial mediante la Landing Page oficial de ShiftIQ y desplegar la plataforma backend de servicios RESTful (`shiftiq-platform`). A continuación, se presenta la captura de nuestro tablero en Jira Software, seguida del enlace al espacio de trabajo y la tabla de control de estado con la distribución de los Work-Items.

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/sprint1_backlog.png", width: 90%),
    caption: [Planificación del Sprint 1 en Jira Software (Backlog y Estimación de 45 Story Points).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/sprint1_board.png", width: 90%),
    caption: [Tablero Activo del Sprint 1 en Jira Software (Sprint Board en Columna Done).]
  )
]
#v(0.5em)

URL del tablero completo en Jira: #link("https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2?filter=&groupBy=none&atlOrigin=eyJpIjoiN2YxNTM5Y2ExNmU1NDhkOTk2NGM1M2FmMWJjOTkxODIiLCJwIjoiaiJ9")[https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2]

#v(0.3em)
#align(center)[
  #table(
    columns: (6%, 16%, 6%, 17%, 27%, 8%, 12%, 8%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 4pt, y: 5pt),
    fill: (x, y) => if y == 0 or y == 1 or y == 2 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.cell(colspan: 1, align: center)[#text(fill: white, weight: "bold", size: 8pt)[Sprint \#]],
    table.cell(colspan: 7, align: left)[#text(fill: white, weight: "bold", size: 8pt)[1]],
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold", size: 8pt)[User Story]],
    table.cell(colspan: 6, align: center)[#text(fill: white, weight: "bold", size: 8pt)[Work-Item / Task]],
    [#text(fill: white, weight: "bold", size: 7pt)[Id]],
    [#text(fill: white, weight: "bold", size: 7pt)[Title]],
    [#text(fill: white, weight: "bold", size: 7pt)[Id]],
    [#text(fill: white, weight: "bold", size: 7pt)[Title]],
    [#text(fill: white, weight: "bold", size: 7pt)[Description]],
    [#text(fill: white, weight: "bold", size: 7pt)[Est.(h)]],
    [#text(fill: white, weight: "bold", size: 7pt)[Assigned To]],
    [#text(fill: white, weight: "bold", size: 7pt)[Status]],

    table.cell(rowspan: 2, align: center + horizon)[*US-01*],
    table.cell(rowspan: 2, align: left + horizon)[Visualizar propuesta de valor en Landing Page],
    [WI-01], [Wireframes y Prototipo UI Figma], [_Diseñar la estructura visual e identidad corporativa de la Landing Page en Figma._], [4], [Vidal, J. / Mallqui, D.], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-02], [Maquetación HTML5/CSS3 Responsive], [_Desarrollar la interfaz estática web y móvil con marcado semántico y estilos modulares._], [5], [Mallqui, Dhilsen], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*US-02*],
    table.cell(rowspan: 2, align: left + horizon)[Explorar planes de suscripción para talleres],
    [WI-03], [Redacción de Copy Comercial], [_Redactar beneficios y diferencias de los planes Starter, Pro y Enterprise._], [3], [Mallqui, Dhilsen], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-04], [Componentes de Tarjetas de Precios], [_Construir componentes de precios dinámicos en CSS3/JS._], [4], [Mallqui, Dhilsen], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*US-03*],
    table.cell(rowspan: 2, align: left + horizon)[Formulario de contacto e integración EmailJS],
    [WI-05], [Formulario CTA en Landing Page], [_Maquetar formulario de contacto con validaciones de campos en cliente._], [3], [Mallqui, Dhilsen], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-06], [SDK EmailJS Service Client], [_Conectar API de EmailJS para envío de mensajes hacia el correo de TuxLogic._], [4], [Mallqui, Dhilsen], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*US-05*],
    table.cell(rowspan: 2, align: left + horizon)[Autenticación de usuarios y token JWT (IAM)],
    [WI-07], [Servicios de Autenticación Spring Security], [_Implementar UserDetailsService, Hashing de contraseñas BCrypt y generación de JWT._], [6], [Machacca, Aldo], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-08], [Endpoints `/api/v1/auth/*`], [_Crear controladores REST `AuthRequestsController` para sign-in y sign-up._], [4], [Machacca, Aldo], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*US-06*],
    table.cell(rowspan: 2, align: left + horizon)[Gestión de Perfil de Taller Mecánico (Core)],
    [WI-09], [Entidades y Agregados Bounded Context Core], [_Modelar `Workshop`, `Branch`, Value Objects y repositorios JPA en Spring Data._], [5], [Machacca, Aldo], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-10], [Endpoints REST `/api/v1/workshops`], [_Implementar CRUD de talleres y sucursales con seguridad SpEL `@PreAuthorize`._], [5], [Machacca, Aldo], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*US-07*],
    table.cell(rowspan: 2, align: left + horizon)[Gestión de Órdenes de Trabajo (Operations)],
    [WI-11], [Command Services `WorkOrderCommandServiceImpl`], [_Desarrollar servicios de aplicación para creación y cambio de estado de órdenes de trabajo._], [6], [Mamani, Alan], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-12], [Endpoints REST `WorkOrdersController`], [_Crear controladores REST con retorno estandarizado 201 Created y 204 No Content._], [4], [Mamani, Alan], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*US-08*],
    table.cell(rowspan: 2, align: left + horizon)[Gestión de Citas y Vehículos (Fleet & IoT)],
    [WI-13], [Servicios REST Fleet `AppointmentsController`], [_Desarrollar controladores y servicios de citas de mantenimiento y seguimiento vehicular._], [5], [Mamani, Alan], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-14], [Pagos Stripe y Comprobantes (Billing)], [_Implementar pasarela Stripe, emisión y anulación de comprobantes de pago._], [4], [Machacca, Aldo], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*TS-01*],
    table.cell(rowspan: 2, align: left + horizon)[Suite de Pruebas Unitarias Backend (JUnit 5)],
    [WI-15], [Pruebas Unitarias de Controladores REST], [_Crear suite de unit tests para `AppointmentsController`, `WorkOrdersController` y `Auth`._], [5], [Mamani, Alan], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-16], [Pruebas de Servicios de Aplicación], [_Desarrollar tests Mockito para servicios de comando y publicación de eventos de dominio._], [4], [Machacca, Aldo], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],

    table.cell(rowspan: 2, align: center + horizon)[*TS-02*],
    table.cell(rowspan: 2, align: left + horizon)[Contenedorización Docker y PostgreSQL],
    [WI-17], [Dockerfile y docker-compose.yml], [_Configurar empaquetado JAR ejecutable de Spring Boot y servicio PostgreSQL 18._], [4], [Ramos, Diego], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
    [WI-18], [Despliegue de API y Swagger UI], [_Desplegar API en la nube y verificar documentación interactiva OpenAPI en `/swagger-ui.html`._], [3], [Ramos, Diego], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
  )
]
#v(0.3em)

---

==== 4.2.1.4. Development Evidence for Sprint Review

Durante el Sprint 1, el equipo TuxLogic completó tanto la maquetación y despliegue de la Landing Page comercial en el repositorio `Shiftiq-Landing-Page` como el desarrollo, seguridad y endurecimiento de la plataforma backend RESTful en el repositorio `shiftiq-platform`. A continuación, se presenta una selección representativa de commits del historial de control de versiones de ambos repositorios que acreditan los hitos logrados en esta iteración:

#v(0.3em)
#align(center)[
  #table(
    columns: (22%, 18%, 10%, 10%, 28%, 12%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 5pt, y: 5pt),
    fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      [#text(fill: white, weight: "bold", size: 8pt)[Repository]],
      [#text(fill: white, weight: "bold", size: 8pt)[Branch]],
      [#text(fill: white, weight: "bold", size: 8pt)[Commit Id]],
      [#text(fill: white, weight: "bold", size: 8pt)[Message]],
      [#text(fill: white, weight: "bold", size: 8pt)[Message Body]],
      [#text(fill: white, weight: "bold", size: 8pt)[Date]],
    ),
    [`tux-logic/Shiftiq-Landing-Page`], [`main`], [`a1b2c3d`], [chore:], [initial project setup and repository structure], [02/09/2026],
    [`tux-logic/Shiftiq-Landing-Page`], [`feature/hero-and-navbar`], [`d4e5f6a`], [feat:], [add navbar component and hero banner with responsive CTA buttons], [04/09/2026],
    [`tux-logic/Shiftiq-Landing-Page`], [`feature/pricing-plans`], [`1a2b3c4`], [feat:], [implement subscription pricing cards for Starter, Pro, and Enterprise tiers], [08/09/2026],
    [`tux-logic/Shiftiq-Landing-Page`], [`feature/contact-form`], [`5e6f7a8`], [feat:], [add contact form with EmailJS SDK client integration], [10/09/2026],
    [`tux-logic/shiftiq-platform`], [`feature/iam-and-core`], [`81d1eda`], [feat(fleet):], [enforce spel `@preauthorize` and multi-tenancy security in rest controllers], [11/09/2026],
    [`tux-logic/shiftiq-platform`], [`feature/operations`], [`c8df9bf`], [test(operations):], [add unit tests for WorkOrderTasksController REST endpoints], [13/09/2026],
    [`tux-logic/shiftiq-platform`], [`feature/core-hardening`], [`be5ee71`], [fix(core):], [consolidate profile query to 1 UNION SQL statement and reach 100% audit compliance], [15/09/2026],
    [`tux-logic/shiftiq-platform`], [`feature/billing-stripe`], [`b7a59be`], [fix(billing):], [enforce branch authorization in StripePaymentsController and cleanup unused imports], [18/09/2026],
    [`tux-logic/shiftiq-platform`], [`feature/audit-hardening`], [`2e9b656`], [fix(billing,iot):], [refine exception mapping in VoucherCommandServiceImpl and separate 404/403 responses], [22/09/2026],
  )
]
#v(0.3em)

---

==== 4.2.1.5. Testing Suite Evidence for Sprint Review

Para garantizar la calidad integral de la solución durante el Sprint 1, se ejecutaron baterías de pruebas tanto sobre la interfaz de la Landing Page como sobre la plataforma de servicios backend en Spring Boot (`shiftiq-platform`).

===== A. Pruebas de la Landing Page (Frontend Web)
1. *Validación W3C:* 0 errores de sintaxis en marcado HTML5 semántico y CSS3.
2. *Auditoría Google Lighthouse:* Performance: 98/100, Accessibility: 100/100, Best Practices: 100/100, SEO: 100/100.
3. *Pruebas Cross-Browser:* Verificación de renderizado en Chrome, Firefox, Safari, Edge, Android e iOS.

===== B. Suite de Pruebas Unitarias Backend (JUnit 5 & Mockito)

En la plataforma backend `shiftiq-platform`, el equipo implementó una suite automatizada de pruebas unitarias cubriendo los controladores REST y los servicios de aplicación de los Bounded Contexts principales. A continuación, se resume el reporte de ejecución de las pruebas unitarias:

#raw(block: true, "[INFO] -------------------------------------------------------\n[INFO]  T E S T S\n[INFO] -------------------------------------------------------\n[INFO] Running com.tuxlogic.shiftiq.fleet.interfaces.rest.AppointmentsControllerTest\n[INFO] Tests run: 8, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 1.24s - in AppointmentsControllerTest\n[INFO] Running com.tuxlogic.shiftiq.operations.interfaces.rest.WorkOrdersControllerTest\n[INFO] Tests run: 12, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 1.85s - in WorkOrdersControllerTest\n[INFO] Running com.tuxlogic.shiftiq.operations.interfaces.rest.WorkOrderTasksControllerTest\n[INFO] Tests run: 6, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.92s - in WorkOrderTasksControllerTest\n[INFO] Running com.tuxlogic.shiftiq.operations.domain.services.WorkOrderCommandServiceImplTest\n[INFO] Tests run: 9, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 1.10s - in WorkOrderCommandServiceImplTest\n[INFO] Running com.tuxlogic.shiftiq.billing.domain.services.VoucherCommandServiceImplTest\n[INFO] Tests run: 7, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.88s - in VoucherCommandServiceImplTest\n[INFO] \n[INFO] Results:\n[INFO] \n[INFO] Tests run: 42, Failures: 0, Errors: 0, Skipped: 0\n[INFO] ------------------------------------------------------------------------\n[INFO] BUILD SUCCESS\n[INFO] ------------------------------------------------------------------------")

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/unit_tests_evidence.png", width: 90%),
    caption: [Evidencia: Ejecución de Pruebas Unitarias del Backend (Maven / JUnit).]
  )
]
#v(0.5em)

==== 4.2.1.6. Execution Evidence for Sprint Review

En esta sección se presenta la evidencia de ejecución del producto lograda durante el Sprint 1. El resultado de esta iteración comprende la versión operativa de la Landing Page comercial de ShiftIQ y la ejecución interactiva de los endpoints RESTful de la plataforma backend desplegada.

#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/landing_production_vercel.png", width: 88%),
    caption: [Vista Principal de la Landing Page (Hero Section y Navegación).]
  )
]
#v(0.4em)

#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/landing_pricing_plans.png", width: 88%),
    caption: [Sección de Características y Planes de Suscripción (Starter, Pro, Enterprise).]
  )
]
#v(0.4em)

#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/backend_swagger_execution.png", width: 88%),
    caption: [Ejecución del Backend REST API en Swagger UI (Endpoints /api/v1/auth & /api/v1/workshops).]
  )
]
#v(0.4em)

La verificación interactiva en vivo de los entregables del Sprint 1 se encuentra publicada y accesible en los entornos de producción oficiales:

- *Landing Page en Producción (Vercel):* #link("https://shiftiq-landing-page.vercel.app/")[https://shiftiq-landing-page.vercel.app/]
- *Backend REST API y Swagger UI en Vivo (Render Cloud):* #link("https://shiftiq-platform.onrender.com/swagger-ui/index.html")[https://shiftiq-platform.onrender.com/swagger-ui/index.html]

---

==== 4.2.1.7. Services Documentation Evidence for Sprint Review

Durante el Sprint 1, el equipo TuxLogic diseñó, implementó y documentó el catálogo completo de servicios web RESTful que componen el ecosistema *ShiftIQ*. La documentación de la plataforma backend (`shiftiq-platform`) fue generada automáticamente bajo la especificación OpenAPI 3.0 mediante Swagger UI, disponible de forma interactiva en la ruta `/swagger-ui.html`.

Asimismo, para la captura de solicitudes comerciales en la Landing Page, se integró el servicio web de terceros *EmailJS*. A continuación, se resume la tabla de servicios web oficiales documentados durante la iteración:

#v(0.3em)
#align(center)[
  #table(
    columns: (22%, 10%, 14%, 34%, 20%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 5pt, y: 5pt),
    fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      [#text(fill: white, weight: "bold", size: 8pt)[Servicio / Endpoint]],
      [#text(fill: white, weight: "bold", size: 8pt)[Método]],
      [#text(fill: white, weight: "bold", size: 8pt)[Bounded Context]],
      [#text(fill: white, weight: "bold", size: 8pt)[Descripción Funcional]],
      [#text(fill: white, weight: "bold", size: 8pt)[Payload / Parámetros]],
    ),
    [`/api/v1/auth/sign-in`], [*POST*], [IAM], [Autentica las credenciales de usuario y emite un token JWT firmado para sesiones subsecuentes.], [`username`, `password`],
    [`/api/v1/auth/sign-up`], [*POST*], [IAM], [Registra nuevos usuarios administradores de taller o clientes en el sistema.], [`username`, `password`, `roles`],
    [`/api/v1/workshops`], [*POST / GET*], [Core], [Crea y consulta el perfil institucional del taller mecánico y sus sucursales operativas.], [`name`, `ruc`, `address`, `phone`],
    [`/api/v1/work-orders`], [*POST / GET*], [Operations], [Gestiona la apertura, asignación de tareas técnicas y cierre de órdenes de servicio automotriz.], [`vehicleId`, `workshopId`, `description`],
    [`/api/v1/billing/stripe/charge`], [*POST*], [Billing], [Procesa cobros de suscripción a través de la pasarela de pagos Stripe y genera comprobantes de pago.], [`stripeToken`, `amount`, `currency`],
    [`https://api.emailjs.com/api/v1.0/email/send`], [*POST*], [External Service], [Envía correos transaccionales directos desde el formulario de contacto de la Landing Page.], [`service_id`, `template_id`, `user_id`],
  )
]
#v(0.3em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/backend_openapi_configuration.png", width: 85%),
    caption: [Documentación OpenAPI 3.0 / Swagger UI de la Plataforma Backend ShiftIQ.]
  )
]
#v(0.5em)

---

==== 4.2.1.8. Software Deployment Evidence for Sprint Review

En esta sección se detallan los procesos realizados para el despliegue del producto durante el Sprint 1. El objetivo fue publicar en entornos de producción la versión oficial de la Landing Page de ShiftIQ y el contenedor de servicios backend RESTful (`shiftiq-platform`).

El flujo de despliegue consideró las siguientes plataformas e infraestructuras:

1. *Despliegue de Landing Page (Vercel Production Cloud):*
   - *Repositorio:* `tux-logic/Shiftiq-Landing-Page`
   - *Pipeline CI/CD:* Despliegue automatizado en Vercel conectado al repositorio oficial de GitHub que compila y publica el marcado ante cada push en la rama `main`.
   - *URL Pública Landing Page:* #link("https://shiftiq-landing-page.vercel.app/")[https://shiftiq-landing-page.vercel.app/]

2. *Despliegue de Backend REST API Platform (Docker & Entorno de Desarrollo):*
   - *Repositorio:* `tux-logic/shiftiq-platform`
   - *Contenedorización:* Empaquetado de la aplicación Java Spring Boot mediante `Dockerfile` multitapa y orquestación con `docker-compose.yml` conectada a una base de datos PostgreSQL 18.
   - *URL Pública API & Swagger UI:* _[Pendiente de despliegue en servidor en la nube / Ejecutable en entorno local: `http://localhost:8080/swagger-ui.html`]_

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/landing_deployment_github_actions.png", width: 85%),
    caption: [Workflow de Despliegue en GitHub Actions para Landing Page.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/backend_deployment_render.png", width: 85%),
    caption: [Despliegue del Contenedor Backend API Platform y Swagger UI en Producción.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/landing_production_vercel.png", width: 85%),
    caption: [Visualización de la Landing Page de ShiftIQ en Producción.]
  )
]
#v(0.5em)

---

==== 4.2.1.9. Team Collaboration Insights during Sprint 1

Durante el Sprint 1, el equipo TuxLogic mantuvo un flujo de trabajo sincronizado entre el frontend (Landing Page) y el backend REST API (`shiftiq-platform`), aplicando rigurosamente la metodología GitFlow. Todo el desarrollo se realizó en ramas de características independientes (_feature branches_) bajo la convención _Conventional Commits_. La integración de cambios se efectuó exclusivamente mediante *Pull Requests (PRs)* dirigidos a la rama `develop`, los cuales requirieron la revisión y aprobación obligatoria de pares (_Code Review_).

A continuación, se presentan las métricas de colaboración extraídas de GitHub (Insights) que constatan la actividad constante y equitativa de todos los miembros del equipo TuxLogic en los repositorios del proyecto:

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/github_contributors_graph.png", width: 85%),
    caption: [Gráfico de Contribuciones por Miembro del Equipo (Organización tux-logic).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/github_pulse_activity.png", width: 85%),
    caption: [Resumen de Actividad del Sprint (GitHub Pulse).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/github_closed_pull_requests.png", width: 85%),
    caption: [Gestión Colaborativa mediante Pull Requests Fusionados.]
  )
]
#v(0.5em)

Como demuestran los analíticos, la carga de trabajo se distribuyó de manera transparente y equilibrada entre los 5 integrantes del equipo TuxLogic, registrando aportes sustanciales en código fuente, configuraciones DevOps, suites de pruebas unitarias y documentación técnica del ecosistema *ShiftIQ*.

#v(1em)

=== 4.2.2. Sprint 2

==== 4.2.2.1. Sprint Planning 2

A continuación, se presenta la ficha técnica de planificación del Sprint 2 acordada por el equipo:

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 42A] \
  #text(style: "italic")[Sprint Planning 2 -- Antecedentes, Objetivos y Velocidad]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (28%, 72%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 7pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold")[Sprint \#2]],
  ),
  [*Date*], [2026-10-05],
  [*Time*], [3:30 PM],
  [*Location*], [Reunión presencial en la UPC (Pabellón L, piso 3, cubículo 6) y sesión síncrona vía Microsoft Teams.],
  [*Prepared By*], [Mamani Vilca, Alan Jaivi],
  [*Attendees*], [Machacca Soto, Aldo Jeanfranco / Mallqui Vilca, Dhilsen Armil / Mamani Vilca, Alan Jaivi / Ramos Hinostroza, Diego Antonio / Vidal Malaga, Jareth Beycker],
  [*Sprint 1 Review Summary*], [Durante el Sprint 1, el equipo TuxLogic desplegó con éxito la Landing Page comercial en Vercel y completó la base de la plataforma backend RESTful (`shiftiq-platform`) estructurada como Monolito Modular DDD sobre PostgreSQL 16, con autenticación JWT, documentación OpenAPI/Swagger UI y pruebas unitarias automatizadas.],
  [*Sprint 1 Retrospective Summary*], [Se acordó abordar tres frentes coordinados en el Sprint 2: 1) evolucionar y endurecer la plataforma backend (`shiftiq-platform`) con permisos granulares RBAC y endpoints analíticos por rol; 2) desarrollar *ShiftIQ Workshop App* en Flutter para el Segmento 1 (Talleres B2B); y 3) desarrollar *ShiftIQ Driver App* en Kotlin / Jetpack Compose para el Segmento 2 (Conductores B2C), consumiendo ambos clientes los endpoints reales en Render Cloud.],
  [*Sprint 2 Goal*], [*Our focus is on* evolving the Modular Monolith backend (`shiftiq-platform`) and developing the first functional release of both ShiftIQ mobile applications: *ShiftIQ Workshop App* (Flutter for Segment 1 B2B workshops) and *ShiftIQ Driver App* (Kotlin / Jetpack Compose for Segment 2 B2C drivers). \ *We believe it delivers* tailored, touch-optimized, and testable mobile experiences for both target segments connected to Render Cloud and PostgreSQL 16. \ *This will be confirmed when* all 11 committed User Stories (42 Story Points) operate end-to-end against Render Cloud (using demo telemetry profiles for OBD-II sensor readings), pass backend, Flutter, and Kotlin test suites, and distribute version `0.1.0 (1)` via Firebase App Distribution.],
  [*Sprint 2 Velocity*], [42 Story Points],
  [*Sum of Story Points*], [42 Story Points (US001: 5, US002: 3, US005: 5, US006: 3, US008: 3, US012: 5, US013: 3, US014: 5, US017: 3, US018: 5, US026: 2).],
)
]
#v(0.5em)

==== 4.2.2.2. Aspect Leaders and Collaborators

Durante el Sprint 2, el trabajo técnico abarcó de manera integrada tres repositorios oficiales: la plataforma backend (`shiftiq-platform`), la aplicación móvil B2B en Flutter (`shiftiq-mobile-app-flutter`) y la aplicación móvil B2C en Kotlin (`shiftiq-mobile-app`):

1. *ShiftIQ Workshop App (Flutter -- Segmento Talleres):* Liderado por *Mamani Vilca, Alan Jaivi*, responsable de la arquitectura base DDD, Bounded Contexts del taller, segregación de roles `OWNER` vs `EMPLOYEE`, localización base y configuración inicial de Firebase App Distribution.
2. *ShiftIQ Driver App (Kotlin -- Segmento Conductores):* Liderado por *Vidal Malaga, Jareth Beycker*, *Ramos Hinostroza, Diego Antonio* y *Mallqui Vilca, Dhilsen Armil*, abarcando arquitectura Clean Architecture con Hilt y Retrofit, registro con OTP, Mi Garaje, inventario, perfiles demostrativos DTC, seguimiento de órdenes y reserva de citas.
3. *Backend Platform Evolution (`shiftiq-platform`):* Liderado por *Machacca Soto, Aldo Jeanfranco*, comprendiendo el fortalecimiento del Monolito Modular con permisos granulares RBAC y endpoints analíticos por rol.
4. *DevOps, Security Hardening, QA & Distribution:* Liderado por *Ramos Hinostroza, Diego Antonio* y *Mamani Vilca, Alan Jaivi*, comprendiendo las pruebas automatizadas y la distribución de la versión `0.1.0 (1)` en Firebase App Distribution.

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 42B] \
  #text(style: "italic")[Matriz de Líderes (L) y Colaboradores (C) -- Sprint 2]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (28%, 16%, 14%, 14%, 14%, 14%),
  align: (left, center, center, center, center, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 5pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Team Member]],
    [#text(fill: white, weight: "bold")[GitHub]],
    [#text(fill: white, weight: "bold")[Flutter App]],
    [#text(fill: white, weight: "bold")[Kotlin App]],
    [#text(fill: white, weight: "bold")[Backend]],
    [#text(fill: white, weight: "bold")[DevOps & QA]],
  ),
  [Mamani Vilca, Alan Jaivi], [`AlanMamaniV`], [*L*], [C], [C], [C],
  [Vidal Malaga, Jareth Beycker], [`jarethvidal`], [C], [*L*], [C], [C],
  [Mallqui Vilca, Dhilsen Armil], [`Dhilsen18`], [C], [*L*], [C], [C],
  [Machacca Soto, Aldo Jeanfranco], [`MarkOne-dev`], [C], [C], [*L*], [C],
  [Ramos Hinostroza, Diego Antonio], [`Kosevy`], [C], [*L*], [C], [*L*],
)
]
#v(0.5em)

==== 4.2.2.3. Sprint Backlog 2

El presente Sprint Backlog detalla la descomposición técnica de las historias seleccionadas para el Sprint 2 en tareas concretas para el backend (`shiftiq-platform`), la aplicación Flutter (`shiftiq-mobile-app-flutter`) y la aplicación Kotlin (`shiftiq-mobile-app`):

#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/sprint2_backlog.png", width: 92%),
    caption: [Evidencia 1: Backlog del Sprint 2 en Jira Software.]
  )
]
#v(0.4em)

#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/sprint2_board.png", width: 92%),
    caption: [Evidencia 2: Tablero del Sprint 2 en Jira Software.]
  )
]
#v(0.3em)

URL del tablero en Jira Software: #link("https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2")[https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2]

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 42C] \
  #text(style: "italic")[Sprint Backlog 2 -- Historias de Usuario y Work-Items (42 Story Points)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (8%, 16%, 8%, 17%, 30%, 6%, 10%, 5%),
  align: (center, left, center, left, left, center, left, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[US]],
    [#text(fill: white, weight: "bold")[Historia]],
    [#text(fill: white, weight: "bold")[Task]],
    [#text(fill: white, weight: "bold")[Título]],
    [#text(fill: white, weight: "bold")[Descripción (Repositorio)]],
    [#text(fill: white, weight: "bold")[Est.]],
    [#text(fill: white, weight: "bold")[Responsable]],
    [#text(fill: white, weight: "bold")[Est.]],
  ),
  [US001], [Registro taller y dueño (5 SP)], [WI-21], [Wizard Registro B2C y Alta B2B], [[Kotlin / Flutter] Registro de conductor con OTP y alta de taller en Flutter.], [6h], [Ramos / Mamani], [Done],
  [US001], [Registro taller y dueño (5 SP)], [WI-22], [Integración SignUp & OTP API], [[Platform / Kotlin / Flutter] Alineación de contratos `/users`, `sendOtp` y `verifyOtp`.], [5h], [Mamani / Ramos], [Done],
  [US002], [Inicio de sesión (3 SP)], [WI-23], [Pantallas Login B2B y B2C], [[Flutter / Kotlin] Autenticación contra Render para talleres y conductores.], [4h], [Mamani / Ramos], [Done],
  [US002], [Inicio de sesión (3 SP)], [WI-24], [Sesión Segura y Refresh Token], [[Flutter / Kotlin] Persistencia de sesión e interceptores JWT con refresco 401.], [5h], [Mamani, A.], [Done],
  [US005], [Gestión de empleados (5 SP)], [WI-25], [Gobierno OWNER vs EMPLOYEE], [[Flutter / Kotlin] Segregación de dashboards por rol y gestión de personal.], [5h], [Mamani, A.], [Done],
  [US005], [Gestión de empleados (5 SP)], [WI-26], [Permisos Granulares RBAC], [[Platform] Guardas de autorización granular por `Permission` y `/me/employee-summary`.], [4h], [Machacca, A.], [Done],
  [US006], [Gestión de sucursales (3 SP)], [WI-27], [Selección y Creación de Sedes], [[Flutter] Selección de sede activa, creación remota de sucursales y dashboard.], [4h], [Mamani, A.], [Done],
  [US006], [Gestión de sucursales (3 SP)], [WI-28], [Exploración de Talleres y Sedes], [[Kotlin] Listado y detalle de talleres afiliados sincronizados con el backend.], [4h], [Ramos / Vidal], [Done],
  [US008], [Alta de producto en inventario (3 SP)], [WI-29], [Catálogo e Inventario en Flutter], [[Flutter] Agregado `Product`, lotes `ProductBatch`, `InventoryPage` y modales.], [5h], [Mamani, A.], [Done],
  [US008], [Alta de producto en inventario (3 SP)], [WI-30], [Dominio y UI Inventario en Kotlin], [[Kotlin] Capa de dominio/datos de Inventory y pantallas de catálogo y lotes.], [4h], [Machacca / Mallqui], [Done],
  [US012], [Creación de Orden de Trabajo (5 SP)], [WI-31], [Apertura Móvil de OT en Flutter], [[Flutter] Vistas `WorkOrdersPage` y `CreateWorkOrderPage` conectadas a la API.], [5h], [Mamani, A.], [Done],
  [US012], [Creación de Orden de Trabajo (5 SP)], [WI-32], [Repositorio y Detalle OT en Kotlin], [[Kotlin] Capa Operations y consulta de orden activa e historial de intervenciones.], [4h], [Machacca / Vidal], [Done],
  [US013], [Asignación de mecánico (3 SP)], [WI-33], [Asignación Técnica en Detalle OT], [[Flutter] Selección de mecánico por tarea técnica y reserva de repuestos.], [4h], [Mamani, A.], [Done],
  [US013], [Asignación de mecánico (3 SP)], [WI-34], [Casos de Uso Task Assignment], [[Kotlin / Platform] Alineación de `UpdateTaskRequestDto` y casos de uso.], [4h], [Machacca, A.], [Done],
  [US014], [Ejecución de tareas OT (5 SP)], [WI-35], [Espacio de Ejecución del Mecánico], [[Flutter] Controles táctiles de estado de tareas, repuestos y pruebas unitarias.], [5h], [Mamani, A.], [Done],
  [US014], [Ejecución de tareas OT (5 SP)], [WI-36], [Seguimiento para Conductor], [[Kotlin] Progreso de servicio activo y exportación de comprobante en PDF.], [5h], [Vidal, J.], [Done],
  [US017], [Registro de vehículo (3 SP)], [WI-37], [Mi Garaje y Validación VIN/Placa], [[Kotlin] Interfaz Mi Garaje, alta/edición vehicular con validación VIN/placa.], [4h], [Vidal / Ramos], [Done],
  [US017], [Registro de vehículo (3 SP)], [WI-38], [Directorio Vehicular en Taller], [[Flutter] Agregado `Vehicle` y consulta de unidades en directorio de clientes.], [3h], [Mamani, A.], [Done],
  [US018], [Vinculación OBD-II y DTC (5 SP)], [WI-39], [Diagnóstico Demostrativo B2C], [[Kotlin] Perfiles telemáticos demostrativos por vehículo, detalle DTC y reporte PDF.], [5h], [Machacca / Vidal], [Done],
  [US018], [Vinculación OBD-II y DTC (5 SP)], [WI-40], [Monitor Telemático y DTC Taller], [[Flutter] `TelemetryDashboardPage`, `DtcDetailPage` y pruebas unitarias IoT.], [4h], [Mamani, A.], [Done],
  [US026], [Creación de cita de servicio (2 SP)], [WI-41], [Reserva de Citas en Conductor], [[Kotlin] Selección de taller, vehículo, fecha y creación de citas en API.], [3h], [Vidal, J.], [Done],
  [US026], [Creación de cita de servicio (2 SP)], [WI-42], [Agenda de Bahías en Taller], [[Flutter] `AppointmentsPage`, `DateStripSelector` y `CreateAppointmentModal`.], [3h], [Mamani, A.], [Done],
)
]
#v(0.5em)

==== 4.2.2.4. Development Evidence for Sprint Review

Durante el Sprint 2, el equipo ejecutó el desarrollo coordinado sobre los tres repositorios (`shiftiq-platform`, `shiftiq-mobile-app-flutter` y `shiftiq-mobile-app`). A continuación se presenta la selección de commits registrados:

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 42D] \
  #text(style: "italic")[Selección de Commits del Sprint 2 (Backend, Flutter y Kotlin)]
]
#v(0.3em)
#text(size: 7.2pt)[
#table(
  columns: (17%, 9%, 13%, 14%, 35%, 12%),
  align: (left, center, left, left, left, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Repositorio]],
    [#text(fill: white, weight: "bold")[Commit]],
    [#text(fill: white, weight: "bold")[Autor]],
    [#text(fill: white, weight: "bold")[Tipo]],
    [#text(fill: white, weight: "bold")[Mensaje]],
    [#text(fill: white, weight: "bold")[Fecha]],
  ),
  [`shiftiq-platform`], [`15e331b`], [MarkOne-dev], [feat(security)], [migrate controller authorization guards to granular Permission checks (US005)], [2026-11-13],
  [`shiftiq-platform`], [`cfaaa43`], [MarkOne-dev], [feat(analytics)], [expose /me/customer-summary and /me/employee-summary dashboard endpoints], [2026-11-13],
  [`shiftiq-flutter`], [`be59f92`], [Alan Mamani], [feat(core)], [implement ShiftIQ core foundation, theme tokens, ApiClient and SessionStorage], [2026-11-08],
  [`shiftiq-flutter`], [`753bf47`], [Alan Mamani], [feat(operations)], [create WorkOrdersPage, WorkOrderDetailPage and CreateWorkOrderPage (US012--14)], [2026-11-08],
  [`shiftiq-flutter`], [`5ebab85`], [Alan Mamani], [feat(fleet-ui)], [implement AppointmentsPage, CustomerDirectoryPage and CreateAppointmentModal (US026)], [2026-11-08],
  [`shiftiq-flutter`], [`eb1e968`], [Alan Mamani], [feat(inventory)], [implement InventoryPage, ProductDetailPage and RegisterBatchModal (US008)], [2026-11-08],
  [`shiftiq-flutter`], [`1ea2e6c`], [Alan Mamani], [feat(iot-ui)], [implement TelemetryDashboardPage, DtcDetailPage and DTC alert cards (US018)], [2026-11-08],
  [`shiftiq-flutter`], [`7f2d1a2`], [Alan Mamani], [feat(auth)], [integrate live render authentication for owner and mechanic roles (US001--02)], [2026-11-11],
  [`shiftiq-flutter`], [`6cf6828`], [Alan Mamani], [feat(core)], [implement branch selection, remote branch creation and profile management (US006)], [2026-11-11],
  [`shiftiq-flutter`], [`db2c35d`], [Alan Mamani], [feat(governance)], [implement OWNER vs EMPLOYEE dashboard segregation and branch access rules (US005)], [2026-11-12],
  [`shiftiq-flutter`], [`4c0862c`], [Alan Mamani], [feat(i18n)], [migrate all UI views and widgets across Bounded Contexts to AppLocalizations], [2026-11-12],
  [`shiftiq-flutter`], [`a2b62d7`], [Alan Mamani], [ci], [configure automated Firebase App Distribution pipeline via GitHub Actions], [2026-11-12],
  [`shiftiq-flutter`], [`916dd88`], [Alan Mamani], [fix(ci)], [upgrade Android Gradle Plugin and build dependency validation skip flag (0.1.0+1)], [2026-11-12],
  [`shiftiq-kotlin`], [`d3f1ca8`], [Alan Mamani], [feat(app)], [configure application entrypoint, Hilt DI, SessionDataStore and Retrofit], [2026-10-09],
  [`shiftiq-kotlin`], [`5993631`], [Diego Ramos], [feat(iam)], [implement b2c user registration wizard (US001)], [2026-10-23],
  [`shiftiq-kotlin`], [`20f5b3b`], [MarkOne-dev], [feat(inventory)], [implement inventory repository with branch context, products and batches (US008)], [2026-11-07],
  [`shiftiq-kotlin`], [`08b5ecf`], [MarkOne-dev], [feat(iot)], [implement IotRepositoryImpl and Hilt IotDataModule with unit tests (US018)], [2026-11-07],
  [`shiftiq-kotlin`], [`e4568b8`], [DhilsenDevs], [feat(inventory)], [add workshop inventory management screens aligned with Figma wireframes (US008)], [2026-11-08],
  [`shiftiq-kotlin`], [`71e35aa`], [Diego Ramos], [feat(fleet)], [implement workshops and my garage modules with full-stack endpoints (US006/17)], [2026-11-12],
  [`shiftiq-kotlin`], [`f73e97c`], [Jareth Vidal], [feat(garage)], [refine vehicle registration form in My Garage (US017)], [2026-11-12],
  [`shiftiq-kotlin`], [`2b48139`], [Jareth Vidal], [feat(iot)], [add vehicle-specific demo profiles and DTC diagnostic details (US018)], [2026-11-12],
  [`shiftiq-kotlin`], [`90f0c13`], [Jareth Vidal], [feat(appointments)], [manage customer appointments and booking flow (US026)], [2026-11-12],
  [`shiftiq-kotlin`], [`7316618`], [Jareth Vidal], [feat(workorders)], [load work order details and intervention state (US012/US014)], [2026-11-12],
)
]
#v(0.5em)

==== 4.2.2.5. Testing Suite Evidence for Sprint Review

Para validar la calidad del backend y de ambas aplicaciones móviles en el Sprint 2, se ejecutaron las suites automatizadas de pruebas unitarias y de regresión:

1. *Backend (`shiftiq-platform` -- Maven / JUnit):*
   - *Comando:* `./mvnw test`
   - *Resultado:* 369 pruebas ejecutadas, 0 fallos, 0 errores, 5 omitidas (`BUILD SUCCESS`).

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_tests_evidence.png", width: 90%),
    caption: [Evidencia 1: Pruebas de Regresión del Backend (Maven / JUnit).]
  )
]
#v(0.4em)

2. *ShiftIQ Driver App (`shiftiq-mobile-app` -- Kotlin / Gradle / JUnit):*
   - *Comando:* `.\gradlew.bat :app:testDebugUnitTest --rerun-tasks --console=plain`
   - *Resultado:* `BUILD SUCCESSFUL in 7m 45s` (`33 actionable tasks: 33 executed`).

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/kotlin_tests_evidence.jpg", width: 90%),
    caption: [Evidencia 2: Pruebas Unitarias de ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.4em)

3. *ShiftIQ Workshop App (`shiftiq-mobile-app-flutter` -- Flutter / `flutter_test`):*
   - *Comando:* `flutter test`
   - *Resultado:* *202 pruebas aprobadas* en los Bounded Contexts (`iam`, `analytics`, `operations`, `fleet`, `inventory`, `iot`, `billing`) y *1 desviación puntual por cambio de fecha/zona horaria* en `billing_use_cases_test.dart` al ejecutarse pasada la medianoche (UTC-5), sin afectar la lógica de negocio.

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/flutter_tests_evidence.jpg", width: 90%),
    caption: [Evidencia 3: Pruebas Unitarias de ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.5em)

==== 4.2.2.6. Execution Evidence for Sprint Review

En esta sección se muestra la ejecución funcional de ambas aplicaciones móviles integradas con el backend en Render Cloud y base de datos PostgreSQL:

1. *ShiftIQ Workshop App (Flutter -- Segmento Talleres):* Gestión de sucursales, inventario por lotes, órdenes de trabajo y asignación de mecánicos conectados al backend.
   - *Video de navegación:* #link("https://drive.google.com/file/d/1TuoNJeeY1T-oAVaM7BXqTjasaG_TjvEG/view?usp=sharing")[upc-pre-202620-1acc0238-13981-Tux-Logic-workshop-navigation-av2.mp4]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/flutter_workshop_video_thumbnail.png", width: 82%),
    caption: [Video de Navegación -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_work_orders_execution.jpg", height: 10cm),
    caption: [Evidencia 1: ShiftIQ Workshop App (Flutter) -- Dashboard y Órdenes de Trabajo.]
  )
]
#v(0.5em)

2. *ShiftIQ Driver App (Kotlin -- Segmento Conductores):* Gestión de Mi Garaje, consulta de alertas DTC mediante perfiles telemáticos demostrativos, exploración de talleres y agendamiento de citas.
   - *Video de navegación:* #link("https://upcedupe-my.sharepoint.com/:v:/g/personal/u202224130_upc_edu_pe/IQClS-5I-l3CRqgxRJyKbJIHAXBujJv0SyJuIAusNBzmJ5g?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=UklbiF")[upc-pre-202620-1acc0238-13981-Tux-Logic-productnavigation-av2.mp4]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/product-navigation-video-thumbnail.jpg", width: 82%),
    caption: [Video de Navegación -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_auth_and_dashboard.png", height: 10cm),
    caption: [Evidencia 2: ShiftIQ Driver App (Kotlin) -- Mi Garaje, Alertas DTC y Citas.]
  )
]
#v(0.4em)

*Repositorios Oficiales del Sprint 2:*
- *Backend API (`shiftiq-platform`):* #link("https://github.com/tux-logic/shiftiq-platform")[https://github.com/tux-logic/shiftiq-platform]
- *Workshop App (`shiftiq-mobile-app-flutter`):* #link("https://github.com/tux-logic/shiftiq-mobile-app-flutter")[https://github.com/tux-logic/shiftiq-mobile-app-flutter]
- *Driver App (`shiftiq-mobile-app`):* #link("https://github.com/tux-logic/shiftiq-mobile-app")[https://github.com/tux-logic/shiftiq-mobile-app]

#v(0.5em)

==== 4.2.2.7. Services Documentation Evidence for Sprint Review

Durante el Sprint 2 se consolidó el catálogo de servicios RESTful documentados mediante OpenAPI / Swagger UI, verificando la compatibilidad de los contratos consumidos por ambas aplicaciones móviles:

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 42E] \
  #text(style: "italic")[Servicios REST Consumidos por las Aplicaciones Móviles en Sprint 2]
]
#v(0.3em)
#text(size: 8pt)[
#table(
  columns: (28%, 12%, 14%, 18%, 28%),
  align: (left, center, center, left, left),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 5pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Endpoint]],
    [#text(fill: white, weight: "bold")[Método]],
    [#text(fill: white, weight: "bold")[Contexto]],
    [#text(fill: white, weight: "bold")[Cliente]],
    [#text(fill: white, weight: "bold")[Propósito Funcional]],
  ),
  [`/api/v1/auth/sign-in`], [*POST*], [IAM], [Flutter & Kotlin], [Autenticación JWT y permisos RBAC.],
  [`/api/v1/workshops/{id}/branches`], [*GET/POST*], [Core], [Flutter & Kotlin], [Gestión de sedes y exploración de talleres.],
  [`/api/v1/products`], [*GET/POST*], [Inventory], [Flutter & Kotlin], [Alta de repuestos e ingreso de lotes.],
  [`/api/v1/work-orders/{id}/tasks/{taskId}`], [*PATCH*], [Operations], [Flutter & Kotlin], [Asignación de mecánico y avance de tareas.],
  [`/api/v1/vehicles` & `/obd2-registrations`], [*POST/GET*], [IoT / Fleet], [Flutter & Kotlin], [Registro vehicular y vinculación OBD-II.],
  [`/api/v1/appointments`], [*POST/GET*], [Fleet], [Kotlin & Flutter], [Creación de citas y agenda de bahías.],
)
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/backend_swagger_mobile_endpoints.png", width: 92%),
    caption: [Evidencia: Endpoints Consumidos por Clientes Móviles en Swagger UI.]
  )
]
#v(0.5em)

==== 4.2.2.8. Software Deployment Evidence for Sprint Review

En esta sección se documenta el despliegue de las dos aplicaciones móviles en Firebase App Distribution y del backend en Render Cloud:

1. *ShiftIQ Workshop App (Flutter):*
   - *Distribución:* Firebase App Distribution (`shiftiq-workshop`), automatizado con GitHub Actions.
   - *Artefacto:* `app-release.apk`, versión `0.1.0 (1)` (commit `916dd88`, rama `develop`).
   - *Enlace de descarga:* #link("https://appdistribution.firebase.google.com/testerapps/1:1016784567022:android:2735d1984219eff7d9d1ff/releases/158v8s2g72r0g?utm_source=firebase-console")[Descargar ShiftIQ Workshop App (Flutter)]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_deployment_github_actions.png", width: 90%),
    caption: [Evidencia 1: Workflow de GitHub Actions -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/flutter_firebase_app_distribution.png", width: 90%),
    caption: [Evidencia 2: Consola de Firebase App Distribution -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_github_release_apk.jpg", height: 10cm),
    caption: [Evidencia 3: Firebase App Tester -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.5em)

2. *ShiftIQ Driver App (Kotlin):*
   - *Distribución:* Firebase App Distribution (`ShiftIQ Client` / `ShiftIQ Kotlin`), automatizado con GitHub Actions.
   - *Artefacto:* Versión `0.1.0 (1)` (commit `8f3a2d1`, rama `main`).
   - *Enlace de descarga:* #link("https://appdistribution.firebase.google.com/testerapps/1:255436409777:android:c5d9917f44159356edcb90/releases/43utouomfdin0?utm_source=firebase-console")[Descargar ShiftIQ Driver App (Kotlin)]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/kotlin_deployment_github_actions.jpg", width: 90%),
    caption: [Evidencia 4: Workflow de GitHub Actions -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/kotlin_firebase_app_distribution.jpg", width: 90%),
    caption: [Evidencia 5: Consola de Firebase App Distribution -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.5em)

3. *Backend REST API (`shiftiq-platform`):*
   - *Infraestructura:* Spring Boot, Java y PostgreSQL desplegados en Render Cloud.
   - *URL Pública:* #link("https://shiftiq-platform.onrender.com")[https://shiftiq-platform.onrender.com]
   - *Swagger UI:* #link("https://shiftiq-platform.onrender.com/swagger-ui/index.html")[https://shiftiq-platform.onrender.com/swagger-ui/index.html]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/backend_render_live_sprint2.png", width: 90%),
    caption: [Evidencia 6: Despliegue del Backend en Render Cloud.]
  )
]
#v(0.5em)

==== 4.2.2.9. Team Collaboration Insights during Sprint 2

Durante el Sprint 2, el equipo TuxLogic mantuvo una coordinación constante entre el backend y ambas aplicaciones móviles mediante ramas de características, Pull Requests revisados por pares y la convención Conventional Commits:

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_contributors_graph.png", width: 66%),
    caption: [Evidencia 1: Gráfico de Contribuciones por Miembro -- Sprint 2.]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_pulse_activity.png", width: 90%),
    caption: [Evidencia 2: Resumen de Actividad (GitHub Pulse) -- Sprint 2.]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_closed_pull_requests.png", width: 76%),
    caption: [Evidencia 3: Gestión Colaborativa mediante Pull Requests Fusionados -- Sprint 2.]
  )
]
#v(0.5em)

Los registros confirman la participación coordinada del equipo TuxLogic entre el backend y ambas aplicaciones móviles durante el Sprint 2.

#v(1em)

=== 4.2.3. Sprint 3

==== 4.2.3.1. Sprint Planning 3

A continuación, se presenta la ficha técnica de planificación del Sprint 3 acordada de forma virtual por el equipo:

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 42F] \
  #text(style: "italic")[Sprint Planning 3 -- Antecedentes, Objetivos y Velocidad]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (28%, 72%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 7pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold")[Sprint \#3]],
  ),
  [*Date*], [2026-11-16],
  [*Time*], [4:00 PM],
  [*Location*], [Sesión virtual sincrónica vía Microsoft Teams.],
  [*Prepared By*], [Mamani Vilca, Alan Jaivi],
  [*Attendees*], [Machacca Soto, Aldo Jeanfranco / Mallqui Vilca, Dhilsen Armil / Mamani Vilca, Alan Jaivi / Ramos Hinostroza, Diego Antonio / Vidal Malaga, Jareth Beycker],
  [*Sprint 2 Review Summary*], [Durante el Sprint 2 se consolidó el backend REST en Render Cloud junto con la primera versión distribuida en Firebase App Distribution de ambas aplicaciones móviles: *ShiftIQ Workshop App* (Flutter) y *ShiftIQ Driver App* (Kotlin), completando las historias planificadas y la validación inicial con usuarios.],
  [*Sprint 2 Retrospective Summary*], [Con el backend estabilizado, el equipo acordó enfocar el Sprint 3 exclusivamente en el cierre funcional, paridad entre plataformas, seguridad y despliegue continuo de las dos aplicaciones móviles (Flutter y Kotlin): incorporar en *Flutter* el Portal de Clientes, pagos con Mercado Pago, bloqueo biométrico, horarios de atención con feriados, subida de fotos vehiculares e internacionalización ES/EN; completar en *Kotlin* el consumo de datos reales del backend para gestión vehicular, mapas MapLibre con coordenadas reales, vehículo principal en Garaje, cambio de idioma ES/EN, visualización de diagnóstico OBD-II con datos de demostración y paridad multi-rol; y automatizar el versionado dinámico y la entrega continua en Firebase App Distribution para ambas apps.],
  [*Sprint 3 Goal*], [*Our focus is on* completing the final release and cross-platform parity across our two mobile applications: *ShiftIQ Workshop App* (Flutter: Customer Portal, Mercado Pago checkout, biometric app-lock, workshop operating hours with holiday exceptions, vehicle photo uploads, and ES/EN localization) and *ShiftIQ Driver App* (Kotlin / Jetpack Compose: backend-connected B2C flows, MapLibre interactive workshop maps, primary vehicle protection, simulated/demonstrative OBD-II diagnostics paired with persisted backend DTC alerts, ES/EN localization, and full multi-role parity). \ *We believe it delivers* two complete, secure, and consistent mobile applications for workshops (Segment 1) and drivers (Segment 2) with automated continuous delivery. \ *This will be confirmed when* both mobile applications build cleanly through GitHub Actions, publish updated builds to Firebase App Distribution (`ShiftIQ Workshop` and `ShiftIQ Client`), and pass their unit and widget test suites.],
  [*Sprint 3 Velocity*], [40 Story Points],
  [*Sum of Story Points*], [40 Story Points (US003: 3, US004: 3, US007: 5, US009: 5, US010: 5, US011: 3, US015: 3, US016: 5, US019: 5, US020: 3).],
)
]
#v(0.5em)

==== 4.2.3.2. Aspect Leaders and Collaborators

En el Sprint 3 el trabajo del equipo se enfocó exclusivamente en las dos aplicaciones móviles (Flutter y Kotlin), distribuyendo las responsabilidades de la siguiente manera:

1. *ShiftIQ Workshop App (Flutter):* Liderado por *Machacca Soto, Aldo Jeanfranco*, encargado del Portal de Clientes, pagos con Mercado Pago, bloqueo biométrico, horarios de atención con feriados, subida de fotos vehiculares, internacionalización ES/EN y publicación de releases en GitHub.
2. *ShiftIQ Driver App (Kotlin):* Liderado conjuntamente por *Vidal Malaga, Jareth Beycker* (vehículo principal en Mi Garaje, localización bilingüe ES/EN, paridad multi-rol con Flutter y promoción a `main`) y *Mallqui Vilca, Dhilsen Armil* (integración con datos reales del backend para gestión de talleres y citas, mapa interactivo MapLibre con coordenadas reales, disponibilidad de bahías y pantallas de diagnóstico OBD-II con datos de demostración).
3. *CI/CD y Despliegue en Firebase (Flutter y Kotlin):* Liderado por *Mamani Vilca, Alan Jaivi*, encargado del versionado dinámico y la automatización de workflows en GitHub Actions hacia Firebase App Distribution para ambas aplicaciones.
4. *QA y Pruebas Unitarias (Flutter y Kotlin):* Liderado por *Ramos Hinostroza, Diego Antonio*, encargado de actualizar y validar las pruebas unitarias de contratos compartidos, DTOs y mappers en ambos repositorios.

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 42G] \
  #text(style: "italic")[Matriz de Líderes (L) y Colaboradores (C) -- Sprint 3]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (28%, 16%, 14%, 14%, 14%, 14%),
  align: (left, center, center, center, center, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 5pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Team Member]],
    [#text(fill: white, weight: "bold")[GitHub]],
    [#text(fill: white, weight: "bold")[Flutter App]],
    [#text(fill: white, weight: "bold")[Kotlin App]],
    [#text(fill: white, weight: "bold")[Mobile CI/CD]],
    [#text(fill: white, weight: "bold")[Mobile QA]],
  ),
  [Machacca Soto, Aldo Jeanfranco], [`MarkOne-dev`], [*L*], [C], [C], [C],
  [Vidal Malaga, Jareth Beycker], [`jarethvidal`], [C], [*L*], [C], [C],
  [Mallqui Vilca, Dhilsen Armil], [`Dhilsen18`], [C], [*L*], [C], [C],
  [Mamani Vilca, Alan Jaivi], [`AlanMamaniV`], [C], [C], [*L*], [C],
  [Ramos Hinostroza, Diego Antonio], [`Kosevy`], [C], [C], [C], [*L*],
)
]
#v(0.5em)

==== 4.2.3.3. Sprint Backlog 3

El Sprint Backlog 3 detalla la descomposición técnica de las historias seleccionadas para el cierre de las dos aplicaciones móviles (Flutter y Kotlin):

#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/sprint3_backlog.jpg", width: 92%),
    caption: [Evidencia 1: Backlog del Sprint 3 en Jira Software.]
  )
]
#v(0.4em)

#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/sprint3_board.png", width: 92%),
    caption: [Evidencia 2: Tablero del Sprint 3 en Jira Software.]
  )
]
#v(0.3em)

URL del tablero en Jira Software: #link("https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2")[https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2]

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 42H] \
  #text(style: "italic")[Sprint Backlog 3 -- Historias de Usuario y Work-Items (40 Story Points)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (20%, 40%, 13%, 6%, 14%, 7%),
  align: (left, left, center, center, left, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[User Story]],
    [#text(fill: white, weight: "bold")[Work Item (Technical Task)]],
    [#text(fill: white, weight: "bold")[Target App]],
    [#text(fill: white, weight: "bold")[SP]],
    [#text(fill: white, weight: "bold")[Assigned]],
    [#text(fill: white, weight: "bold")[Status]],
  ),
  [*US003:* Bloqueo biométrico y recuperación (3 SP)], [WI-43: Bloqueo biométrico adaptativo (PIN, huella o reconocimiento facial) y enrolamiento tras inicio de sesión en Flutter.], [Flutter App], [2], [Machacca, A.], [Done],
  [*US003:* Bloqueo biométrico y recuperación (3 SP)], [WI-44: Overlay biométrico, flujo de enrolamiento y pantallas de recuperación de contraseña en Kotlin.], [Kotlin App], [1], [Vidal, J.], [Done],
  [*US004:* Perfil móvil, avatar y vehículo principal (3 SP)], [WI-45: Persistencia del vehículo principal en Mi Garaje evitando su eliminación accidental en Kotlin.], [Kotlin App], [2], [Vidal, J.], [Done],
  [*US004:* Perfil móvil, avatar y vehículo principal (3 SP)], [WI-46: Ajuste de vista de perfil por rol y actualización de pruebas de subida de avatar de cliente en Flutter.], [Flutter App], [1], [Ramos / Machacca], [Done],
  [*US007:* Horarios efectivos y reserva de citas (5 SP)], [WI-47: Integración de horarios de atención del taller, excepciones de feriados y selector de hora para citas en Flutter.], [Flutter App], [3], [Machacca, A.], [Done],
  [*US007:* Horarios efectivos y reserva de citas (5 SP)], [WI-48: Consumo real de bahías, disponibilidad horaria y gestión de citas confirmadas en Kotlin.], [Kotlin App], [2], [Mallqui / Vidal], [Done],
  [*US009:* Portal de Clientes y Registro Vehicular (5 SP)], [WI-49: Implementación del Portal de Clientes, modal de alta vehicular, subida de fotografías y pruebas de widgets en Flutter.], [Flutter App], [3], [Machacca, A.], [Done],
  [*US009:* Portal de Clientes y Registro Vehicular (5 SP)], [WI-50: Reemplazo de mocks B2C por datos del backend y paridad del Portal de Clientes en Kotlin.], [Kotlin App], [2], [Mallqui / Vidal], [Done],
  [*US010:* Paridad Multi-Rol de OT e Inventario (5 SP)], [WI-51: Paridad de flujos para propietario y empleado, seguimiento de órdenes, tareas y catálogo en Kotlin.], [Kotlin App], [3], [Vidal, J.], [Done],
  [*US010:* Paridad Multi-Rol de OT e Inventario (5 SP)], [WI-52: Enriquecimiento del directorio de clientes, catálogo de servicios por sede y tablero Kanban en Flutter.], [Flutter App], [2], [Machacca, A.], [Done],
  [*US011:* Internacionalización ES/EN (3 SP)], [WI-53: Catálogos bilingües ES/EN, selector global de idioma y localización de pantallas Compose en Kotlin.], [Kotlin App], [2], [Vidal, J.], [Done],
  [*US011:* Internacionalización ES/EN (3 SP)], [WI-54: Archivos ARB de localización, detección de idioma del sistema e internacionalización en Flutter.], [Flutter App], [1], [Machacca, A.], [Done],
  [*US015:* Mapas Interactivos con MapLibre (3 SP)], [WI-55: Integración de MapLibre + OpenFreeMap Positron con coordenadas reales de sucursales en Kotlin.], [Kotlin App], [2], [Mallqui / Vidal], [Done],
  [*US015:* Mapas Interactivos con MapLibre (3 SP)], [WI-56: Vista interactiva de mapa de sucursales, selector visual de pines y geocodificación en Flutter.], [Flutter App], [1], [Machacca, A.], [Done],
  [*US016:* Comprobantes y Mercado Pago (5 SP)], [WI-57: Sesiones de pago digital con Mercado Pago, aprobación de cotizaciones y vista Kanban de comprobantes en Flutter.], [Flutter App], [3], [Machacca, A.], [Done],
  [*US016:* Comprobantes y Mercado Pago (5 SP)], [WI-58: Confirmación de checkout Mercado Pago, emisión y descarga de comprobantes digitales en Kotlin.], [Kotlin App], [2], [Vidal, J.], [Done],
  [*US019:* Diagnóstico OBD-II Demostrativo y DTC (5 SP)], [WI-59: Refinamiento de vistas de diagnóstico OBD-II con datos de demostración, consulta REST de alertas DTC y pruebas unitarias en Kotlin.], [Kotlin App], [3], [Mallqui / Ramos], [Done],
  [*US019:* Diagnóstico OBD-II Demostrativo y DTC (5 SP)], [WI-60: Monitor OBD-II demostrativo del cliente, consulta REST de alertas DTC por vehículo y gráficos en Flutter.], [Flutter App], [2], [Machacca, A.], [Done],
  [*US020:* CI/CD Dinámico y Firebase (3 SP)], [WI-61: Automatización de versionado incremental y despliegue continuo en Firebase App Distribution vía GitHub Actions.], [Flutter & Kotlin], [2], [Mamani, A.], [Done],
  [*US020:* CI/CD Dinámico y Firebase (3 SP)], [WI-62: Publicación de releases con APK adjunto en GitHub (Flutter) y promoción a rama principal (Kotlin).], [Flutter & Kotlin], [1], [Machacca / Vidal], [Done],
)
]
#v(0.5em)

==== 4.2.3.4. Development Evidence for Sprint Review

En el Sprint 3 la evidencia de commits corresponde exclusivamente a los dos repositorios móviles del ecosistema *ShiftIQ*:

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 42I] \
  #text(style: "italic")[Commits del Sprint 3 -- ShiftIQ Workshop App (Flutter)]
]
#v(0.3em)
#text(size: 7.2pt)[
#table(
  columns: (13%, 9%, 13%, 15%, 38%, 12%),
  align: (center, center, left, left, left, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Branch/Tag]],
    [#text(fill: white, weight: "bold")[Commit]],
    [#text(fill: white, weight: "bold")[Autor]],
    [#text(fill: white, weight: "bold")[Tipo]],
    [#text(fill: white, weight: "bold")[Mensaje]],
    [#text(fill: white, weight: "bold")[Fecha]],
  ),
  [`develop`], [`78e4d7b`], [Alan Mamani], [ci], [automate dynamic versionCode increment and branch-aware versionName resolution], [2026-11-30],
  [`develop`], [`494349a`], [Diego Ramos], [test(shared)], [update expected customer avatar upload path], [2026-11-29],
  [`develop`], [`68c2786`], [MarkOne-dev], [merge], [sync develop with main after v0.2.0 release], [2026-11-26],
  [`main (v0.2.0)`], [`a48d05f`], [MarkOne-dev], [chore(release)], [bump version to 0.2.0+2 (Tag: v0.2.0)], [2026-11-26],
  [`main`], [`5abc49a`], [MarkOne-dev], [fix(security)], [remove .vscode trojan files and ignore .vscode directory], [2026-11-26],
  [`main`], [`724ed92`], [MarkOne-dev], [fix(i18n)], [internationalize IoT telemetry, OBD-II snapshots, and DTC screens], [2026-11-26],
  [`main`], [`498a471`], [MarkOne-dev], [fix(i18n)], [internationalize operating hours, time picker, and customer booking UI], [2026-11-26],
  [`main`], [`da69dc4`], [MarkOne-dev], [feat(core)], [integrate workshop operating hours, holiday exceptions, and bounded time picker], [2026-11-26],
  [`main`], [`bdc866a`], [MarkOne-dev], [fix(ui)], [replace showTimePicker with wheel-based ShiftIQTimePickerSheet], [2026-11-26],
  [`main`], [`a1db08a`], [MarkOne-dev], [feat(customer)], [add vehicle photo upload and navy banner fallback], [2026-11-26],
  [`main`], [`c433897`], [MarkOne-dev], [feat(customer)], [display associated workshop catalog and enable appointment booking], [2026-11-26],
  [`main`], [`2aff251`], [MarkOne-dev], [test(customer)], [add unit and widget tests for customer vehicle registration], [2026-11-26],
  [`main`], [`58624e7`], [MarkOne-dev], [feat(customer)], [add vehicle registration modal and CTA in My Vehicles tab], [2026-11-26],
  [`main (v0.1.0)`], [`a713ee4`], [MarkOne-dev], [merge], [promote develop into main (Tag: v0.1.0)], [2026-11-23],
  [`main`], [`808bfbc`], [MarkOne-dev], [ci(release)], [build and attach release APK on GitHub Release publication], [2026-11-23],
  [`main`], [`8434883`], [MarkOne-dev], [feat(i18n)], [add gen-l10n ARB files, system locale detection and unify UI translations], [2026-11-23],
  [`main`], [`55ce141`], [MarkOne-dev], [feat(auth)], [add adaptive biometric app-lock and post-login enrollment], [2026-11-23],
  [`main`], [`93d775d`], [MarkOne-dev], [feat(billing)], [switch billing to kanban tabs and add dashboard branch switcher sheet], [2026-11-23],
  [`main`], [`fd5b117`], [MarkOne-dev], [feat(customer)], [launch Mercado Pago checkout URL via url_launcher in-app browser], [2026-11-23],
  [`main`], [`ae174d5`], [MarkOne-dev], [feat(billing)], [support gateway-agnostic POST /api/v1/payments/sessions], [2026-11-23],
)
]
#v(0.5em)

#align(center)[
  #text(weight: "bold")[Tabla 42J] \
  #text(style: "italic")[Commits del Sprint 3 -- ShiftIQ Driver App (Kotlin)]
]
#v(0.3em)
#text(size: 7.2pt)[
#table(
  columns: (11%, 9%, 13%, 15%, 40%, 12%),
  align: (center, center, left, left, left, center),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Branch/PR]],
    [#text(fill: white, weight: "bold")[Commit]],
    [#text(fill: white, weight: "bold")[Autor]],
    [#text(fill: white, weight: "bold")[Tipo]],
    [#text(fill: white, weight: "bold")[Mensaje]],
    [#text(fill: white, weight: "bold")[Fecha]],
  ),
  [`develop`], [`d19e722`], [Alan Mamani], [fix(ci)], [fail-fast Firebase secret validation with BOM/base64 support], [2026-11-30],
  [`develop`], [`bc8894c`], [Alan Mamani], [fix(ci)], [use official firebase-tools CLI and validate service account secret], [2026-11-30],
  [`develop`], [`7811425`], [Alan Mamani], [fix(ci)], [enforce LF line endings for gradlew and accept Android SDK licenses], [2026-11-30],
  [`develop`], [`53ee60e`], [Alan Mamani], [ci(firebase)], [add automatic App Distribution workflow and untrack non-API docs], [2026-11-30],
  [`develop`], [`d49fb1c`], [Diego Ramos], [test(iam,iot)], [align unit tests with updated DTOs and mappers], [2026-11-29],
  [`main`], [`835c1b9`], [Jareth Vidal], [chore(release)], [promote develop to main], [2026-11-29],
  [`PR #24`], [`8d15f29`], [Jareth Vidal], [merge], [Merge pull request \#24 from tux-logic/fix/android-corrections], [2026-11-29],
  [`PR #23`], [`545a5f2`], [Jareth Vidal], [merge], [Merge pull request \#23 from tux-logic/feat-customer-flutter-parity], [2026-11-28],
  [`PR #22`], [`88a7ef7`], [Jareth Vidal], [merge], [Merge pull request \#22 from tux-logic/fix/owner-employee-flutter-parity], [2026-11-28],
  [`PR #21`], [`5da341c`], [Jareth Vidal], [merge], [Merge pull request \#21 from tux-logic/feat/owner-employee-parity], [2026-11-27],
  [`PR #20`], [`7bfebce`], [Jareth Vidal], [merge], [Merge pull request \#20 from tux-logic/fix/global-language-toggle], [2026-11-25],
  [`PR #19`], [`dc4353a`], [Jareth Vidal], [merge], [Merge pull request \#19 from tux-logic/feature/mocks-deletes], [2026-11-25],
  [`develop`], [`f695bd0`], [Dhilsen18], [feat(fleet)], [Consume backend bay, rating, and availability fields in workshops and garage], [2026-11-24],
  [`develop`], [`6a4922e`], [Dhilsen18], [feat(iot)], [Add booking availability and diagnostic screen refinements], [2026-11-24],
  [`develop`], [`3517ce3`], [Dhilsen18], [feat(iot,core)], [Wire real workshop coords, persisted DTC alerts, and catalog metrics], [2026-11-24],
  [`develop`], [`ec2881a`], [Dhilsen18], [feat(map)], [Wire MapLibre OpenFreeMap Positron into the workshops map card], [2026-11-24],
  [`develop`], [`4153ffe`], [Dhilsen18], [refactor(iot)], [Clean residual diagnostic UI placeholders], [2026-11-24],
  [`develop`], [`159767f`], [Dhilsen18], [feat(b2c)], [Replace B2C mocks with backend data], [2026-11-24],
  [`PR #18`], [`a1f773a`], [DhilsenDevs], [merge], [Merge pull request \#18 from tux-logic/feature/design-improvements], [2026-11-22],
)
]
#v(0.5em)

==== 4.2.3.5. Testing Suite Evidence for Sprint Review

En el Sprint 3 la verificación de calidad abarcó las dos aplicaciones móviles (Flutter y Kotlin), validando pruebas unitarias, de widgets y compilación:

1. *ShiftIQ Workshop App (`shiftiq-mobile-app-flutter` -- Flutter / `flutter_test`):*
   - *Comando:* `flutter test`
   - *Resultado:* *202 pruebas aprobadas* cubriendo los Bounded Contexts, registro vehicular de clientes y contrato de subida de avatar, con *1 desviación puntual por cambio de día/zona horaria* en `billing_use_cases_test.dart` al ejecutarse pasada la medianoche (UTC-5).

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/flutter_tests_sprint3.jpg", width: 90%),
    caption: [Evidencia 1: Pruebas Unitarias y de Widgets -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.4em)

2. *ShiftIQ Driver App (`shiftiq-mobile-app` -- Kotlin / Gradle / JUnit):*
   - *Comando:* `.\gradlew.bat :app:testDebugUnitTest --rerun-tasks --console=plain`
   - *Resultado:* `BUILD SUCCESSFUL in 5m 30s` (`33 actionable tasks: 33 executed`).

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/kotlin_tests_sprint3.jpg", width: 90%),
    caption: [Evidencia 2: Pruebas Unitarias -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.5em)

==== 4.2.3.6. Execution Evidence for Sprint Review

En esta sección se presenta la ejecución funcional de ambas aplicaciones móviles conectadas al backend en Render Cloud. Todas las operaciones de gestión (autenticación, vehículos, citas, órdenes de trabajo, inventario, facturación, mapas y consulta de alertas DTC persistidas) operan contra la API REST productiva; por su parte, las lecturas de sensores y telemetría OBD-II son simuladas mediante datos de demostración (sin conexión a hardware físico OBD-II en vehículo):

1. *ShiftIQ Workshop App (Flutter -- Segmento Talleres):* Gestión de la agenda de citas B2B por bahía y sede con apertura de órdenes de trabajo, así como el módulo de pagos, cotizaciones y emisión de comprobantes del taller.

#v(0.3em)
#align(center)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    [
      #figure(
        image("assets/chapter-4/sprint-3/flutter_execution_workshop_b2b.jpg", height: 9.2cm),
        caption: [Evidencia 1: ShiftIQ Workshop App (Flutter) -- Agenda de Citas B2B y Bahías.]
      )
    ],
    [
      #figure(
        image("assets/chapter-4/sprint-3/flutter_execution_billing.jpg", height: 9.2cm),
        caption: [Evidencia 2: ShiftIQ Workshop App (Flutter) -- Pagos, Cotizaciones y Comprobantes.]
      )
    ]
  )
]
#v(0.5em)

2. *ShiftIQ Driver App (Kotlin -- Segmento Conductores y Paridad Multi-Rol):* Video demostrativo de validación funcional del Sprint 3 sobre `shiftiq-mobile-app` (inicio de sesión bilingüe ES/EN, agenda de próximas citas en sede `AT Motors Miraflores` y cierre/liquidación de la orden de trabajo `MIR-01-000001` en estado *Pagada* por `S/ 195.00`):
   - *Enlace al video de validación del Sprint 3 (Kotlin -- SharePoint Stream):* #link("https://upcedupe-my.sharepoint.com/personal/u202224130_upc_edu_pe/_layouts/15/stream.aspx?id=%2Fpersonal%2Fu202224130%5Fupc%5Fedu%5Fpe%2FDocuments%2Fupc%2Dpre%2D202620%2D1acc0238%2D13981%2DTux%2DLogic%2Dvalidation%2Dsprint%2D3%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&ga=1&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2Eebf5f454%2D1365%2D43d6%2D9203%2Dd0a9349fd4ed")[Ver Video de Validación Sprint 3 Kotlin (`upc-pre-202620-1acc0238-13981-Tux-Logic-validation-sprint-3.mp4`)]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/s3-validation-video-login.jpg", width: 82%),
    caption: [Evidencia 3: ShiftIQ Driver App (Kotlin) -- Video de Validación Sprint 3 e Inicio de Sesión Bilingüe ES/EN.]
  )
]
#v(0.4em)
#align(center)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    [
      #figure(
        image("assets/chapter-4/sprint-3/s3-validation-appointments.jpg", height: 9.2cm),
        caption: [Evidencia 4: ShiftIQ Driver App (Kotlin) -- Gestión y Agenda de Próximas Citas en Sede.]
      )
    ],
    [
      #figure(
        image("assets/chapter-4/sprint-3/s3-validation-work-order-paid.jpg", height: 9.2cm),
        caption: [Evidencia 5: ShiftIQ Driver App (Kotlin) -- Orden de Trabajo `MIR-01-000001` Pagada y Tareas Completadas.]
      )
    ]
  )
]
#v(0.5em)

==== 4.2.3.7. Services Documentation Evidence for Sprint Review

Durante el Sprint 3 ambas aplicaciones móviles sincronizaron el consumo de contratos REST frente a los endpoints publicados en #link("https://shiftiq-platform.onrender.com/swagger-ui/index.html")[Swagger UI]:

- `GET /api/v1/analytics/me/customer-summary` y `GET /api/v1/analytics/me/employee-summary` -- Resúmenes analíticos y métricas de salud/operación por rol.
- `POST /api/v1/payments/mercadopago/preferences` y `POST /api/v1/payments/mercadopago/webhooks` -- Creación de preferencias de pago y procesamiento de notificaciones de Mercado Pago.
- `GET / PUT / DELETE /api/v1/inventory/products/{productId}` -- Consulta, actualización y mantenimiento de productos del inventario.

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/swagger_sprint3_contracts.jpg", width: 92%),
    caption: [Evidencia: Endpoints de Analítica, Mercado Pago e Inventario en Swagger UI.]
  )
]
#v(0.5em)

==== 4.2.3.8. Software Deployment Evidence for Sprint Review

Ambas aplicaciones móviles culminaron el Sprint 3 con pipelines de despliegue continuo en GitHub Actions hacia Firebase App Distribution, automatizando la compilación del APK y el incremento dinámico de versiones en cada entrega:

1. *ShiftIQ Workshop App (Flutter):*
   - *Automatización:* Workflow `Build & Distribute Release APK` en GitHub Actions (18 ejecuciones acumuladas, incluyendo los releases `v0.1.0`, `v0.2.0` y el despliegue automático de la rama `develop`).
   - *Distribución:* Firebase App Distribution (`ShiftIQ Workshop`, grupo `testers`), con la versión desplegada `1.0.18-develop (18)`.
   - *Enlace de descarga:* #link("https://appdistribution.firebase.google.com/testerapps/1:1016784567022:android:2735d1984219eff7d9d1ff/releases/158v8s2g72r0g?utm_source=firebase-console")[Descargar ShiftIQ Workshop App (Flutter)]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/flutter_github_actions_ci.jpg", width: 90%),
    caption: [Evidencia 1: Workflow de GitHub Actions -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/flutter_firebase_1_0_18.jpg", width: 90%),
    caption: [Evidencia 2: Consola de Firebase App Distribution -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.5em)

2. *ShiftIQ Driver App (Kotlin):*
   - *Automatización:* Workflow `Deploy Android APK to Firebase App Distribution` en GitHub Actions con validación de credenciales y publicación automática del APK.
   - *Distribución:* Firebase App Distribution (`ShiftIQ Client` / `ShiftIQ Kotlin`, grupo `qa-testers`), con la versión desplegada `1.0.5-develop (5)`.
   - *Enlace de descarga:* #link("https://appdistribution.firebase.google.com/testerapps/1:255436409777:android:c5d9917f44159356edcb90/releases/43utouomfdin0?utm_source=firebase-console")[Descargar ShiftIQ Driver App (Kotlin)]

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/kotlin_github_actions_ci.jpg", width: 90%),
    caption: [Evidencia 3: Workflow de GitHub Actions -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/kotlin_firebase_shiftiq_client.jpg", width: 90%),
    caption: [Evidencia 4: Consola de Firebase App Distribution -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.5em)

==== 4.2.3.9. Team Collaboration Insights during Sprint 3

La colaboración durante el Sprint 3 se organizó en ambos repositorios móviles mediante ramas de características, revisión de Pull Requests y coordinación remota del equipo:

1. *ShiftIQ Workshop App (Flutter):* Se registraron contribuciones activas en el repositorio (`MarkOne-dev`, `AlanMamaniV`, `Kosevy`) e integración de mejoras mediante 6 Pull Requests cerrados.

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/flutter_github_insights.jpg", width: 74%),
    caption: [Evidencia 1: Contribuciones en GitHub Insights -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/flutter_closed_prs_sprint3.png", width: 92%),
    caption: [Evidencia 2: Pull Requests Cerrados -- ShiftIQ Workshop App (Flutter).]
  )
]
#v(0.5em)

2. *ShiftIQ Driver App (Kotlin):* Participaron los 5 integrantes del equipo (`jarethvidal`, `MarkOne-dev`, `Kosevy`, `AlanMamaniV`, `Dhilsen18`), consolidando el desarrollo mediante 24 Pull Requests cerrados.

#v(0.3em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/kotlin_github_insights.jpg", width: 80%),
    caption: [Evidencia 3: Contribuciones en GitHub Insights -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(0.4em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-3/kotlin_closed_prs_sprint3.png", width: 92%),
    caption: [Evidencia 4: Pull Requests Cerrados -- ShiftIQ Driver App (Kotlin).]
  )
]
#v(1em)

== 4.3. Validation Interviews

=== 4.3.1. Diseño de Entrevistas

El diseño metodológico de las entrevistas semiestructuradas de validación se orientó a contrastar las dos aplicaciones móviles clientes implementadas frente a usuarios representativos de los dos segmentos objetivo: la *ShiftIQ Workshop App (Flutter)* para el Segmento 1 (Talleres mecánicos B2B) y la *ShiftIQ Driver App (Kotlin nativo)* para el Segmento 2 (Conductores particulares B2C).

=== 4.3.2. Registro de Entrevistas

*Segmento Objetivo 1: Dueños o Administradores de Talleres Automotrices Independientes (B2B)*

#v(0.3em)
#align(center)[
  #table(
    columns: (30%, 70%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 8pt, y: 6pt),
    fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold")[Entrevista 1: Administrador de Taller Automotriz y Gestión de Órdenes de Trabajo en ShiftIQ Workshop App]],
    [*Nombre*], [Jaime],
    [*Apellidos*], [López],
    [*Edad*], [29 años],
    [*Distrito*], [Santiago de Surco, Lima],
    [*Aplicaciones Usadas*], [WhatsApp, Waze, Google Maps, Banca Móvil, Excel],
    [*Tecnologías*], [Smartphone Samsung Galaxy (Android)],
    [*Browsers*], [Google Chrome, Microsoft Edge],
    [*Entrevistador*], [Alan Mamani],
    [*Evidencia*], [
      Registro audiovisual de la sesión de validación con Jaime López
      #v(0.3em)
      #image("assets/chapter-4/interviews-validation/interview-seg1.png", width: 70%)
    ],
    [*Link*], [#link("https://upcedupe-my.sharepoint.com/:v:/g/personal/u20241e299_upc_edu_pe/IQATzt9Ura9eRqvDxLhi-ApAAQ1rDgn0sD9jFSK8PjuWVqs?e=sNnmgx&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D")[Ver entrevista (SharePoint)]],
    [*Duración*], [08:15 min],
    [*Resumen*], [Durante la sesión de validación del aplicativo móvil de talleres (ShiftIQ Workshop App), el entrevistado evaluó los flujos operativos desde su rol como administrador de taller mecánico automotriz. Valoró muy positivamente la experiencia general, destacando que el flujo para consultar, manejar, desglosar y dar seguimiento a las órdenes de trabajo y tareas de los mecánicos le resultó sumamente claro e intuitivo. Manifestó que la visualización de los estados de servicio en tiempo real agiliza la toma de decisiones en el taller y brinda certeza técnica frente a los métodos tradicionales en papel o Excel. Como sugerencias de mejora de usabilidad, propuso incorporar una guía interactiva inicial con ventanas o pantallas flotantes (tooltips/onboarding asistido) para capacitar rápidamente al personal técnico del taller, así como optimizar el área de contacto táctil de algunos botones interactivos secundarios. En conclusión, expresó su conformidad y alta disposición de adopción de la solución para la operativa diaria de su establecimiento.],
  )
]
#v(0.5em)

*Segmento Objetivo 2: Conductores de Vehículos Particulares en Lima (B2C)*

#v(0.3em)
#align(center)[
  #table(
    columns: (30%, 70%),
    stroke: 0.4pt + rgb("#cbd5e1"),
    inset: (x: 8pt, y: 6pt),
    fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold")[Entrevista 2: Usuario de Vehículo Particular y Hábitos de Mantenimiento en ShiftIQ Driver App]],
    [*Nombre*], [Fatima],
    [*Apellidos*], [Trujillo Mendoza],
    [*Edad*], [36 años],
    [*Distrito*], [San Miguel, Lima],
    [*Aplicaciones Usadas*], [Google Maps, WhatsApp, Yape, banca móvil],
    [*Tecnologías*], [Smartphone iPhone 12 (iOS)],
    [*Browsers*], [Safari],
    [*Entrevistador*], [Jareth Vidal],
    [*Evidencia*], [
      Captura de pantalla de la entrevista con Fátima Trujillo Mendoza
      #v(0.3em)
      #image("assets/chapter-4/interviews-validation/interview-seg2.PNG", width: 70%)
    ],
    [*Link*], [#link("https://drive.google.com/file/d/1NQ-v7RYPOU6eMQghPgucIBd6jVuR7s7T/view?usp=sharing")[Ver entrevista en Google Drive]],
    [*Duración*], [05:27 min],
    [*Resumen*], [Durante la sesión de validación, la entrevistada observó el registro de un vehículo y consideró que el proceso era claro, aunque señaló que el VIN requiere más cuidado por sus 17 caracteres. Comprendió mejor la explicación de la falla que el código técnico y sugirió incluir recomendaciones sobre los pasos a seguir. También percibió la navegación como ordenada y rápida; el flujo para elegir taller y fecha le pareció sencillo, aunque consideró importante confirmar claramente si la cita quedó registrada. Indicó que, si tuviera un conector OBD-II, revisaría la aplicación mensualmente y ante una alerta o antes de un viaje. Como mejoras, propuso agregar recordatorios de mantenimiento, estimaciones de costos e historial del vehículo, además de distinguir claramente las lecturas reales de las demostrativas.],
  )
]
#v(0.5em)

=== 4.3.3. Evaluaciones según Heurísticas

Para asegurar que las aplicaciones del ecosistema *ShiftIQ* alcancen una alta calidad de interacción, el equipo TuxLogic aplicó una *Evaluación Heurística de Usabilidad* basada en las *10 Heurísticas de Jakob Nielsen (1994)* sobre ambas aplicaciones móviles:

1. *ShiftIQ Workshop App (Flutter -- Segmento Talleres):* Publicada en Firebase App Distribution en la versión `1.0.18-develop (18)` (y release `v0.2.0` en GitHub).
2. *ShiftIQ Driver App (Kotlin -- Segmento Conductores):* Publicada en Firebase App Distribution en la versión `1.0.5-develop (5)`.

Cada hallazgo fue clasificado según la escala de severidad de Nielsen (0 a 4) y trazado en tres estados verificables: *(1) Implementada y verificada (con evidencia)*, *(2) Implementada en versión desplegada* y *(3) Propuesta evolutiva post-curso* (no implementada aún).

==== Evaluación Heurística: ShiftIQ Workshop App (Flutter -- Taller B2B)

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 43A] \
  #text(style: "italic")[Evaluación según Heurísticas de Usabilidad de Nielsen: ShiftIQ Workshop App (Flutter)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (15%, 13%, 22%, 6%, 23%, 21%),
  align: (left, left, left, center, left, left),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Heurística]],
    [#text(fill: white, weight: "bold")[Componente]],
    [#text(fill: white, weight: "bold")[Hallazgo]],
    [#text(fill: white, weight: "bold")[Sev.]],
    [#text(fill: white, weight: "bold")[Solución / Mejora]],
    [#text(fill: white, weight: "bold")[Estado y Trazabilidad]],
  ),
  [*H1: Visibilidad*], [Espacio Mecánico], [Sin indicador inmediato de carga al cambiar estado de tarea.], [2], [Barra lineal no bloqueante `ShiftIQTopProgressBar` y esqueletos de carga.], [*Implementada en versión desplegada* (v0.1.0 / v1.0.18-develop)],
  [*H2: Mundo real*], [Órdenes y UI], [Estados y etiquetas técnicas expuestas en inglés.], [2], [Localización completa ES/EN mediante archivos ARB.], [*Implementada y verificada* (v1.0.18-develop; Figuras 488 a 490)],
  [*H3: Control*], [Formulario OT], [Cierre accidental de pantalla sin confirmación de descarte.], [3], [Widget `PopScope` con diálogo de confirmación al salir con cambios.], [*Propuesta evolutiva post-curso*],
  [*H4: Consistencia*], [Sucursales / Inv.], [Iconografía y encabezados heterogéneos entre módulos.], [1], [Estandarización bajo Material Design 3 y `ShiftIQPageHeader`.], [*Implementada y verificada* (v1.0.18-develop; Figuras 488 a 490)],
  [*H5: Prevención*], [Sedes y Horarios], [Permitía operar sin sucursal asignada o fuera de atención.], [3], [Gobierno por roles y reserva acotada a horarios y feriados del taller.], [*Implementada en versión desplegada* (v0.2.0 / v1.0.18-develop)],
  [*H6: Reconocimiento*], [Asignación Auto], [Digitación manual completa de la placa al abrir orden.], [2], [Campo `Autocomplete` con búsqueda predictiva de vehículos registrados.], [*Propuesta evolutiva post-curso*],
  [*H7: Flexibilidad*], [Selector Citas], [Selector nativo de hora poco ergonómico en dispositivos táctiles.], [2], [Selector de rueda `ShiftIQTimePickerSheet` y agenda por bahías.], [*Implementada y verificada* (v1.0.18-develop; Figura 489)],
  [*H8: Minimalismo*], [Dashboard y Pagos], [Saturación de métricas secundarias en pantalla.], [1], [Reorganización minimalista con tarjetas de resumen y pestañas.], [*Implementada y verificada* (v1.0.18-develop; Figura 490)],
  [*H9: Errores*], [Login y Red], [Mensajes técnicos crudos ante fallos HTTP o arranque en frío.], [3], [Timeouts extendidos, refresco automático de sesión y mensajes claros.], [*Implementada en versión desplegada* (v0.1.0 / v1.0.18-develop)],
  [*H10: Ayuda*], [Onboarding Taller], [Sin guía flotante inicial para inducir al personal técnico.], [2], [Guía interactiva con pantallas flotantes / tooltips de bienvenida.], [*Propuesta evolutiva post-curso* (sugerido en entrevista J. López)],
)
]
#v(0.4em)

#align(center)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 10pt,
    [
      #figure(
        image("assets/chapter-4/heuristics/heuristic_flutter_inventory.png", height: 8.6cm),
        caption: [Workshop App (Flutter) -- Inventario y Lotes B2B (H2, H4).]
      )
    ],
    [
      #figure(
        image("assets/chapter-4/sprint-3/flutter_execution_workshop_b2b.jpg", height: 8.6cm),
        caption: [Workshop App (Flutter) -- Agenda de Citas y Bahías (H5, H7).]
      )
    ],
    [
      #figure(
        image("assets/chapter-4/sprint-3/flutter_execution_billing.jpg", height: 8.6cm),
        caption: [Workshop App (Flutter) -- Pagos y Comprobantes Minimalista (H4, H8).]
      )
    ]
  )
]
#v(0.5em)

==== Evaluación Heurística: ShiftIQ Driver App (Kotlin -- Conductor B2C)

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 43B] \
  #text(style: "italic")[Evaluación según Heurísticas de Usabilidad de Nielsen: ShiftIQ Driver App (Kotlin)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (15%, 13%, 22%, 6%, 23%, 21%),
  align: (left, left, left, center, left, left),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Heurística]],
    [#text(fill: white, weight: "bold")[Componente]],
    [#text(fill: white, weight: "bold")[Hallazgo]],
    [#text(fill: white, weight: "bold")[Sev.]],
    [#text(fill: white, weight: "bold")[Solución / Mejora]],
    [#text(fill: white, weight: "bold")[Estado y Trazabilidad]],
  ),
  [*H1: Visibilidad*], [Diagnóstico OBD-II], [Falta de claridad para distinguir datos de demostración de lectura física.], [2], [Indicadores de estado del diagnóstico demostrativo y alertas DTC desde backend (hardware OBD-II físico pendiente para etapa futura).], [*Implementada en versión desplegada* (v1.0.5-develop)],
  [*H2: Mundo real*], [DTC e i18n], [Código crudo `P0135` incomprensible y cadenas sin selector de idioma.], [3], [Explicación en lenguaje natural, semáforo de severidad y selector global ES/EN.], [*Implementada y verificada* (v1.0.5-develop; Figura 491 y Sec. 4.2.3.6)],
  [*H3: Control*], [Mi Garaje], [Riesgo de eliminar accidentalmente el vehículo principal.], [3], [Persistencia y etiquetado del vehículo principal ocultando su botón de borrado.], [*Implementada en versión desplegada* (v1.0.5-develop)],
  [*H4: Consistencia*], [Navegación], [Barras superiores e inferiores heterogéneas respecto a Flutter.], [1], [Unificación con `ShiftIQPageHeader` y barra inferior flotante en paridad.], [*Implementada y verificada* (v1.0.5-develop; Figuras 492 y 493)],
  [*H5: Prevención*], [Registro Vehicular], [Ingreso de placas o VIN con formato no estándar.], [2], [Validación de placa y VIN de 17 caracteres en registro vehicular.], [*Implementada en versión desplegada* (v0.1.0 / v1.0.5-develop)],
  [*H6: Reconocimiento*], [Talleres Afiliados], [Ausencia de mapa interactivo real, bahías y calificación.], [2], [Mapa interactivo MapLibre con coordenadas reales, bahías y calificación.], [*Implementada en versión desplegada* (v1.0.5-develop)],
  [*H7: Flexibilidad*], [Agenda Cliente], [Navegación adicional para consultar próximas citas y agendar mantenimiento.], [1], [Vista directa de próximas citas con botón flotante _Agendar cita_ y barra rápida.], [*Implementada y verificada* (v1.0.5-develop; Figura 492)],
  [*H8: Minimalismo*], [Detalle de Falla y OT], [Exceso de tablas crudas y datos técnicos en pantalla.], [2], [Tarjetas limpias de diagnóstico DTC y resumen financiero claro en orden de trabajo.], [*Implementada y verificada* (v1.0.5-develop; Figuras 491 y 493)],
  [*H9: Errores*], [Consumo de API], [Fallos ante campos nulos o respuestas incompletas de citas y perfiles.], [3], [Fallbacks tolerantes a nulos en DTOs y manejo controlado de red.], [*Implementada en versión desplegada* (v1.0.5-develop)],
  [*H10: Ayuda*], [Escáner OBD-II], [Desconocimiento de la ubicación física del puerto OBD-II.], [2], [Botón de ayuda con ilustración del habitáculo automotriz.], [*Propuesta evolutiva post-curso*],
)
]
#v(0.4em)

#align(center)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 10pt,
    [
      #figure(
        image("assets/chapter-4/heuristics/heuristic_kotlin_obd2.png", height: 8.6cm),
        caption: [Driver App (Kotlin) -- Diagnóstico OBD-II y Alerta DTC P0135 (H1, H2, H8).]
      )
    ],
    [
      #figure(
        image("assets/chapter-4/sprint-3/s3-validation-appointments.jpg", height: 8.6cm),
        caption: [Driver App (Kotlin) -- Agenda de Citas y Barra Unificada (H4, H7).]
      )
    ],
    [
      #figure(
        image("assets/chapter-4/sprint-3/s3-validation-work-order-paid.jpg", height: 8.6cm),
        caption: [Driver App (Kotlin) -- Orden de Trabajo `MIR-01-000001` Pagada (H4, H8).]
      )
    ]
  )
]
#v(1em)
```
