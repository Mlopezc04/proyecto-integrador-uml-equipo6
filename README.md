# Sistema Integral de Gestión de Atención Universitaria (SIGAU)

**Proyecto Integrador — Lenguaje Unificado de Modelado (AYDS-I)**  
**Universidad Tecnológica de El Salvador (UTEC)** | Facultad de Informática y Ciencias Aplicadas  
**Docente:** Juan José Santos Escobar  
**Equipo:** Equipo 6 | **Fecha de entrega:** 30 de noviembre de 2026

---

## 1. Descripción del Proyecto

**SIGAU** es el análisis, modelado UML y diseño arquitectónico y de persistencia de un sistema de información orientado a centralizar la gestión de solicitudes de atención estudiantil en una institución de educación superior. La solución resuelve la dispersión de canales informales, los controles manuales, los conflictos de horario al agendar citas, la pérdida del historial de atención y la falta de reportes oportunos para la toma de decisiones.

## 2. Objetivo y Alcance

- **Objetivo general:** Analizar, modelar y diseñar mediante UML un sistema que centralice solicitudes estudiantiles, asigne responsables, administre citas sin traslapes, conserve un historial inmutable y genere reportes de gestión y carga laboral.
- **Alcance incluido:** Gestión de estudiantes con identificación única, registro y categorización de solicitudes, asignación y reasignación de responsables, programación/reprogramación/cancelación de citas con prevención de conflictos, consulta de estados e historial inmutable, registro de resultados y cierre, reapertura autorizada por coordinador, administración RBAC de usuarios/roles/permisos, integración con servicio externo de notificaciones y generación de reportes.
- **Fuera de alcance:** Desarrollo de código productivo en producción, pasarelas de pago, gestión de notas/inscripciones académicas, servidor SMTP propio y videoconferencias integradas.

## 3. Integrantes y Roles Laborales (Equipo 6)

Conforme a la sección 5 de la guía metodológica, las responsabilidades de los seis roles laborales se distribuyeron equitativamente entre los dos integrantes activos del Equipo 6, manteniendo revisiones cruzadas para garantizar la coherencia integral del modelo:

| Integrante | Carnet | Roles Laborales Asumidos | Documentos y Evidencias Entregadas |
| :--- | :--- | :--- | :--- |
| **Marcelo Daniel López Cruz** | `25-0554-2025` | 1. Analista de Sistemas y Requisitos<br>2. Arquitecto de Software y Modelador UML<br>3. Responsable de Calidad, Integración y Documentación | • `01-analisis/01_Documento_Analisis_SIGAU_Equipo6.docx` (problema, alcance, 12 RF, 7 RNF, 10 RN, 12 CA) y `01_Matriz_Trazabilidad_SIGAU_Equipo6.xlsx`.<br>• Diagramas estructurales y arquitectónicos en StarUML 5 (`Clases`, `Paquetes`, `Componentes`, `Despliegue`) e integración del archivo fuente `02-modelo-uml/proyecto.mdj`.<br>• `05-validacion/05_Informe_Validacion_y_Calidad_SIGAU_Equipo6.docx` (4 decisiones de calidad y validación cruzada), `README.md`, estructura del repositorio y apoyo conjunto en `06-video/` y `07-presentacion/`. |
| **Luis Fernando Alas Minero** | `27-1044-2026` | 1. Analista de Procesos e Interacciones<br>2. Diseñador de Datos y Persistencia<br>3. Scrum Master y Coordinador | • Diagramas de casos de uso y comportamiento en StarUML 5 (`Casos de Uso`, `Actividad`, `Secuencia`, `Comunicación`, `Máquina de Estados`) y exportaciones PNG en `02-modelo-uml/`.<br>• `03-persistencia/03_Persistencia_Modelo_Datos_SIGAU_Equipo6.docx` (modelo lógico 3FN, resolución N:M, diccionario de datos), Diagrama ERD y `03_script_ddl_sigau.sql`.<br>• `04-scrum/04_Evidencias_Scrum_SIGAU_Equipo6.docx` y `04_Tablero_Backlogs_Scrum_SIGAU_Equipo6.xlsx` (Product Backlog, 5 Sprint Backlogs, seguimiento y retrospectiva), más apoyo conjunto en `06-video/` y `07-presentacion/`. |

## 4. Herramientas Utilizadas

- **Modelado UML y ERD:** StarUML versión 5 (`.mdj` y exportaciones PNG)
- **Documentación técnica (APA 7.ª edición):** Microsoft Word (`.docx`) y Excel (`.xlsx`)
- **Persistencia de datos:** SQL DDL estándar para PostgreSQL 16 (3FN)
- **Control de versiones y publicación:** GitHub (repositorio público)

