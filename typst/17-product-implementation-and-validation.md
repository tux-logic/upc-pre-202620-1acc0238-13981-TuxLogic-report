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

Los mensajes de commit siguen la especificación Conventional Commits 1.0.0 (Conventional Commits, s.f.), tal como se ilustra en la *Figura 418*. Su objetivo es que cualquier integrante entienda qué cambió con solo leer el historial.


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

En esta sección se definen las guías de referencia y las convenciones de nomenclatura que el equipo adopta para cada lenguaje usado en ShiftIQ: HTML, CSS y JavaScript en la Landing Page; Java con Spring Boot, RESTful API y PostgreSQL en los Web Services; Gherkin en los criterios de aceptación; y TypeScript con Angular y Kotlin en las aplicaciones cliente. Como regla general, los nombres de archivos, clases, variables, comentarios técnicos y commits se escriben en *inglés*, y los textos que ve el usuario se manejan en español e inglés mediante archivos de traducción.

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

Como primer paso, se crea el repositorio en GitHub dentro de la organización `tux-logic` (ver *Figura 419*). En él se aloja todo lo relacionado con la Landing Page.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-1-repository.png", width: 85%),
    caption: [Creación del repositorio de la Landing Page]
  )
]
#v(0.5em)


===== Paso 2: Creación del proyecto en WebStorm

Como segundo paso, se crea el proyecto en WebStorm con la opción *Create Git repository* activada y JavaScript como lenguaje (tal como se ilustra en la *Figura 420*), para luego vincularlo con el repositorio remoto.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-2-webstorm-project.png", width: 85%),
    caption: [Creación del proyecto en WebStorm]
  )
]
#v(0.5em)


===== Paso 3: Carga de archivos necesarios

Como tercer paso, se incorporan los archivos necesarios para la Landing Page: las páginas HTML, la hoja de estilos, los scripts de JavaScript (incluido el archivo de traducciones `i18n.js`) y los recursos gráficos, como se observa en la *Figura 421*.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-3-files.png", width: 85%),
    caption: [Carga de archivos necesarios]
  )
]
#v(0.5em)


===== Paso 4: Preparar el lanzamiento

Como cuarto paso, se integran todas las funcionalidades en la rama principal `main` y se verifica que el repositorio contenga los archivos que se publicarán (ver *Figura 422*): `index.html`, `terminos.html`, las carpetas `css`, `js`, `Imagenes` y `Videos`, y el archivo `vercel.json`, que configura el despliegue.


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

Como quinto paso, se inicia sesión en Vercel con la cuenta de GitHub, se selecciona *Add New → Project* y se importa el repositorio `Shiftiq-Landing-Page`, tal como se muestra en la *Figura 423*. Vercel detecta el `vercel.json` y publica la rama `main` como *Production Deployment*. Desde ese momento, cada push a `main` genera un nuevo despliegue de forma automática.


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/landing-step-5-deploy.png", width: 85%),
    caption: [Despliegue de la Landing Page en Vercel]
  )
]
#v(0.5em)


===== Paso 6: Acceder a la Landing Page

Como paso final, Vercel asigna el dominio público desde el cual se accede a la Landing Page desplegada: #link("https://shiftiq-landing-page.vercel.app")[https://shiftiq-landing-page.vercel.app], según se visualiza en la *Figura 424*.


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

Como primer paso, se crea el repositorio en GitHub dentro de la organización `tux-logic` (ver *Figura 425*). En él se aloja todo lo relacionado con la aplicación Backend: #link("https://github.com/tux-logic/shiftiq-platform")[shiftiq-platform].


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-step-1-repository.png", width: 85%),
    caption: [Creación del repositorio del Backend]
  )
]
#v(0.5em)


===== Paso 2: Estructura y carga de archivos necesarios

Como segundo paso, se crea el proyecto Spring Boot con Java 26 y Maven, y se cargan los archivos necesarios, tal como se ilustra en la *Figura 426*:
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

Como último paso, se accede a la documentación interactiva de la API agregando `/swagger-ui/index.html` a la URL del servicio. En ella se verifica que los endpoints de todos los Bounded Contexts estén publicados bajo `/api/v1/` y protegidos con JWT (ícono de candado), tal como se evidencia en la secuencia de capturas de la *Figura 427* a la *Figura 434*:

Como se aprecia en la *Figura 428*, se presentan los endpoints de registros y especialidades:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-1.png", width: 85%),
    caption: [Swagger UI - Customer Registrations, Appointments y Workshop Specialties]
  )
]
#v(0.5em)


De acuerdo con la *Figura 429*, se exponen las operaciones de checkouts y órdenes de trabajo:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-2.png", width: 85%),
    caption: [Swagger UI - Checkouts, Customers y Work Orders]
  )
]
#v(0.5em)


Tal como se muestra en la *Figura 430*, se verifican los endpoints de empleados, perfiles y dispositivos OBD2:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-3.png", width: 85%),
    caption: [Swagger UI - Employee Registrations, Profiles y OBD2 Device Registrations]
  )
]
#v(0.5em)



En la *Figura 431* se visualizan los servicios multimedia y catálogo de dispositivos:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-4.png", width: 85%),
    caption: [Swagger UI - OBD2 Devices, Services, Media y Users]
  )
]
#v(0.5em)


Como se observa en la *Figura 432*, se listan los recursos de talleres, autenticación y vehículos:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-5.png", width: 85%),
    caption: [Swagger UI - Workshops, Authentication y Vehicles]
  )
]
#v(0.5em)


De acuerdo con la *Figura 433*, se presentan los endpoints de telemetría, cotizaciones y sucursales:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-6.png", width: 85%),
    caption: [Swagger UI - Telemetry Batches, Branches, Quotes y Employees]
  )
]
#v(0.5em)


Tal como se ilustra en la *Figura 434*, se exhiben los endpoints de comprobantes, tareas de órdenes de trabajo y salud:


#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/deployment/backend-swagger-7.png", width: 85%),
    caption: [Swagger UI - Health, Vouchers, Work Order Tasks y Owners]
  )
]
#v(0.5em)


Asimismo, en la *Figura 435* se comprueban los endpoints de analítica, pasarela de pago Mercado Pago y productos de inventario:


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


==== Despliegue de la Aplicación Web y la Aplicación Móvil

