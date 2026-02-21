![Toktik portada](https://technobrains.io/wp-content/uploads/2021/07/flutter-Featured-Blog-Image2.jpg)

# TokTik

**TokTik** es una plataforma móvil desarrollada con **Flutter** diseñada para replicar la experiencia de usuario (UX) de consumo de video vertical. Este proyecto fue creado como un ejercicio práctico para consolidar conocimientos fundamentales sobre el desarrollo de interfaces y lógica de flujo en Flutter.

---

## Capacidades Técnicas

* **UX Inmersiva:** Interfaz de alta fidelidad con navegación fluida, optimizada para la interacción gestual (Igual que TikTok).
* **Abstracción de Datos:** Implementación de una capa de servicios que simula peticiones asíncronas, gestionando la carga de recursos multimedia mediante una arquitectura de proveedores de datos (Datos desde un dataSource, local en assets).

---

## Arquitectura y Objetivos de Ingeniería

El proyecto se centró en la implementación de patrones escalables y componentes avanzados del SDK de Flutter:

1.  **Estructuración Modular:** Organización de código bajo principios de separación de responsabilidades.
2.  **Optimización de Renderizado:** Uso de `PageView.builder` para la gestión eficiente de memoria y carga bajo demanda (*lazy loading*).
3.  **Sistemas de Diseño (Design Systems):** Centralización de la identidad visual y escalabilidad de estilos mediante `ThemeData`.
4.  **Gestión de Estado Reactiva:** Implementación de lógica de negocio desacoplada de la UI para un manejo de estados predecible.
5.  **Data Handling:** Procesamiento de activos locales y validación estricta de tipos en Dart.

---

## Despliegue Local

Sigue estos pasos para ejecutar el entorno de desarrollo pero antes
debes agregar los videos en el directorio **/toktik/assets/videos/**
y configurar sus datos en el DataSource local hubicado en 
**/toktik/lib/shared/data/data_videos.dart**:

1.  **Clonación del repositorio:**
    ```bash
    git clone .......
    ```
2.  **Sincronización de dependencias:**
    ```bash
    flutter pub get
    ```
3.  **Ejecución de la instancia:**
    ```bash
    flutter run
    ```

---
*Desarrollado como parte de mi crecimiento en el stack de Flutter.*
