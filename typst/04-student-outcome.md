```{=typst}
#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 1.6cm, top: 1.8cm, bottom: 1.8cm)
)

== Student Outcome

El curso contribuye al cumplimiento del Student Outcome ABET:

#v(0.4em)
#text(weight: "bold", fill: rgb("#1e3a8a"))[ABET -- EAC -- Student Outcome 7]

#text(weight: "bold")[Criterio:] La capacidad de adquirir y aplicar nuevos conocimientos según sea necesario, utilizando estrategias de aprendizaje apropiadas.

En el siguiente cuadro se describen las acciones realizadas y los enunciados de conclusiones por parte del grupo, que permiten sustentar el logro del *ABET -- EAC -- Student Outcome 7* a lo largo de las entregas del proyecto (*AV1*, *TB1*, *AV2* y *TF / Sprint 3*). Como se muestra en la Tabla 1, se detallan por cada participante sus acciones específicas por entrega y las conclusiones acumuladas del equipo:

#v(0.4em)
#align(center)[
  #text(weight: "bold")[Tabla 1] \
  #text(style: "italic")[Matriz de Student Outcomes por Participante y Entrega (AV1, TB1, AV2 y Trabajo Final)]
]
#v(0.3em)
#text(size: 8.5pt)[
#table(
  columns: (16%, 62%, 22%),
  stroke: 0.4pt + rgb("#cbd5e1"),
  inset: (x: 7pt, y: 5pt),
  fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { white },
  table.header(
    [#text(fill: white, weight: "bold")[Criterio específico]],
    [#text(fill: white, weight: "bold")[Acciones realizadas por integrante (AV1, TB1, AV2 y Trabajo Final)]],
    [#text(fill: white, weight: "bold")[Conclusiones acumuladas]],
  ),
  [*Criterio 1:*\
Actualiza conceptos y conocimientos necesarios para su desarrollo profesional y en especial para su proyecto en soluciones de software.],
  [
    *Mamani Vilca, Alan Jaivi:*
    - *AV1:* Diseñó, ejecutó y registró las entrevistas cualitativas del segmento B2B, estructuró el EventStorming estratégico, Candidate Bounded Context Canvases, Context Mapping, flujos de mensajes de dominio y el modelo de arquitectura C4.
    - *TB1:* Aplicó gestión ágil bajo Scrum liderando el Sprint Planning 1, la formulación del Sprint Goal, la asignación de líderes y el seguimiento en Jira Software (45 Story Points).
    - *AV2:* Lideró la coordinación del Sprint 2 y profundizó en Flutter, integración con servicios backend y despliegue móvil en Firebase App Distribution.
    - *TF (Sprint 3):* Automatizó los pipelines de CI/CD en GitHub Actions con versionado dinámico incremental y validación de credenciales hacia Firebase App Distribution para ambas aplicaciones móviles (`ShiftIQ Workshop` `1.0.18-develop (18)` y `ShiftIQ Client` `1.0.5-develop (5)`).

    *Machacca Soto, Aldo Jeanfranco:*
    - *AV1:* Profundizó en Domain-Driven Design estratégico y táctico, modelado C4 y compilación documental con Typst y gráficos vectoriales SVG.
    - *TB1:* Aplicó verificación continua en backend con GitFlow, Conventional Commits, pruebas unitarias con JUnit y Mockito, y especificación OpenAPI/Swagger UI.
    - *AV2:* Aplicó arquitectura móvil multiplataforma con Flutter y Dart para talleres B2B (sucursales, órdenes de trabajo y distribución de binarios).
    - *TF (Sprint 3):* Implementó en Flutter el Portal de Clientes, pagos digitales con Mercado Pago, bloqueo biométrico, horarios de atención con feriados, subida de fotografías vehiculares, localización ES/EN y publicación de releases `v0.1.0` y `v0.2.0` con APK adjunto.

    *Ramos Hinostroza, Diego Antonio:*
    - *AV1:* Actualizó conocimientos en DevOps, inicialización de repositorios bajo GitFlow y definición de perfiles bajo Lean UX.
    - *TB1:* Aplicó diseño UI/UX móvil desarrollando wireframes, wireflows, mockups de alta fidelidad y prototipo interactivo en Figma.
    - *AV2:* Aplicó desarrollo móvil nativo en Android con Kotlin y Jetpack Compose, arquitectura en capas y consumo de servicios REST.
    - *TF (Sprint 3):* Fortaleció las pruebas unitarias y la alineación de contratos/DTOs y subida de archivos compartidos tanto en Flutter (`flutter test`) como en Android Kotlin (Gradle / JUnit).

    *Mallqui Vilca, Dhilsen Armil:*
    - *AV1:* Investigó Needfinding, Empathy Maps e Impact Mapping para alinear requerimientos técnicos con objetivos de negocio.
    - *TB1:* Diseñó la Landing Page responsive, especificó la gestión de configuración de software y configuró los despliegues en Vercel y Docker.
    - *AV2:* Implementó el módulo de inventario en Kotlin/Compose y alineó los contratos REST de inventario con el backend.
    - *TF (Sprint 3):* Integró datos reales del backend para talleres, bahías disponibles y citas, implementó mapas interactivos MapLibre con coordenadas reales y refinó las vistas de diagnóstico OBD-II demostrativo en Kotlin.

    *Vidal Malaga, Jareth Beycker:*
    - *AV1:* Aplicó análisis competitivo, matriz SWOT, priorización del Product Backlog y definición de 60 historias de usuario bajo formato INVEST.
    - *TB1:* Formuló las guías de estilo, arquitectura de información y esquemas de navegación global del producto.
    - *AV2:* Desarrolló en Kotlin/Compose los flujos B2C de Mi Garaje y perfiles demostrativos de diagnóstico DTC e informes PDF (identificados expresamente como datos de demostración y no de un dispositivo OBD-II real).
    - *TF (Sprint 3):* Consolidó en Kotlin la protección del vehículo principal, la internacionalización bilingüe ES/EN, la paridad multi-rol con Flutter y la promoción formal de cambios a la rama principal `main`.
  ],
  [
    - *AV1:* El equipo demostró autoaprendizaje al adoptar DDD, Typst, C4, EventStorming e Impact Mapping para estructurar la arquitectura base del proyecto.
    - *TB1:* Se consolidó la aplicación de conocimientos en diseño UI/UX (Figma), gestión de configuración (GitFlow, Vercel, Docker, Render) y verificación backend con JUnit y OpenAPI.
    - *AV2:* Se aplicó desarrollo móvil dual (Flutter y Kotlin) integrado con la API REST en Render Cloud, diferenciando la operación conectada al backend de las lecturas OBD-II demostrativas.
    - *TF (Sprint 3):* El equipo completó la paridad funcional de ambas aplicaciones móviles, pagos digitales, mapas interactivos, i18n ES/EN, pruebas unitarias y entrega continua automatizada en Firebase App Distribution.
  ],
  [*Criterio 2:*\
Reconoce la necesidad del aprendizaje permanente para el desempeño profesional y el desarrollo de proyectos en soluciones de software.],
  [
    *Mamani Vilca, Alan Jaivi:*
    - *AV1:* Reconoció la necesidad del aprendizaje continuo en UX Research y entrevistas cualitativas para iterar soluciones centradas en el usuario.
    - *TB1:* Comprendió la importancia de la capacitación continua en Scrum y seguimiento de métricas colaborativas en Jira Software.
    - *AV2:* Reconoció la relevancia de combinar liderazgo técnico, arquitectura de software, Flutter y Firebase para entregar soluciones funcionales.
    - *TF (Sprint 3):* Valoró el aprendizaje continuo en DevOps móvil y automatización CI/CD para garantizar entregas reproducibles sin conflictos de versionado.

    *Machacca Soto, Aldo Jeanfranco:*
    - *AV1:* Reconoció la importancia de profundizar continuamente en patrones de desacoplamiento bajo *Domain-Driven Design* (Monolito Modular preparado para evolución futura), seguridad y automatización documental.
    - *TB1:* Comprendió la trascendencia de las pruebas automatizadas y estándares OpenAPI para garantizar contratos estables en backend.
    - *AV2:* Asimiló la importancia de actualizarse en empaquetado y distribución multiplataforma sincronizada con APIs en la nube.
    - *TF (Sprint 3):* Reconoció la necesidad de actualización constante en pagos digitales, seguridad biométrica móvil e internacionalización de aplicaciones.

    *Ramos Hinostroza, Diego Antonio:*
    - *AV1:* Comprendió la necesidad de capacitarse en integración continua, automatización y gestión ágil.
    - *TB1:* Valoró el aprendizaje constante en diseño de interacción móvil y accesibilidad en Figma.
    - *AV2:* Reconoció la importancia de dominar interfaces declarativas en Android y su integración con servicios en la nube.
    - *TF (Sprint 3):* Comprendió que mantener actualizadas las suites de pruebas unitarias ante cambios de contratos es esencial para evitar regresiones en proyectos multiplataforma.

    *Mallqui Vilca, Dhilsen Armil:*
    - *AV1:* Reconoció la relevancia del aprendizaje continuo en ingeniería de requerimientos y aseguramiento de calidad.
    - *TB1:* Comprendió que la gestión de configuración y los despliegues en la nube evolucionan constantemente y exigen formación continua.
    - *AV2:* Reconoció la importancia de la arquitectura limpia móvil y la alineación estricta de contratos cliente-servidor.
    - *TF (Sprint 3):* Valoró la actualización continua en librerías geoespaciales abiertas (MapLibre) y en la integración limpia de datos reales en aplicaciones Android.

    *Vidal Malaga, Jareth Beycker:*
    - *AV1:* Valoró el aprendizaje permanente en gestión de producto y análisis competitivo para sostener la propuesta de valor.
    - *TB1:* Reconoció la necesidad de capacitarse de forma sostenida en sistemas de diseño escalables y arquitectura de información.
    - *AV2:* Identificó la necesidad de profundizar en Kotlin, Compose y Gradle, reconociendo que una futura conexión con hardware OBD-II real exigirá capacitación específica en protocolos automotrices físicos.
    - *TF (Sprint 3):* Reconoció la importancia del aprendizaje continuo en internacionalización móvil, paridad inter-plataforma y mantenimiento colaborativo mediante Pull Requests.
  ],
  [
    - *AV1:* El aprendizaje continuo resultó indispensable para afrontar desafíos arquitectónicos y metodológicos complejos.
    - *TB1:* Reafirmó la necesidad de adaptación tecnológica rápida entre frontend, backend y diseño móvil.
    - *AV2:* Permitió reconocer con transparencia las competencias técnicas pendientes para una futura integración con hardware OBD-II real.
    - *TF (Sprint 3):* Consolidó una cultura de mejora continua en calidad, CI/CD móvil y trabajo colaborativo multiplataforma.
  ],
)
]
#v(0.5em)

#set page(
  paper: "a4",
  flipped: false,
  margin: (x: 2.5cm, top: 2.8cm, bottom: 2.5cm)
)
#pagebreak()
```