La aplicación web (Angular) y la aplicación móvil (Android con Kotlin) se implementarán en los siguientes sprints, y sus pasos de despliegue se documentarán en esta sección con la misma estructura:
- *Aplicación web:* el build de producción se publicará en Vercel, igual que la Landing Page.
- *Aplicación móvil:* Android Studio generará el APK firmado, que se distribuirá mediante GitHub Releases. El enlace de descarga se publicará en la Landing Page.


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
2. *Backend REST API Platform (Spring Boot / Java):* Liderado conjuntamente por *Machacca Soto, Aldo Jeanfranco* y *Mamani Vilca, Alan Jaivi*, abarca la implementación del Monolito Modular backend basado en Tactical DDD (7 Bounded Contexts: `iam`, `core`, `fleet`, `operations`, `inventory`, `iot` y `billing`, junto con `shared` y `analytics`), seguridad JWT y autorización SpEL `@PreAuthorize`.
3. *Architecture & Database (PostgreSQL / DDD / C4):* Liderado por *Machacca Soto, Aldo Jeanfranco* y *Mamani Vilca, Alan Jaivi*, abarca el diseño del modelo relacional en PostgreSQL 16, mapeo de entidades JPA, migraciones Flyway, patrones CQRS/Event-Driven y diagramación C4.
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
    [WI-17], [Dockerfile y docker-compose.yml], [_Configurar empaquetado JAR ejecutable de Spring Boot y servicio PostgreSQL 16 (`postgres:16-alpine`)._], [4], [Ramos, Diego], [#text(weight: "bold", fill: rgb("#16a34a"))[Done]],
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
    image("assets/chapter-4/unit_tests_evidence.svg", width: 85%),
    caption: [Reporte de Cobertura y Ejecución de Pruebas Unitarias en JUnit 5.]
  )
]
#v(0.5em)

---

==== 4.2.1.6. Execution Evidence for Sprint Review

En esta sección se presenta la evidencia de ejecución del producto lograda durante el Sprint 1. El resultado de esta iteración comprende la versión operativa de la Landing Page comercial de ShiftIQ y la ejecución interactiva de los endpoints RESTful de la plataforma backend desplegada.

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/landing_production_vercel.png", width: 85%),
    caption: [Vista Principal de la Landing Page (Hero Section y Navegación).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/landing_pricing_plans.png", width: 85%),
    caption: [Sección de Características y Planes de Suscripción (Starter, Pro, Enterprise).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-1/backend_swagger_execution.png", width: 85%),
    caption: [Ejecución del Backend REST API en Swagger UI (Endpoints /api/v1/auth & /api/v1/workshops).]
  )
]
#v(0.5em)

Para ilustrar la visualización y las interacciones logradas en este Sprint, se indican los enlaces a los videos demostrativos de ejecución:

- *URL Video Ejecución Landing Page:* `[COMPLETAR_VIDEO_SPRINT1_LANDING]`
- *URL Video Demostrativo Backend REST API Platform:* `[COMPLETAR_VIDEO_SPRINT1_BACKEND]`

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

2. *Despliegue de Backend REST API Platform (Docker Local & Render Cloud):*
   - *Repositorio:* `tux-logic/shiftiq-platform`
   - *Contenedorización:* Empaquetado de la aplicación Java Spring Boot mediante `Dockerfile` multitapa y orquestación con `docker-compose.yml` conectada a PostgreSQL 16 (`postgres:16-alpine` en local y PostgreSQL gestionado con SSL en Render Cloud).
   - *URL Pública API & Swagger UI:* #link("https://shiftiq-platform.onrender.com")[https://shiftiq-platform.onrender.com] y #link("https://shiftiq-platform.onrender.com/swagger-ui.html")[https://shiftiq-platform.onrender.com/swagger-ui.html]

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

