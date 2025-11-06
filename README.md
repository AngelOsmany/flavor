# 📱 Flavor App - Aplicación Flutter con Múltiples Flavors

## 📋 Descripción del Proyecto
Esta aplicación Flutter demuestra la implementación de **múltiples flavors** (sabores) para gestionar diferentes entornos de desarrollo.  
Cada flavor tiene su propia API, nombre, ícono y configuración visual personalizada.  

El objetivo del proyecto es **mostrar el consumo de distintas APIs públicas**, el uso de **variables de entorno** y la **generación de APKs firmados** para cada flavor.

---

## 🚀 Flavors Configurados

Se configuraron **tres flavors** distintos:

### 🧩 1. `dev` (Desarrollo)
- **Nombre de la app:** Flavor Dev  
- **Icono:** Personalizado para desarrollo  
- **Color primario:** Azul  
- **API utilizada:** [JSONPlaceholder](https://jsonplaceholder.typicode.com/posts/1)  
- **Propósito:** Devuelve datos ficticios de posts  
- **Respuesta esperada:** JSON con `id`, `userId`, `title`, `body`  
- **Environment:** DEV  

### 🧪 2. `qa` (Quality Assurance)
- **Nombre de la app:** Flavor QA  
- **Icono:** Personalizado para QA  
- **Color primario:** Naranja  
- **API utilizada:** [Agify API](https://api.agify.io?name=john)  
- **Propósito:** Predice la edad basada en un nombre  
- **Respuesta esperada:** JSON con `name`, `age`, `count`  
- **Environment:** QA  

### 🏁 3. `prod` (Producción)
- **Nombre de la app:** Flavor Prod  
- **Icono:** Estándar de producción  
- **Color primario:** Verde  
- **API utilizada:** [Genderize API](https://api.genderize.io?name=alex)  
- **Propósito:** Predice el género basado en un nombre  
- **Respuesta esperada:** JSON con `name`, `gender`, `probability`  
- **Environment:** PRODUCTION  

---

## ⚙️ Características Técnicas

### ✅ Consumo de API
- Cada flavor realiza una llamada HTTP a una API pública distinta.  
- Muestra el **string de respuesta** en pantalla.  
- Incluye manejo de errores y estado de carga.  

### ✅ Variables de Entorno
- Se utiliza una variable de entorno para mostrar el nombre del ambiente actual (DEV, QA o PROD).  
- Las variables se inyectan mediante la configuración de cada flavor.  

### ✅ Personalización Visual
- Cada flavor tiene nombre, ícono y color primario únicos.  

### ✅ Navegación
- Página principal con llamada a API.  
- Segunda página informativa.  
- Tercera página de configuración.  
- Navegación mediante **Bottom Navigation Bar**.  

---

## 🛠️ Ejecución del Proyecto

### Estructura de archivos principales
```
lib/
 ├── dev_main.dart
 ├── qa_main.dart
 ├── prod_main.dart
```

### Comandos para ejecutar en modo debug
```bash
# Flavor Desarrollo
flutter run --flavor dev -t lib/dev_main.dart

# Flavor QA
flutter run --flavor qa -t lib/qa_main.dart

# Flavor Producción
flutter run --flavor prod -t lib/prod_main.dart
```

---

## 🔐 Build y Firma

### Generar APK firmado para cada flavor
```bash
flutter build apk --flavor dev -t lib/dev_main.dart --release
flutter build apk --flavor qa -t lib/qa_main.dart --release
flutter build apk --flavor prod -t lib/prod_main.dart --release
```

### Generar App Bundle (para Play Store)
```bash
flutter build appbundle --flavor dev -t lib/dev_main.dart --release
flutter build appbundle --flavor qa -t lib/qa_main.dart --release
flutter build appbundle --flavor prod -t lib/prod_main.dart --release
```

### Archivo de firma
- **Keystore:** `keystore.jks`  
- **Alias:** `osmany`  

> ⚠️ Las contraseñas y claves no se incluyen por motivos de seguridad.  

---

## 📦 Entrega

Incluye los siguientes elementos:
- Carpeta del proyecto (`lib/`, `android/`, `ios/`)  
- APK generado y firmado  
- Este archivo `README.md` explicando:  
  - Qué flavors se configuraron  
  - Qué APIs se usaron  
  - Cómo se generó el APK firmado  
