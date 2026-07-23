# 🎯 Focus Seven

![Versión](https://img.shields.io/github/v/release/YandreyC/focus-seven?style=for-the-badge&label=Versi%C3%B3n&color=blue)
[![Descargar APK](https://img.shields.io/github/v/release/YandreyC/focus-seven?style=for-the-badge&label=Descargar%20APK&color=238636&logo=android&logoColor=white)](https://github.com/YandreyC/focus-seven/releases/latest)

Un organizador de tareas y entregables semanales ligero, visual y enfocado en la productividad sin distracciones. Esta aplicación fue diseñada bajo un enfoque **offline-first**, lo que significa que no requiere conexión a internet, cuentas en la nube ni configuraciones complejas; todo tu progreso se almacena de forma segura y veloz directamente en el dispositivo.

---

## 🚀 Instalación y Descarga

¡Prueba **Focus7** directamente en tu teléfono Android!

1. Haz clic en el botón **Descargar APK** (o dirígete a la sección de [Releases de GitHub](https://github.com/YandreyC/focus-seven/releases/latest)).
2. Descarga el archivo `.apk` de la última versión disponible.
3. Abre el archivo descargado en tu dispositivo e instálalo *(si tu teléfono lo solicita, permite la instalación de fuentes desconocidas)*.

---

## ✨ Características Principales

*   **Vista Semanal Interactiva:** Visualiza tus pendientes organizados estrictamente de Lunes a Domingo de un solo vistazo.
*   **Priorización por Colores:** Clasifica tus entregas según su urgencia (Alta, Media, Baja) mediante un código visual limpio.
*   **Rendimiento Offline:** Persistencia de datos local e instantánea (sin tiempos de carga ni latencia de red).
*   **Diseño Minimalista:** Sin alarmas molestas ni flujos tediosos; solo abres la app, gestionas tu día y continúas con tus tareas.

## 🛠️ Tecnologías Utilizadas

*   **Lenguaje:** Dart
*   **Framework:** [Flutter](https://flutter.dev) (Multiplataforma)
*   **Almacenamiento Local:** Hive / Shared Preferences (Almacenamiento clave-valor ultra rápido)
*   **Arquitectura:** Feature-Driven + Layered Architecture (Separación limpia entre datos, lógica de estado e interfaz visual)

## 📁 Estructura del Proyecto (`lib/`)

La arquitectura del código se mantiene modular y fácil de mantener:
*   `data/`: Modelos de datos y servicio de persistencia local en el dispositivo.
*   `business_logic/`: Controladores encargados de la gestión del estado y actualización de tareas.
*   `presentation/`: Pantallas, modales y componentes visuales de la interfaz.
*   `core/`: Configuraciones globales como los temas visuales (colores de prioridad) y constantes de la app.

---

Desarrollado con fines de organización personal y aprendizaje técnico en desarrollo móvil modular. 🚀