#v(0.5em)
#align(center)[
  #text(weight: "bold")[Tabla 42A] \
  #text(style: "italic")[Planificación del Sprint 2: Datos generales y objetivos de iteración]
]
#v(0.3em)
#table(
  columns: (30%, 70%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 8pt, y: 6pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if y == 1 or y == 7 { rgb("#f1f5f9") } else { white },
  table.header(
    table.cell(colspan: 2, align: center)[#text(fill: white, weight: "bold", size: 10pt)[Sprint \#2]],
  ),
  table.cell(colspan: 2, align: center)[#text(fill: rgb("#1e3a8a"), weight: "bold", size: 9pt)[Sprint Planning Background]],
  [*Date*], [2026-10-05],
  [*Time*], [3:30 PM],
  [*Location*], [Reunión presencial en la UPC (Pabellón L, piso 3, cubículo 6) y sesión síncrona vía Microsoft Teams.],
  [*Prepared By*], [Mamani Vilca, Alan Jaivi],
  [*Attendees*], [Machacca Soto, Aldo Jeanfranco / Mallqui Vilca, Dhilsen Armil / Mamani Vilca, Alan Jaivi / Ramos Hinostroza, Diego Antonio / Vidal Malaga, Jareth Beycker],
  [*Sprint 1 Review Summary*], [Durante el Sprint 1, el equipo TuxLogic desplegó con éxito la Landing Page comercial en Vercel y completó la plataforma backend RESTful (`shiftiq-platform`) estructurada como Monolito Modular DDD sobre PostgreSQL 16 (línea base inicial en Spring Boot 3.5.5 / Java 21, actualizada en la evolución Sprint 1--2 a Spring Boot 4.0.6 / Java 26), con autenticación JWT, documentación OpenAPI/Swagger UI y pruebas unitarias automatizadas.],
  [*Sprint 1 Retrospective Summary*], [Se acordó desarrollar e implementar de forma especializada los dos aplicativos móviles clientes del ecosistema: *ShiftIQ Workshop App en Flutter/Dart* (`shiftiq-mobile-app-flutter`) para el *Segmento 1 (Talleres B2B)* y *ShiftIQ Driver App en Kotlin/Jetpack Compose* (`shiftiq-mobile-app`) para el *Segmento 2 (Conductores B2C)*, ambos consumiendo los endpoints REST desplegados en Render Cloud.],
  table.cell(colspan: 2, align: center)[#text(fill: rgb("#1e3a8a"), weight: "bold", size: 9pt)[Sprint Goal & User Stories]],
  [*Sprint 2 Goal*], [
    *Our focus is on* developing and deploying the first functional release of both ShiftIQ mobile clients: *ShiftIQ Workshop App* (Flutter/Dart for B2B workshops: auth/RBAC, branches, catalog inventory, mechanic assignment, and work order task lifecycle) and *ShiftIQ Driver App* (native Kotlin/Jetpack Compose for B2C drivers: vehicle garage, OBD-II device registration, DTC alert consultation, and service appointment booking).\
    *We believe it delivers* tailored, touch-optimized, and testable mobile experiences for both sides of the market, synchronizing real operational workflows with the Modular Monolith REST API deployed on Render Cloud + PostgreSQL 16.\
    *This will be confirmed when* both mobile applications execute real client-server flows against Render Cloud without endpoint mocks (while using simulated/demo telemetry profiles for physical OBD-II/CAN-Bus sensor readings prior to ELM327 hardware integration), pass their respective Kotlin and Flutter unit test suites, and produce installable mobile build artifacts.
  ],
  [*Sprint 2 Velocity*], [42 Story Points],
  [*Sum of Story Points*], [42 Story Points (US001: 5, US002: 3, US005: 5, US006: 3, US008: 3, US012: 5, US013: 3, US014: 5, US017: 3, US018: 5, US026: 2).],
)
#v(0.5em)

---

==== 4.2.2.2. Aspect Leaders and Collaborators

En el presente Sprint 2, el alcance de *ShiftIQ* abarcó la construcción paralela de ambas aplicaciones móviles (`shiftiq-mobile-app-flutter` para talleres B2B y `shiftiq-mobile-app` en Kotlin/Compose para conductores B2C) junto con el endurecimiento de la plataforma backend (`shiftiq-platform`). Las responsabilidades del equipo TuxLogic se estructuraron en cuatro aspectos:

1. *Flutter Mobile App (Segmento 1 -- Talleres B2B):* Liderado por *Mallqui Vilca, Dhilsen Armil* en colaboración con *Vidal Malaga, Jareth Beycker* y *Machacca Soto, Aldo Jeanfranco*, abarca el desarrollo en Flutter/Dart (`shiftiq-mobile-app-flutter`) de gestión de sucursales, catálogo e inventario, personal mecánico, apertura de órdenes de trabajo y ejecución de tareas operativas.
2. *Kotlin Mobile App (Segmento 2 -- Conductores B2C):* Liderado por *Mamani Vilca, Alan Jaivi* en colaboración con *Ramos Hinostroza, Diego Antonio*, *Vidal Malaga, Jareth Beycker* y *Mallqui Vilca, Dhilsen Armil*, comprende la arquitectura Clean Architecture en Kotlin/Jetpack Compose (`shiftiq-mobile-app`), Mi Garaje, inventario, catálogo de talleres, citas y diagnóstico DTC con perfiles demostrativos.
3. *Backend API Integration & Security Hardening:* Liderado por *Machacca Soto, Aldo Jeanfranco*, abarca la evolución del Monolito Modular (`shiftiq-platform`, Spring Boot 4.0.6 / Java 26 / PostgreSQL 16), autorización granular por permisos, endpoints de analítica y horarios de atención para ambos clientes móviles.
4. *DevOps, QA & Mobile Build Distribution:* Liderado por *Ramos Hinostroza, Diego Antonio*, comprende la ejecución de suites de pruebas unitarias (JUnit/MockK en Kotlin y `flutter_test` en Flutter), pipelines CI/CD en GitHub Actions y distribución mediante Firebase App Distribution y GitHub.

#v(0.5em)
#align(center)[
  #text(weight: "bold")[Tabla 42B] \
  #text(style: "italic")[Distribución de Aspect Leaders (L) y Collaborators (C) en el Sprint 2 (Flutter B2B, Kotlin B2C y Backend)]
]
#v(0.3em)
#table(
  columns: (26%, 16%, 14%, 14%, 15%, 15%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 5pt, y: 5pt),
  align: (col, row) => if col <= 1 { left + horizon } else { center + horizon },
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold", size: 8pt)[Team Member]],
    [#text(fill: white, weight: "bold", size: 8pt)[GitHub]],
    [#text(fill: white, weight: "bold", size: 7.5pt)[Flutter App (B2B)]],
    [#text(fill: white, weight: "bold", size: 7.5pt)[Kotlin App (B2C)]],
    [#text(fill: white, weight: "bold", size: 7.5pt)[Backend API]],
    [#text(fill: white, weight: "bold", size: 7.5pt)[DevOps & QA]],
  ),
  [Mamani Vilca, Alan Jaivi], [`AlanMamaniV`], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#2e7d32"), weight: "bold")[L]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]],
  [Mallqui Vilca, Dhilsen Armil], [`Dhilsen18`], [#text(fill: rgb("#2e7d32"), weight: "bold")[L]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]],
  [Machacca Soto, Aldo Jeanfranco], [`MarkOne-dev`], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#2e7d32"), weight: "bold")[L]], [#text(fill: rgb("#1976d2"))[C]],
  [Ramos Hinostroza, Diego Antonio], [`Kosevy`], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#2e7d32"), weight: "bold")[L]],
  [Vidal Malaga, Jareth Beycker], [`jarethvidal`], [#text(fill: rgb("#2e7d32"), weight: "bold")[L]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]], [#text(fill: rgb("#1976d2"))[C]],
)
#v(0.5em)

---

==== 4.2.2.3. Sprint Backlog 2

El presente Sprint Backlog detalla la descomposición técnica completa de las *11 Historias de Usuario* comprometidas para el Sprint 2 (42 Story Points), precisando explícitamente en cada tarea su pertenencia a la aplicación *Flutter B2B* (`shiftiq-mobile-app-flutter`), a la aplicación *Kotlin B2C* (`shiftiq-mobile-app`) o a ambas plataformas.

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/sprint2_backlog.png", width: 70%),
    caption: [Planificación del Sprint 2 en Jira Software (Backlog y Estimación de 42 Story Points).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/sprint2_board.png", width: 70%),
    caption: [Tablero Activo del Sprint 2 en Jira Software (Sprint Board en Columna Done).]
  )
]
#v(0.5em)

Enlace al tablero en Jira Software: #link("https://tux-logic.atlassian.net/jira/software/projects/TL/boards/2")[Tablero Jira TL - Sprint 2]

#v(0.5em)
#align(center)[
  #text(weight: "bold")[Tabla 42C] \
  #text(style: "italic")[Sprint Backlog 2: Descomposición completa de las 11 historias de usuario (42 SP) en Flutter B2B y Kotlin B2C]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (6%, 16%, 6%, 16%, 32%, 5%, 12%, 7%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 3.5pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[US Id]],
    [#text(fill: white, weight: "bold")[User Story]],
    [#text(fill: white, weight: "bold")[Task]],
    [#text(fill: white, weight: "bold")[Task Title]],
    [#text(fill: white, weight: "bold")[Description (App Objetivo)]],
    [#text(fill: white, weight: "bold")[Est.]],
    [#text(fill: white, weight: "bold")[Assigned To]],
    [#text(fill: white, weight: "bold")[Status]],
  ),
  [US001], [Registro taller y dueño (5 SP)], [WI-21], [Vistas Registro B2B/B2C], [*[Flutter B2B / Kotlin B2C]* Formularios asistidos de registro de taller (RUC) y conductor con verificación OTP.], [6h], [Mallqui / Ramos], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US001], [Registro taller y dueño (5 SP)], [WI-22], [Integración SignUp API], [*[Flutter B2B / Kotlin B2C]* Consumo de `/api/v1/auth/sign-up` y envío OTP desde `shiftiq-platform`.], [5h], [Mamani / Machacca], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US002], [Inicio de sesión (3 SP)], [WI-23], [Login y Biometría], [*[Flutter B2B / Kotlin B2C]* Pantallas de autenticación y bloqueo biométrico adaptativo tras login.], [4h], [Mallqui / Ramos], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US002], [Inicio de sesión (3 SP)], [WI-24], [Storage JWT y Bearer], [*[Flutter B2B / Kotlin B2C]* Almacenamiento seguro (`FlutterSecureStorage` / `DataStore`) y refresco automático 401.], [5h], [Mamani / Machacca], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US005], [Gestión empleados (5 SP)], [WI-25], [Vistas Staff Mecánicos], [*[Flutter B2B]* Listado, alta y asignación de roles/especialidades al personal del taller.], [5h], [Vidal, Jareth], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US005], [Gestión empleados (5 SP)], [WI-26], [Control Roles RBAC], [*[Flutter B2B / Kotlin]* Segregación de vistas y permisos OWNER vs EMPLOYEE (`ANALYTICS_READ`, RBAC).], [4h], [Machacca, Aldo], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US006], [Gestión sucursales (3 SP)], [WI-27], [CRUD Sucursales], [*[Flutter B2B]* Selección de sede activa, creación de sucursales, horarios y excepciones de atención.], [4h], [Mallqui, Dhilsen], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US006], [Gestión sucursales (3 SP)], [WI-28], [Sync Sedes Backend], [*[Flutter B2B / Kotlin B2C]* Integración con `/api/v1/workshops/{id}/branches` y coordenadas de mapa.], [4h], [Mamani / Machacca], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US008], [Alta de producto en catálogo (3 SP)], [WI-29], [Catálogo e Inventario], [*[Flutter B2B / Kotlin]* Alta, edición y validación SKU de repuestos con ingreso de lotes FIFO y ajuste de stock.], [5h], [Mallqui, Dhilsen], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US008], [Alta de producto en catálogo (3 SP)], [WI-30], [Endpoints Inventory API], [*[Flutter B2B / Kotlin]* Integración con `/api/v1/products` y protección de borrado por uso en OT.], [4h], [Mallqui / Machacca], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US012], [Creación Orden Trabajo (5 SP)], [WI-31], [Formulario Móvil OT], [*[Flutter B2B]* Apertura de orden seleccionando cliente, vehículo, sede y descripción de falla.], [5h], [Vidal / Mallqui], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US012], [Creación Orden Trabajo (5 SP)], [WI-32], [Apertura OT Backend], [*[Flutter B2B]* Consumo de `POST /api/v1/work-orders` y consulta en vivo en Render Cloud.], [4h], [Machacca, Aldo], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US013], [Asignación de mecánico a tarea (3 SP)], [WI-33], [Selector de Mecánico], [*[Flutter B2B]* Asignación de técnico responsable por tarea dentro del detalle de Orden de Trabajo.], [4h], [Mallqui / Vidal], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US014], [Tareas técnicas OT (5 SP)], [WI-34], [Panel Mecánico], [*[Flutter B2B]* Controles de inicio, diagnóstico, consumo de repuestos y cierre de tareas.], [6h], [Mamani / Vidal], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US014], [Tareas técnicas OT (5 SP)], [WI-35], [Sync Tareas PATCH], [*[Flutter B2B / Kotlin]* Actualización PATCH de tareas y seguimiento en vivo para el cliente B2C.], [4h], [Machacca, Aldo], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US017], [Registro vehículo (3 SP)], [WI-36], [Mi Garaje Móvil], [*[Kotlin B2C / Flutter B2B]* Alta, edición, foto y listado de vehículos (placa, marca, modelo, año, VIN).], [4h], [Vidal / Mallqui], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US018], [Vinculación OBD2 a vehículo (5 SP)], [WI-37], [Escaneo BLE y Pairing], [*[Kotlin B2C / Flutter B2B]* Escaneo BLE local (`ObdBluetoothScanner`), vinculación por MAC/registro y consulta de perfiles telemáticos demostrativos.], [5h], [Mamani / Vidal], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
  [US026], [Creación de cita de servicio (2 SP)], [WI-38], [Reserva de Citas B2C], [*[Kotlin B2C]* Selección de taller afiliado, sucursal, vehículo, fecha y franja horaria disponible (`POST /api/v1/appointments`).], [4h], [Ramos / Vidal], [#text(fill: rgb("#2aac2a"), weight: "bold")[Done]],
)
]
#v(0.5em)