## 5. Índice de Entregables del Repositorio

| Carpeta | Contenido y Enlace |
| :--- | :--- |
| [`01-analisis/`](./01-analisis/) | Documento formal APA de análisis (problema, alcance, actores, 12 RF, 7 RNF, 10 RN, 12 CA) y Matriz de Trazabilidad en Excel. |
| [`02-modelo-uml/`](./02-modelo-uml/) | Archivo fuente editable `proyecto.mdj` (StarUML 5) y exportaciones PNG legibles de los 9 diagramas obligatorios (Casos de Uso, Actividad, Secuencia, Comunicación, Máquina de Estados, Clases, Paquetes, Componentes y Despliegue). |
| [`03-persistencia/`](./03-persistencia/) | Documento APA de persistencia (correspondencia UML-BD, resolución N:M, diccionario de datos y justificación 3FN) y script `03_script_ddl_sigau.sql`. |
| [`04-scrum/`](./04-scrum/) | Documento de evidencias Scrum (Product Backlog, 5 Sprint Backlogs, incrementos, impedimentos y retrospectiva) y tablero de seguimiento en Excel. |
| [`05-validacion/`](./05-validacion/) | Informe de validación cruzada integral y 4 decisiones de diseño de calidad (Problema, Decisión e Impacto). |
| [`06-video/`](./06-video/) | Video explicativo obligatorio de exactamente 2:00 minutos: [`solucion-2-minutos.mp4`](./06-video/solucion-2-minutos.mp4). |
| [`07-presentacion/`](./07-presentacion/) | Presentación ejecutiva final para la defensa técnica en Microsoft Teams. |

## 6. Instrucciones para Abrir el Archivo StarUML (`.mdj`)

1. Instalar o abrir **StarUML versión 5**.
2. Descargar el archivo fuente editable ubicado en [`02-modelo-uml/proyecto.mdj`](./02-modelo-uml/).
3. En StarUML 5, seleccionar **File → Open...** y elegir `proyecto.mdj`.
4. Utilizar el panel derecho **Model Explorer** para navegar por los modelos de comportamiento, estructura, arquitectura y persistencia, haciendo doble clic sobre cada diagrama para visualizarlo o editarlo.

## 7. Descripción Breve del Modelo de Datos

El modelo lógico de datos se encuentra normalizado hasta **Tercera Forma Normal (3FN)** y guarda correspondencia directa 1:1 con el Diagrama de Clases UML mediante **12 tablas relacionales** (`rol`, `permiso`, `rol_permiso`, `usuario`, `estudiante`, `personal_atencion`, `categoria_solicitud`, `solicitud`, `cita`, `historial_estado`, `resultado_atencion` y `notificacion`).  
Destacan la resolución de la relación muchos a muchos entre `Rol` y `Permiso` mediante `rol_permiso`, el mapeo de herencia de `Usuario` por clave compartida (`Class Table Inheritance`), las restricciones `CHECK` alineadas a la máquina de estados, el índice parcial anti-traslapes de citas (`RN-04`) y la política `ON DELETE RESTRICT` para preservar el historial inmutable (`RN-05`, `RN-10`).

## 8. Video Explicativo (2 Minutos)

El video obligatorio de exactamente 2 minutos que resume el problema, la solución SIGAU, los diagramas UML representativos, la arquitectura, la persistencia y los beneficios se encuentra disponible en:
- Ruta directa: [`06-video/solucion-2-minutos.mp4`](./06-video/solucion-2-minutos.mp4)

## 9. Resumen de Scrum y Conclusiones

El desarrollo se gestionó mediante **5 Sprints** organizados en un Product Backlog de 15 historias/elementos técnicos (90 Story Points): Sprint 1 (Requisitos y Casos de Uso), Sprint 2 (Comportamiento UML), Sprint 3 (Estructura y Arquitectura), Sprint 4 (Persistencia y SQL) y Sprint 5 (Validación, Calidad, Video y Defensa). La distribución equilibrada en dos integrantes con revisiones cruzadas permitió mantener consistencia de nomenclatura y trazabilidad en cada incremento.

En conclusión, SIGAU demuestra que establecer primero requisitos verificables y una matriz de trazabilidad bidireccional permite construir modelos UML 2.5.1, una arquitectura modular desacoplada y una base de datos 3FN completamente coherentes entre sí, reduciendo riesgos técnicos antes de pasar a una eventual fase de implementación.
