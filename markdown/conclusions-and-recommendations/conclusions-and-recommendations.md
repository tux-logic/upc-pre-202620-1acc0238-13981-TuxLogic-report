# Conclusiones y Recomendaciones

## Conclusiones

1. **Contraste de los Problem Statements (PS-1 y PS-2) frente al Ecosistema Móvil Implementado:**  
   Al culminar los Sprints 1, 2 y 3, el equipo contrastó los dos *Problem Statements* formulados bajo Lean UX frente a la operación de la Landing Page, el backend Monolito Modular DDD (`shiftiq-platform`) en Render Cloud y las dos aplicaciones móviles desplegadas en Firebase App Distribution:
   - Respecto al **Problem Statement 1 (Dueños y Administradores de Talleres Automotrices B2B)**, el desarrollo y distribución de **ShiftIQ Workshop App** (Flutter, publicada hasta la versión `1.0.18-develop (18)` en Firebase App Distribution y release `v0.2.0` en GitHub) digitalizó la gestión de sucursales y horarios de atención, el control por roles, el inventario por lotes, la agenda de citas por bahías, las órdenes de trabajo, cotizaciones, comprobantes y pagos con Mercado Pago. Centralizar estos procesos en una aplicación móvil reduce la dependencia de cuadernos físicos y hojas de cálculo aisladas.
   - Respecto al **Problem Statement 2 (Conductores de Vehículos Particulares B2C)**, el desarrollo y distribución de **ShiftIQ Driver App** (Kotlin / Jetpack Compose, publicada hasta la versión `1.0.5-develop (5)` en Firebase App Distribution) redujo la asimetría informativa del conductor mediante el resumen de salud vehicular, *Mi Garaje* con protección del vehículo principal, visualización de alertas DTC traducidas a lenguaje natural, exploración de talleres en mapa interactivo MapLibre, agendamiento de citas y localización bilingüe ES/EN. Cabe precisar con total transparencia que, mientras la gestión operativa (autenticación, vehículos, talleres, citas y consulta de alertas DTC almacenadas) opera contra la API REST en Render Cloud, las lecturas de telemetría y sensores OBD-II son simuladas mediante datos de demostración y no provienen de un dispositivo físico OBD-II conectado a un vehículo real.

2. **Contraste de Assumptions frente a Entrevistas de Validación y Evaluaciones Heurísticas:**  
   La validación cualitativa con usuarios representativos de ambos segmentos (un administrador de taller en el Segmento 1 y una conductora particular en el Segmento 2), junto con la evaluación basada en las 10 Heurísticas de Jakob Nielsen, orientó mejoras concretas entre el Sprint 2 y el Sprint 3:
   - *User & Benefit Assumptions:* Se corroboró que el administrador de taller percibe como claro e intuitivo el manejo de órdenes de trabajo y tareas mecánicas, sugiriendo guías interactivas de bienvenida para nuevos técnicos. En el segmento conductor, se observó que explicar fallas en lenguaje cotidiano con severidad mejora la comprensión frente al código técnico crudo, y que el ingreso del VIN de 17 caracteres y la confirmación de citas requieren validaciones explícitas.
   - *Feature Assumptions:* A partir de los hallazgos evaluados, en el Sprint 3 se incorporaron el cambio bilingüe ES/EN, el selector ergonómico de horarios acotado a feriados y disponibilidad del taller, el bloqueo biométrico, la subida de fotografías vehiculares y la eliminación de mocks de interfaz en los flujos de cliente.