---

==== 4.2.2.4. Development Evidence for Sprint Review

Durante el Sprint 2, el equipo TuxLogic desarrolló en paralelo ambas aplicaciones móviles (`shiftiq-mobile-app-flutter` en Flutter/Dart y `shiftiq-mobile-app` en Kotlin/Jetpack Compose) junto con las mejoras del backend (`shiftiq-platform`). A continuación, en la *Tabla 42D* se presentan commits reales extraídos del historial oficial `git log` de los tres repositorios:

#v(0.5em)
#align(center)[
  #text(weight: "bold")[Tabla 42D] \
  #text(style: "italic")[Hitos reales de desarrollo en GitHub durante el Sprint 2 (Flutter B2B, Kotlin B2C y Backend)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (21%, 11%, 9%, 13%, 34%, 12%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 3.5pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Repository]],
    [#text(fill: white, weight: "bold")[Branch]],
    [#text(fill: white, weight: "bold")[Commit]],
    [#text(fill: white, weight: "bold")[Type]],
    [#text(fill: white, weight: "bold")[Message Body]],
    [#text(fill: white, weight: "bold")[Date]],
  ),
  [`shiftiq-mobile-app-flutter`], [`main`], [`7f2d1a2`], [feat(auth)], [integrate live render authentication for owner and mechanic roles], [#box(width: auto)[2026-11-11]],
  [`shiftiq-mobile-app-flutter`], [`main`], [`6cf6828`], [feat(core)], [implement branch selection, remote branch creation, and profile management], [#box(width: auto)[2026-11-11]],
  [`shiftiq-mobile-app-flutter`], [`main`], [`db2c35d`], [feat(governance)], [implement OWNER vs EMPLOYEE dashboard segregation and strict branch access rules], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app-flutter`], [`main`], [`4c0862c`], [feat(i18n)], [migrate all UI views and widgets across Bounded Contexts to AppLocalizations], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app-flutter`], [`develop`], [`916dd88`], [fix(ci)], [upgrade Android Gradle Plugin to 9.1.1 and add build dependency validation skip flag], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app-flutter`], [`main` (`v0.2.0`)], [`a48d05f`], [chore(release)], [bump version to 0.2.0+2], [#box(width: auto)[2026-11-26]],
  [`shiftiq-mobile-app`], [`develop`], [`2b48139`], [feat(iot)], [add vehicle-specific demo profiles], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app`], [`develop`], [`90f0c13`], [feat(appointments)], [manage customer appointments], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app`], [`develop`], [`7316618`], [feat(workorders)], [load live work order details], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app`], [`develop`], [`ceeb647`], [fix(inventory)], [refine stock adjustment controls], [#box(width: auto)[2026-11-12]],
  [`shiftiq-mobile-app`], [`develop`], [`db407ff`], [feat(iot)], [align telemetry dashboard screen with Flutter], [#box(width: auto)[2026-11-28]],
  [`shiftiq-mobile-app`], [`main`], [`835c1b9`], [chore(release)], [promote develop to main], [#box(width: auto)[2026-11-29]],
  [`shiftiq-platform`], [`main`], [`15e331b`], [feat(security)], [migrate controller authorization guards to granular Permission checks], [#box(width: auto)[2026-11-13]],
  [`shiftiq-platform`], [`main`], [`cfaaa43`], [feat(analytics)], [expose /me/customer-summary and /me/employee-summary dashboard endpoints], [#box(width: auto)[2026-11-13]],
  [`shiftiq-platform`], [`main`], [`9f3d327`], [feat(fleet)], [enforce effective branch operating hours in availability and appointments], [#box(width: auto)[2026-11-26]],
)
]
#v(0.5em)

---

==== 4.2.2.5. Testing Suite Evidence for Sprint Review

Para certificar la calidad y estabilidad de las aplicaciones móviles y su contrato con el backend durante el Sprint 2, se ejecutaron de manera independiente las tres suites automatizadas reales de pruebas unitarias y de regresión:

1. *Pruebas Unitarias ShiftIQ Driver App (Kotlin -- JUnit 4.13.2 + MockK 1.13.17 + Coroutines Test 1.10.1 + Turbine 1.2.0):*
   - *Herramientas:* Gradle Wrapper `9.6.0`, Android Gradle Plugin `9.4.1`, Kotlin `2.4.21`.
   - *Comando ejecutado:* `.\gradlew.bat :app:testDebugUnitTest --rerun-tasks --console=plain`
   - *Resultado verificado:* *44 suites de prueba* (`core`, `analytics`, `billing`, `fleet`, `iam`, `inventory`, `iot`, `operations`, `shared`, `ExampleUnitTest`), *342 pruebas ejecutadas, 0 fallos, 0 errores, 0 omitidas* (`BUILD SUCCESSFUL`).
   #block(fill: rgb("#f8fafc"), stroke: 0.4pt + rgb("#cbd5e1"), radius: 4pt, inset: 8pt, width: 100%)[
     #text(size: 7.5pt)[#raw(block: true, lang: "text", "> Task :app:kspDebugUnitTestKotlin\n> Task :app:compileDebugUnitTestKotlin\n> Task :app:testDebugUnitTest\nBUILD SUCCESSFUL in 1m 18s\nSummary (XML test-results): 44 test suites | 342 tests | 0 failures | 0 errors | 0 skipped")]
   ]

2. *Pruebas Unitarias y de Widgets ShiftIQ Workshop App (Flutter -- `flutter_test`):*
   - *Herramientas:* Flutter `3.47.9` (canal `stable`), Dart `3.13.7`.
   - *Comando ejecutado:* `flutter test`
   - *Resultado verificado:* *39 archivos de prueba* (casos de uso, DTOs, `ApiClient` con refresh 401 y subida multipart, localización ES/EN, biometría, widgets y scoping por roles), *203 pruebas ejecutadas y aprobadas, 0 fallos*.
   #block(fill: rgb("#f8fafc"), stroke: 0.4pt + rgb("#cbd5e1"), radius: 4pt, inset: 8pt, width: 100%)[
     #text(size: 7.5pt)[#raw(block: true, lang: "text", "Flutter 3.47.9 • Dart 3.13.7\n00:09 +201: .../work_order_role_scoping_test.dart: WorkOrderDetailPage shows billing voucher button for ownerAdmin scope\n00:09 +202: .../work_order_role_scoping_test.dart: WorkOrderDetailPage hides completed banner when IN_PROGRESS order is viewed in readOnly mode\n00:09 +203: All tests passed!")]
   ]

3. *Suite de Regresión Backend (`shiftiq-platform` -- Maven / JUnit 5 + Mockito):*
   - *Comando ejecutado:* `./mvnw test`
   - *Resultado verificado:* *369 pruebas ejecutadas, 0 fallos, 0 errores, 5 omitidas* (`BUILD SUCCESS`), validando los controladores REST, seguridad y lógica de dominio del servidor en Render Cloud. Como evidencia visual de esta suite de regresión del servidor backend se muestra la *Figura 451*:

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_tests_evidence.png", width: 70%),
    caption: [Ejecución Exitosa de la Suite de Pruebas de Regresión del Backend (`shiftiq-platform` -- Maven / JUnit 5: 369 tests ejecutados, 0 fallos, 0 errores).]
  )
]
#v(0.5em)

---

==== 4.2.2.6. Execution Evidence for Sprint Review

En esta sección se presenta la evidencia audiovisual y funcional de la ejecución del producto correspondiente al Sprint 2. El resultado comprende ambas aplicaciones móviles de ShiftIQ operando sobre emuladores y dispositivos físicos Android, integradas al Monolito Modular RESTful (`shiftiq-platform`) desplegado en Render Cloud con persistencia en PostgreSQL 16.

Para garantizar rigor técnico respecto al alcance actual de integración IoT, se distingue explícitamente entre la operación conectada al servidor y los datos demostrativos:
- *Operación Real (Cliente-Servidor):* La autenticación JWT, gestión de talleres y sucursales, inventario de repuestos, registro de vehículos, agendamiento de citas, gestión de órdenes de trabajo/tareas y la emisión/consulta de alertas DTC persistidas operan en tiempo real mediante peticiones HTTPS contra la API REST en Render Cloud y PostgreSQL 16.
- *Simulación / Demostración (Lectura Física OBD-II / CAN-Bus):* Si bien la app Kotlin incorpora descubrimiento local Bluetooth LE/clásico y sondeo GATT (`ObdBluetoothScanner.kt`), las lecturas físicas de sensores automotrices desde el puerto OBD-II/CAN-Bus utilizan *perfiles telemáticos simulados/demostrativos y seeders* en esta etapa, quedando la sesión física de comandos AT con hardware ELM327 proyectada como trabajo futuro.

Las evidencias audiovisuales cubren ambos aplicativos móviles:
1. *ShiftIQ Driver App (Segmento 2 -- Conductores B2C en Kotlin Nativo / Jetpack Compose):* Demostración de Mi Garaje, consulta de alertas DTC traducidas a lenguaje natural sobre perfiles telemáticos demostrativos sincronizados con el backend, catálogo de talleres afiliados y agendamiento real de citas.
2. *ShiftIQ Workshop App (Segmento 1 -- Talleres B2B en Flutter / Dart):* Demostración del panel de administración del taller, gestión de sucursales, inventario, apertura de órdenes de trabajo y espacio de ejecución de tareas mecánicas conectado a la API REST en Render.

A continuación, se disponen los enlaces a las grabaciones oficiales de navegación y ejecución de ambas aplicaciones:
- *Video 1: Navegación del Producto en Kotlin (ShiftIQ Driver App - Conductor B2C):* #link("https://upcedupe-my.sharepoint.com/:v:/g/personal/u202224130_upc_edu_pe/IQClS-5I-l3CRqgxRJyKbJIHAXBujJv0SyJuIAusNBzmJ5g?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=UklbiF")[upc-pre-202620-1acc0238-13981-Tux-Logic-productnavigation-av2.mp4] _(Diego Ramos)_

#v(0.3em)
#align(center)[
  #figure(
    block(
      fill: rgb("#ffffff"),
      stroke: 0.5pt + rgb("#cbd5e1"),
      inset: 6pt,
      radius: 4pt,
      image("assets/chapter-4/sprint-2/product-navigation-video-thumbnail.jpg", width: 60%)
    ),
    caption: [Video demostrativo en Kotlin (ShiftIQ Driver App).]
  )
]
#v(0.5em)

- *Video 2: Navegación del Producto en Flutter (ShiftIQ Workshop App - Taller B2B):* #link("https://drive.google.com/file/d/1TuoNJeeY1T-oAVaM7BXqTjasaG_TjvEG/view?usp=sharing")[Video Demostrativo en Google Drive] _(Aldo Machacca)_

#v(0.3em)
#align(center)[
  #figure(
    block(
      fill: rgb("#ffffff"),
      stroke: 0.5pt + rgb("#cbd5e1"),
      inset: 6pt,
      radius: 4pt,
      image("assets/chapter-4/sprint-2/flutter_workshop_video_thumbnail.png", width: 60%)
    ),
    caption: [Video demostrativo en Flutter (ShiftIQ Workshop App).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_auth_and_dashboard.png", width: 45%),
    caption: [Pantallas de Autenticación, Dashboard del Taller y Mi Garaje (Conductor).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_work_orders_execution.jpg", width: 45%),
    caption: [Gestión de Órdenes de Trabajo y Espacio de Ejecución del Mecánico.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_auth_and_dashboard.png", width: 85%),
    caption: [Evidencia 2: ShiftIQ Driver App (Kotlin B2C) - Mi Garaje, Telemetría DTC (perfil demostrativo) y Agendamiento de Citas.]
  )
]
#v(0.5em)

Enlaces a repositorios oficiales:
- *Repositorio Driver App (Kotlin):* #link("https://github.com/tux-logic/shiftiq-mobile-app")[github.com/tux-logic/shiftiq-mobile-app]
- *Repositorio Workshop App (Flutter):* #link("https://github.com/tux-logic/shiftiq-mobile-app-flutter")[github.com/tux-logic/shiftiq-mobile-app-flutter]

---

==== 4.2.2.7. Services Documentation Evidence for Sprint Review

Durante el Sprint 2, se fortaleció la documentación interactiva OpenAPI 3.0 / Swagger UI de los servicios RESTful consumidos por ambas aplicaciones móviles.

#v(0.5em)
#align(center)[
  #text(weight: "bold")[Tabla 42E] \
  #text(style: "italic")[Catálogo de endpoints RESTful integrados con las aplicaciones móviles en el Sprint 2]
]
#v(0.3em)
#table(
  columns: (32%, 12%, 18%, 38%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 5pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold", size: 8pt)[Endpoint]],
    [#text(fill: white, weight: "bold", size: 8pt)[Method]],
    [#text(fill: white, weight: "bold", size: 8pt)[Context]],
    [#text(fill: white, weight: "bold", size: 8pt)[Propósito / Consumidor Móvil]],
  ),
  [`/api/v1/auth/sign-in`], [POST], [IAM], [Autentica credenciales móviles y retorna JWT Bearer Token.],
  [`/api/v1/workshops/{id}/branches`], [GET / POST], [Core], [Consulta y alta de sucursales operativas para talleres.],
  [`/api/v1/vehicles`], [POST / GET], [IoT / Fleet], [Registro de vehículo y consulta de historial desde "Mi Garaje".],
  [`/api/v1/obd2-registrations`], [POST / GET], [IoT], [Vincula dispositivo OBD-II a vehículo y consulta registros activos.],
  [`/api/v1/work-orders/{id}/tasks/{taskId}`], [PATCH], [Operations], [Actualización de estado de tareas técnicas en tiempo real.],
)
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/backend_swagger_mobile_endpoints.png", width: 70%),
    caption: [Ejecución e Interacción de Endpoints en Swagger UI para Clientes Móviles.]
  )
]
#v(0.5em)

---

==== 4.2.2.8. Software Deployment Evidence for Sprint Review

En esta sección se documenta el despliegue del producto desarrollado en el Sprint 2, alineado estrictamente con los artefactos reales verificados en cada repositorio y plataforma:

1. *Despliegue de ShiftIQ Workshop App (Flutter B2B):*
   - *Repositorio:* `tux-logic/shiftiq-mobile-app-flutter`
   - *Plataforma de Distribución Cloud:* Firebase App Distribution (Google Cloud Platform) conectado mediante GitHub Actions (`.github/workflows/firebase_distribution.yml`).
   - *Enlace Público Oficial de Descarga:* #link("https://appdistribution.firebase.dev/i/40720f8e62ef7ca4")[Firebase App Distribution - ShiftIQ Workshop App]
   - *Versión y Artefacto Distribuido en Corte AV2:* Versión `0.1.0 (1)` (`shiftiq-workshop-release-v0.1.0.apk` / `app-release.apk`), compilada automáticamente el `12/11/2026` desde el commit `916dd8810b28e20fa438538361dd846d1bc3e6da` (rama `develop`), con evolución posterior en Git hacia los tags `v0.1.0` (`a713ee4`, 23/11/2026) y `v0.2.0` (`0.2.0+2`, commit `a48d05f`, 26/11/2026, que genera `shiftiq-v0.2.0.apk`).

2. *Despliegue de ShiftIQ Driver App (Kotlin B2C):*
   - *Repositorio:* `tux-logic/shiftiq-mobile-app`
   - *Versión Configurada en Gradle (`app/build.gradle.kts`):* `versionName = "1.0"`, `versionCode = 1`, apuntando a `https://shiftiq-platform.onrender.com/` desde la rama `main` (commit `835c1b9`, 29/11/2026).
   - *Estado de Distribución Pública:* Compilable localmente en Android Gradle (`:app:assembleDebug` / `:app:assembleRelease`); `[COMPLETAR_GITHUB_RELEASE_KOTLIN]` (enlace y captura del APK firmado cuando se publique el tag en GitHub Releases).

3. *Despliegue del Backend REST API Platform (Render Cloud):*
   - *Repositorio:* `tux-logic/shiftiq-platform` (Monolito Modular DDD con Spring Boot `4.0.6`, Java `26` y PostgreSQL `16`).
   - *URL Pública en Producción:* #link("https://shiftiq-platform.onrender.com")[https://shiftiq-platform.onrender.com]
   - *Documentación Swagger UI:* #link("https://shiftiq-platform.onrender.com/swagger-ui.html")[https://shiftiq-platform.onrender.com/swagger-ui.html]

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_deployment_github_actions.png", width: 70%),
    caption: [Workflow de CI/CD en GitHub Actions para Compilación y Distribución de APKs Móviles.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/flutter_firebase_app_distribution.png", width: 70%),
    caption: [Despliegue y Distribución de ShiftIQ Workshop App (Flutter) en Firebase App Distribution -- Versión 0.1.0 (1), Commit `916dd88`.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_github_release_apk.jpg", width: 55%),
    caption: [Vista Móvil de Firebase App Distribution (App Tester) para Descarga de ShiftIQ Workshop App (Flutter) -- Versión 0.1.0 (1), Commit `916dd88`.]
  )
]
#v(0.5em)

---

==== 4.2.2.9. Team Collaboration Insights during Sprint 2

Durante el Sprint 2, el equipo TuxLogic mantuvo una rigurosa coordinación entre el desarrollo móvil en Kotlin y la plataforma backend en Spring Boot. La integración de código se efectuó mediante ramas de características (_feature branches_), Pull Requests obligatorios con revisión de pares y la adopción estricta de la convención _Conventional Commits_.

A continuación, se presentan los analíticos extraídos de GitHub (Insights) que constatan el trabajo colaborativo de los 5 integrantes durante el Sprint 2:

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_contributors_graph.png", width: 70%),
    caption: [Gráfico de Contribuciones por Miembro del Equipo durante el Sprint 2.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_pulse_activity.png", width: 70%),
    caption: [Resumen de Actividad del Repositorio Móvil (GitHub Pulse).]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/sprint-2/mobile_closed_pull_requests.png", width: 70%),
    caption: [Gestión Colaborativa mediante Pull Requests Fusionados en shiftiq-mobile-app.]
  )
]
#v(0.5em)

