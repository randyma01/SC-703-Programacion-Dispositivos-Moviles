### **Universidad Fidélitas**

**Facultad de Ingeniería**

**Curso:** Programación para Dispositivos Móviles

**Código:** SC-703

**Estudiante:** Randy Martínez Sandí

**Profesor:** Rafael Villalta Vargas

**Fecha:** 28 de noviembre del 2026

---

#### Práctica Programada 5: NotiNewsApp (Aplicación de Noticias en Tiempo Real con API REST y Firebase)

Enlaces de Entrega del Proyecto

- **Enlace directo al proyecto en FlutterFlow:**
  - **ID:** noti-news-app-3c7jub
  - **Enlace:** [https://app.flutterflow.io/project/noti-news-app-3c7jub](https://app.flutterflow.io/project/noti-news-app-3c7jub)

- **Enlace al repositorio en GitHub:**
  - **Repo:** SC-703 - Práctica Programada 5
  - **Enlace:** [https://github.com/randyma01/SC-703-Programacion-Dispositivos-Moviles/tree/main/practicas-programadas/practica-programada-5/noti_news_app](https://github.com/randyma01/SC-703-Programacion-Dispositivos-Moviles/tree/main/practicas-programadas/practica-programada-5/noti_news_app)

---

### 1. Descripción General del Proyecto

**NotiNewsApp** es una solución móvil desarrollada en FlutterFlow y Flutter que permite consultar titulares de noticias internacionales y locales en español en tiempo real, categorizadas por secciones temáticas (Mundo, Tecnología, Negocios y Deportes). 

La aplicación integra:
1. **Autenticación en la Nube:** Sistema completo de registro e inicio de sesión seguro con **Firebase Authentication**, validación de formularios y control de sesiones activas.
2. **Consumo de API REST Externa:** Conexión en vivo con el servicio **GNews API** (`gnews.io`) a través de llamadas parametrizadas (`GetTopHeadlinesCall`) para obtener titulares actualizados en idioma español (`lang: es`) organizados por categorías.
3. **Persistencia en Base de Datos (Cloud Firestore):** Permite a los usuarios autenticados guardar y gestionar su biblioteca personalizada de artículos favoritos en la colección `saved_articles`, sincronizada en la nube en tiempo real.
4. **Diseño Modular y Componentes Reutilizables:** Implementación de componentes dedicados como `NewsArticleCard` (tarjeta de noticia con imagen, metadatos y fuente) y `EmptyStateCard` (manejo de estados vacíos).

---

### 2. Arquitectura Técnica y Servicios Integrados

#### A. Integración de API REST (GNews API)
* **Proveedor:** GNews API (`https://gnews.io`)
* **Endpoint Principal:** `https://gnews.io/api/v4/top-headlines`
* **Método HTTP:** `GET`
* **Parámetros de Consulta:**
  * `category`: Categoría dinámica (`general`, `world`, `technology`, `business`, `sports`).
  * `lang`: `es` (Noticias en español).
  * `max`: `10` titulares por llamada.
  * `apikey`: Clave de autenticación API asociada a la cuenta del desarrollador.
* **Mapeo de Datos (Data Types / Structs):**
  * `GNewsResponseStruct`: Total de artículos y lista de artículos.
  * `GNewsArticleStruct`: Título, descripción, contenido, URL externa, imagen y fecha de publicación.
  * `GNewsSourceStruct`: Nombre y URL de la agencia o medio de comunicación emisor.

#### B. Backend y Base de Datos (Firebase)
* **Firebase Authentication:**
  * Flujo de inicio de sesión por correo y contraseña (`LoginPage`).
  * Flujo de registro de nuevos usuarios con confirmación de clave y validaciones de formato.
  * Gestión de sesión, cierre de sesión y redirección reactiva.
* **Cloud Firestore:**
  * Colección `users`: Almacena el perfil del usuario autenticado (`uid`, `email`, `display_name`, `created_time`).
  * Colección `saved_articles`: Almacena los artículos marcados como favoritos por cada usuario (`article_id`, `title`, `description`, `content`, `url`, `image_url`, `published_at`, `source_name`, `category`, `user_ref`, `saved_at`).

---

### 3. Pantallas y Componentes Implementados

1. **`LoginPage`:**
   * Alternancia fluida entre las vistas de "Iniciar sesión" y "Crear cuenta".
   * Validación estricta de campos obligatorios, formato de correo y coincidencia de contraseñas.
   * Feedback de autenticación con Firebase.
2. **`HomePage`:**
   * Cabecera con saludo personalizado al usuario autenticado, estado "EN VIVO", botón de recarga, acceso a noticias guardadas y botón de logout.
   * Hero Card destacando la noticia principal del día con imagen, medio y enlace directo.
   * Parrilla interactiva de categorías temáticas (Mundo, Tecnología, Negocios, Deportes).
3. **`CategoryNewsPage`:**
   * Cabecera de categoría seleccionada con indicador de noticias disponibles en tiempo real.
   * Campo de búsqueda reactiva para filtrar artículos por palabra clave dentro de la sección.
   * Listado de noticias renderizadas dinámicamente mediante el componente `NewsArticleCard`.
4. **`ArticleDetailPage`:**
   * Vista de lectura del artículo con imagen de cabecera, etiquetas, titular completo, resumen editorial y extracto del contenido.
   * Acciones:
     * **Guardar:** Inserta el artículo en la colección `saved_articles` de Cloud Firestore vinculado al usuario.
     * **Copiar enlace:** Copia la URL del artículo al portapapeles del dispositivo.
     * **Leer artículo completo:** Redirección externa mediante `url_launcher` hacia la fuente web original.
5. **`SavedNewsPage`:**
   * Listado en tiempo real de artículos almacenados en Firestore para el usuario en sesión.
   * Manejo de estado vacío mediante `EmptyStateCard` cuando no hay artículos guardados.
6. **Componentes:**
   * `NewsArticleCard`: Card reutilizable con manejo de imágenes cacheadas (`CachedNetworkImage`), etiquetas de fuente, fecha formateada y animación de selección.
   * `EmptyStateCard`: Componente gráfico y mensaje de retroalimentación para búsquedas o listas sin resultados.

---

### 4. Evidencia Visual del Proyecto

#### A. Autenticación y Registro con Firebase
| Pantalla de Inicio de Sesión | Pantalla de Registro de Cuenta |
| :---: | :---: |
| ![Inicio de Sesión](./img/01-login-screen.png) | ![Crear Cuenta](./img/02-register-screen.png) |
| *Acceso seguro con Firebase Auth* | *Validación de credenciales y creación de usuario* |

---

#### B. Pantalla Principal (`HomePage`) y Titulares en Vivo
| Feed Principal con Categorías | Noticia Destacada en Tiempo Real |
| :---: | :---: |
| ![Home Feed](./img/03-home-page-feed.png) | ![Home Destacado](./img/04-home-page-featured.png) |
| *Saludo al usuario, noticia destacada y acceso a categorías* | *Actualización reactiva de noticias en español* |

---

#### C. Exploración por Categoría y Lectura de Artículo
| Noticias por Sección (Negocios) | Detalle y Opciones del Artículo |
| :---: | :---: |
| ![Categoría Negocios](./img/05-category-news-page.png) | ![Detalle del Artículo](./img/06-article-detail-page.png) |
| *Consulta a GNews API filtrada con barra de búsqueda* | *Lectura completa, guardado en Firestore y enlace web* |

---

#### D. Consumo de API y Arquitectura en FlutterFlow
| Dashboard y Cuota en GNews API | Estructura de Páginas en FlutterFlow |
| :---: | :---: |
| ![Dashboard GNews](./img/07-gnews-dashboard.png) | ![FlutterFlow Builder](./img/08-flutterflow-builder-home.png) |
| *Consumo de API con clave activa y peticiones registradas* | *Estructura de páginas, widgets y navegación* |

---

#### E. Componentes Modulares Reutilizables
| Componente `NewsArticleCard` |
| :---: |
| ![Componente NewsArticleCard](./img/09-flutterflow-builder-component.png) |
| *Diseño modular con 7 parámetros tipados para tarjetas de noticias* |