3. **Evaluación Honesta de los Hypothesis Statements (Lean UX):**  
   El contraste de las tres hipótesis de negocio de la Sección 1.2.2.3 diferencia claramente entre haber implementado una funcionalidad y haber comprobado su impacto en producción:
   - *Hipótesis 1 (Gestión Proactiva del Taller — meta: >= 50% de órdenes mensuales desde alertas en 90 días):* Quedó habilitada de extremo a extremo la infraestructura móvil y backend para consultar alertas DTC, agendar citas y abrir órdenes de trabajo; comprobar el umbral del 50% durante 90 días requiere operación piloto continua en talleres reales.
   - *Hipótesis 2 (Adopción y Confianza del Conductor — meta: retención > 60% a 60 días y 70% de apertura en 48 h):* Las sesiones de validación reflejaron disposición de uso preventivo mensual y ante alertas; sin embargo, medir retención real a 60 días requiere despliegue comercial con adaptadores físicos ELM327 instalados en vehículos activos.
   - *Hipótesis 3 (Agendamiento Sin Fricción — meta: conversión >= 35% de alertas DTC a citas confirmadas en < 72 h):* Completar el flujo de selección de taller y reserva en menos de 60 segundos en una prueba guiada evidencia fluidez y usabilidad de la interfaz, pero no acredita por sí solo la tasa de conversión de alertas a citas en 72 horas, la cual deberá medirse en producción abierta.

4. **Consolidación Técnica, Calidad de Software y Entrega Continua (Sprints 1, 2 y 3):**  
   - **Landing Page y Backend Monolito Modular DDD:** Landing comercial activa en Vercel ([https://shiftiq-landing-page.vercel.app/](https://shiftiq-landing-page.vercel.app/)) y backend REST en Render Cloud ([https://shiftiq-platform.onrender.com](https://shiftiq-platform.onrender.com)) con Spring Boot, Java y PostgreSQL, documentado en Swagger UI y validado con **369 pruebas de regresión** (`./mvnw test`, 0 fallos, 5 omitidas).
   - **ShiftIQ Workshop App (Flutter):** Suite ejecutada con `flutter test` (**202 pruebas aprobadas** y 1 desviación puntual por cambio de fecha/zona horaria en `billing_use_cases_test.dart` al ejecutarse pasada la medianoche UTC-5), releases `v0.1.0` y `v0.2.0` en GitHub y despliegue continuo en Firebase App Distribution (`ShiftIQ Workshop`, versión `1.0.18-develop (18)`).
   - **ShiftIQ Driver App (Kotlin):** Suite de pruebas unitarias validada en Gradle (`:app:testDebugUnitTest`, `BUILD SUCCESSFUL`, 33 tareas ejecutadas), 24 Pull Requests integrados con participación de los 5 miembros del equipo y despliegue continuo en Firebase App Distribution (`ShiftIQ Client`, versión `1.0.5-develop (5)`).

---

## Recomendaciones

1. **Integración Futura con Hardware Físico OBD-II en Vehículos Reales:**  
   - Dado que en el alcance actual las lecturas de telemetría y sensores OBD-II utilizan datos de demostración, se recomienda abordar en la siguiente etapa evolutiva la integración con adaptadores físicos OBD-II (protocolo ELM327 / SAE J1979) instalados en vehículos reales en circulación.

2. **Ejecución de Piloto Longitudinal de 60 a 90 Días con Talleres Independientes en Lima:**  
   - Desplegar las versiones distribuidas en Firebase (`ShiftIQ Workshop` y `ShiftIQ Client`) en una cohorte piloto de talleres de Lima Metropolitana y sus clientes durante 60 a 90 días, midiendo con analítica de eventos las metas de Lean UX (conversión alerta-a-cita >= 35%, órdenes preventivas >= 50% y retención a 60 días > 60%).

3. **Implementación de Mejoras Heurísticas Evolutivas y Nueva Ronda con Usuarios:**  
   - Incorporar en próximas iteraciones las mejoras clasificadas como propuestas evolutivas en la evaluación heurística (guía interactiva inicial con tooltips para nuevos mecánicos, autocompletado predictivo de placas, confirmación `PopScope` en formularios extensos y guía ilustrada de ubicación del puerto OBD-II según vehículo), seguidas de una segunda ronda de pruebas de usabilidad.

4. **Publicación en Tiendas Oficiales, Notificaciones Push (FCM) y Observabilidad Productiva:**  
   - Gestionar la publicación firmada en **Google Play Store** y **Apple App Store**, integrar **Firebase Cloud Messaging (FCM)** para alertas preventivas push en segundo plano ante códigos DTC críticos, y añadir monitoreo operativo y homologación directa con un Operador de Servicios Electrónicos (OSE/SUNAT).