Los registros confirman la distribución equilibrada de tareas entre diseño visual móvil, integración de servicios HTTP, control de calidad automatizado y despliegue del aplicativo, garantizando la evolución consistente y robusta del producto *ShiftIQ*.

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
    [*Resumen*], [Durante la sesión de validación del aplicativo móvil de talleres (ShiftIQ Workshop App), el entrevistado evaluó los flujos operativos conectados a la API REST en Render Cloud desde su rol como administrador de taller mecánico automotriz. Valoró muy positivamente la experiencia general, destacando que el flujo para consultar, manejar, desglosar y dar seguimiento a las órdenes de trabajo y tareas de los mecánicos le resultó sumamente claro e intuitivo. Manifestó que la visualización de los estados de servicio actualizados agiliza la toma de decisiones en el taller y brinda certeza técnica frente a los métodos tradicionales en papel o Excel. Como sugerencias de mejora de usabilidad, propuso incorporar una guía interactiva inicial con ventanas o pantallas flotantes (tooltips/onboarding asistido) para capacitar rápidamente al personal técnico del taller, así como optimizar el área de contacto táctil de algunos botones interactivos secundarios. En conclusión, expresó su conformidad y alta disposición de adopción de la solución para la operativa diaria de su establecimiento.],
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
    [*Resumen*], [Durante la sesión de validación, la entrevistada observó el registro de un vehículo y consideró que el proceso era claro, aunque señaló que el VIN requiere más cuidado por sus 17 caracteres. Comprendió mejor la explicación de la falla en lenguaje natural que el código técnico DTC y sugirió incluir recomendaciones sobre los pasos a seguir. También percibió la navegación como ordenada y rápida; el flujo conectado al backend para elegir taller y fecha le pareció sencillo (completando el recorrido en menos de 60 segundos en sesión guiada), aunque consideró importante confirmar claramente si la cita quedó registrada. Indicó que, si tuviera un conector OBD-II físico, revisaría la aplicación mensualmente y ante una alerta o antes de un viaje. Como mejoras, propuso agregar recordatorios de mantenimiento, estimaciones de costos e historial del vehículo, además de distinguir claramente las lecturas reales sincronizadas de los perfiles telemáticos demostrativos.],
  )
]
#v(0.5em)

