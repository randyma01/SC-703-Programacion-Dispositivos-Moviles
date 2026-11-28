# Práctica Programada 5: NotiNewsApp
### SC-703 - Programación para Dispositivos Móviles
**Universidad Fidélitas • Facultad de Ingeniería**  
**Estudiante:** Randy Martínez Sandí  
**Profesor:** Rafael Villalta Vargas  
**Fecha:** 28 de noviembre del 2026  

---

## 📌 Enlaces Rápidos del Proyecto
* **Proyecto en FlutterFlow:** [https://app.flutterflow.io/project/noti-news-app-3c7jub](https://app.flutterflow.io/project/noti-news-app-3c7jub) (`noti-news-app-3c7jub`)
* **Código Fuente en GitHub:** [https://github.com/randyma01/SC-703-Programacion-Dispositivos-Moviles/tree/main/practicas-programadas/practica-programada-5/noti_news_app](https://github.com/randyma01/SC-703-Programacion-Dispositivos-Moviles/tree/main/practicas-programadas/practica-programada-5/noti_news_app)
* **Documento de Entrega:** [randy-martinez-practica-programa-5.md](./docs/randy-martinez-practica-programa-5.md)

---

## 📱 Descripción de la Solución
**NotiNewsApp** es una aplicación móvil multiplataforma desarrollada con **FlutterFlow** y **Flutter**, diseñada para ofrecer una experiencia fluida de lectura de noticias en español actualizadas en tiempo real mediante el consumo de **GNews API**, complementada con persistencia en la nube a través de **Firebase Authentication** y **Cloud Firestore**.

### Características Principales:
* **Autenticación Dual con Firebase:** Login y Registro de usuarios con validación reactiva de credenciales y sesiones persistentes.
* **Integración RESTful con GNews API:** Consumo del endpoint `top-headlines` con soporte de parámetros de idioma (`lang=es`), límite (`max=10`) y categorías dinámicas.
* **Secciones Temáticas:** Exploración de noticias por categorías: *Mundo*, *Tecnología*, *Negocios* y *Deportes*.
* **Búsqueda en Vivo:** Filtrado dinámico de artículos por palabras clave dentro de cada categoría.
* **Detalle y Marcadores (Favoritos):** Ficha técnica con resumen editorial, extracto, botón para guardar artículos en Cloud Firestore, copiar enlaces y apertura del sitio web original vía `url_launcher`.
* **Componentes UI Reutilizables:** Componente modular `NewsArticleCard` para el renderizado eficiente de titulares con imágenes cacheadas y `EmptyStateCard` para control de estados vacíos.

---

## 🛠️ Stack Tecnológico
* **Framework:** Flutter 3.47+ / Dart 3.13+
* **Plataforma Low-Code:** FlutterFlow
* **Backend as a Service:** Firebase Authentication & Cloud Firestore
* **API REST Externa:** [GNews API](https://gnews.io) (`v4/top-headlines`)
* **Librerías Clave:** `cached_network_image`, `url_launcher`, `go_router`, `provider`, `firebase_core`, `cloud_firestore`.

---

## 📸 Evidencia Visual y Capturas

| 1. Inicio de Sesión | 2. Registro de Usuario | 3. Pantalla Principal |
| :---: | :---: | :---: |
| ![Login](./docs/img/01-login-screen.png) | ![Registro](./docs/img/02-register-screen.png) | ![Home Feed](./docs/img/03-home-page-feed.png) |

| 4. Noticia Destacada | 5. Sección por Categoría (Negocios) | 6. Detalle del Artículo |
| :---: | :---: | :---: |
| ![Destacado](./docs/img/04-home-page-featured.png) | ![Categoría](./docs/img/05-category-news-page.png) | ![Detalle](./docs/img/06-article-detail-page.png) |

| 7. Dashboard de GNews API | 8. FlutterFlow - Estructura de Páginas | 9. FlutterFlow - Componente Tarjeta |
| :---: | :---: | :---: |
| ![Dashboard GNews](./docs/img/07-gnews-dashboard.png) | ![FlutterFlow Builder](./docs/img/08-flutterflow-builder-home.png) | ![Componente Card](./docs/img/09-flutterflow-builder-component.png) |

---

## 🚀 Ejecución Local

Para ejecutar el código fuente en un emulador o dispositivo físico:

```bash
cd noti_news_app
flutter pub get
flutter run
```