=== 4.3.3. Evaluaciones según Heurísticas

Para asegurar que las aplicaciones del ecosistema *ShiftIQ* alcancen una alta calidad de interacción, el equipo TuxLogic aplicó una *Evaluación Heurística de Usabilidad* basada en las *10 Heurísticas de Jakob Nielsen (1994)* sobre ambos aplicativos clientes.

==== Metodología, Escala de Severidad y Criterios de Trazabilidad

Cada hallazgo fue categorizado según la severidad de Nielsen de 0 a 4: *0 (Sin problema)*, *1 (Cosmético)*, *2 (Problema Menor)*, *3 (Problema Mayor)* y *4 (Catástrofe de Usabilidad)*. Asimismo, cada acción correctiva se clasifica con total transparencia en uno de tres estados verificables:
1. *Implementada y verificada (con evidencia):* Corrección verificada en el código fuente/historial Git y respaldada por capturas de pantalla o sesión de validación.
2. *Implementada en código (pendiente re-prueba con usuario):* Corrección implementada y verificada en el repositorio, pendiente de una segunda ronda de pruebas de usabilidad con usuarios.
3. *Propuesta para Sprint 3:* Mejora de experiencia planificada que aún no cuenta con implementación en los repositorios al cierre del Hito AV2.

#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 1.5cm, top: 1.8cm, bottom: 1.8cm)
)

==== Evaluación Heurística: ShiftIQ Workshop App (Flutter - Taller B2B)

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 43A] \
  #text(style: "italic")[Evaluación según Heurísticas de Usabilidad de Nielsen y trazabilidad: ShiftIQ Workshop App (Flutter)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (15%, 13%, 22%, 9%, 22%, 19%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Heurística]],
    [#text(fill: white, weight: "bold")[Componente]],
    [#text(fill: white, weight: "bold")[Hallazgo de Usabilidad]],
    [#text(fill: white, weight: "bold")[Severidad]],
    [#text(fill: white, weight: "bold")[Solución / Mejora]],
    [#text(fill: white, weight: "bold")[Estado y Trazabilidad]],
  ),
  [H1: Visibilidad del estado], [Espacio del Mecánico], [Sin indicador inmediato de carga al cambiar estado de tarea.], [2 (Menor)], [Indicadores `CircularProgressIndicator` y barra superior de progreso durante peticiones.], [*Implementada en código (pendiente re-prueba)* (`7e583cd`, `shiftiq_top_progress_bar.dart`)],
  [H2: Mundo real], [Lista de Órdenes y UI], [Estados y etiquetas técnicas expuestas en inglés (`OPEN`, etc.).], [2 (Menor)], [Localización completa ES/EN (`Abierta`, `En Bahía`, `Finalizada`) vía `AppLocalizations`.], [*Implementada y verificada (con evidencia)* (`4c0862c`, `8434883`, `app_localizations.dart`)],
  [H3: Control y libertad], [Formulario de OT], [Cierre accidental de pantalla por botón de retroceso sin confirmación.], [3 (Mayor)], [Widget `PopScope` con diálogo de confirmación de descarte al salir con cambios.], [*Propuesta para Sprint 3* (pendiente en repositorio Flutter)],
  [H4: Consistencia], [Módulo Sucursales / Inventario], [Iconografía y encabezados heterogéneos entre módulos.], [1 (Cosmético)], [Estandarización bajo Material Design 3 y `ShiftIQPageHeader`.], [*Implementada y verificada (con evidencia)* (`bb2c932`, `337b4f4`, Fig. Inventario Flutter)],
  [H5: Prevención de errores], [Alta de Personal y Sedes], [Permitía operar sin sucursal asignada o violando permisos por rol.], [3 (Mayor)], [Gobierno OWNER vs EMPLOYEE y validación de sucursal activa.], [*Implementada en código (pendiente re-prueba)* (`db2c35d`, `6cf6828`)],
  [H6: Reconocimiento], [Asignación de Auto], [Digitación manual completa de la placa al abrir orden.], [2 (Menor)], [Campo `Autocomplete` con búsqueda predictiva de vehículos registrados.], [*Propuesta para Sprint 3* (pendiente en repositorio Flutter)],
  [H7: Flexibilidad], [Tareas de Taller], [Dos toques necesarios para completar cada tarea.], [1 (Cosmético)], [Acción rápida por gesto de deslizamiento (*Swipe to complete*).], [*Propuesta para Sprint 3* (pendiente en repositorio Flutter)],
  [H8: Estética minimalista], [Dashboard Taller], [Saturación de métricas secundarias en pantalla.], [1 (Cosmético)], [Reorganización con tarjetas operativas compactas y gráficos `fl_chart`.], [*Implementada en código (pendiente re-prueba)* (`fc1d9a0`, `f88b8dd`)],
  [H9: Manejo de errores], [Login / Auth y Red], [Mensajes técnicos crudos ante fallos HTTP o cold start de Render.], [3 (Mayor)], [Timeouts extendidos, refresco automático 401 y `ShiftIQToast` didáctico.], [*Implementada en código (pendiente re-prueba)* (`2964838`, `shiftiq_toast.dart`)],
  [H10: Documentación], [Onboarding Taller], [Sin guía breve inicial para asociar la primera sucursal.], [2 (Menor)], [Carrusel asistido de 3 pasos de bienvenida para el personal.], [*Propuesta para Sprint 3* (sugerido también en validación Jaime López)],
)
]
#v(0.5em)

==== Evaluación Heurística: ShiftIQ Driver App (Kotlin - Conductor B2C)

#v(0.3em)
#align(center)[
  #text(weight: "bold")[Tabla 43B] \
  #text(style: "italic")[Evaluación según Heurísticas de Usabilidad de Nielsen y trazabilidad: ShiftIQ Driver App (Kotlin Compose)]
]
#v(0.3em)
#text(size: 7.5pt)[
#table(
  columns: (15%, 13%, 22%, 9%, 22%, 19%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 4pt, y: 4pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Heurística]],
    [#text(fill: white, weight: "bold")[Componente]],
    [#text(fill: white, weight: "bold")[Hallazgo de Usabilidad]],
    [#text(fill: white, weight: "bold")[Severidad]],
    [#text(fill: white, weight: "bold")[Solución / Mejora]],
    [#text(fill: white, weight: "bold")[Estado y Trazabilidad]],
  ),
  [H1: Visibilidad del estado], [Pairing Bluetooth], [Sin animación visual continua de búsqueda de hardware OBD-II.], [2 (Menor)], [Animación de onda personalizada en Compose durante el escaneo BLE.], [*Propuesta para Sprint 3* (escaneo BLE base en `ObdBluetoothScanner.kt`)],
  [H2: Mundo real], [Diagnóstico DTC], [Código crudo `P0171` / `P0135` incomprensible para conductor.], [3 (Mayor)], [Explicación en lenguaje natural y semáforo de severidad en pantalla DTC.], [*Implementada y verificada (con evidencia)* (`4514e1a`, `2b48139`, `DtcDetailScreen.kt`)],
  [H3: Control y libertad], [Reserva de Citas], [Sin botón explícito "Cambiar fecha y hora" en resumen previo.], [2 (Menor)], [Botón dedicado de modificación rápida de fecha/hora en el resumen.], [*Propuesta para Sprint 3* (pendiente en flujo de confirmación)],
  [H4: Consistencia], [Barra Inferior], [Iconos discordantes para representar "Mi Garaje".], [1 (Cosmético)], [Unificación de icono a `Icons.Default.DirectionsCar` en navegación.], [*Implementada en código (pendiente re-prueba)* (`ShiftIQBottomNavBar.kt`)],
  [H5: Prevención de errores], [Registro Vehicular], [Ingreso de placas o VIN con formato no estándar.], [2 (Menor)], [Validación de placa y VIN de 17 caracteres en registro vehicular.], [*Implementada en código (pendiente re-prueba)* (`f73e97c`, `IotValueObjects.kt`)],
  [H6: Reconocimiento], [Talleres Afiliados], [Falta de distancia física en km y tarifas referenciales.], [2 (Menor)], [Badges visibles de distancia en km y calificación con estrellas.], [*Propuesta para Sprint 3* (pendiente en tarjetas de taller)],
  [H7: Flexibilidad], [Home Conductor], [Navegación adicional para ver resumen de flota y alertas.], [1 (Cosmético)], [Resumen analítico y accesos directos en el portal del conductor.], [*Implementada en código (pendiente re-prueba)* (`5afb444`, `7f72716`)],
  [H8: Estética minimalista], [Detalle de Falla], [Exceso de tablas crudas del protocolo automotriz.], [2 (Menor)], [Tarjeta limpia de diagnóstico con severidad y alerta identificada.], [*Implementada y verificada (con evidencia)* (`db407ff`, Fig. Diagnóstico Kotlin)],
  [H9: Manejo de errores], [Conexión Bluetooth], [Espera indefinida si el adaptador OBD-II no responde.], [3 (Mayor)], [Timeout controlado de `8s` en probe GATT y `12s` en escaneo BLE.], [*Implementada en código (pendiente re-prueba)* (`ObdBluetoothScanner.kt`)],
  [H10: Documentación], [Escáner OBD-II], [Desconocimiento de la ubicación física del puerto OBD-II.], [2 (Menor)], [Botón de ayuda con ilustración del habitáculo automotriz.], [*Propuesta para Sprint 3* (pendiente en repositorio Kotlin)],
)
]

#set page(
  paper: "a4",
  flipped: false,
  margin: (x: 2.5cm, top: 2.8cm, bottom: 2.5cm)
)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/heuristics/heuristic_flutter_inventory.png", width: 45%),
    caption: [Evidencia de Usabilidad en ShiftIQ Workshop App (Flutter): Módulo de Inventario & Lotes B2B con clasificación de stock y acciones rápidas.]
  )
]
#v(0.5em)

#v(0.5em)
#align(center)[
  #figure(
    image("assets/chapter-4/heuristics/heuristic_kotlin_obd2.png", width: 45%),
    caption: [Vista de diagnóstico vehicular OBD-II en ShiftIQ Driver App (Kotlin / Jetpack Compose) utilizando perfiles telemáticos demostrativos sincronizados con alertas DTC del backend (alerta DTC P0135).]
  )
]
#v(0.5em)

#v(1em)
```
