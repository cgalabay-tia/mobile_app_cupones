# Consulta de Cupones

Aplicación Flutter interna de **GDN TECH** para consultar, activar e inactivar cupones desde iOS o Android. Consume directamente la API corporativa; no incluye FastAPI, proxy ni backend.

## Funcionalidades

- Consulta con resultado tolerante a campos ausentes y JSON expandible.
- Activación/inactivación con motivo obligatorio de al menos 3 caracteres.
- Estados de carga, bloqueo de doble envío y errores claros de API/VPN.
- Últimas 10 consultas (deduplicadas) y últimas 20 acciones en el dispositivo.
- Reconsulta desde el historial y actualización automática tras cada acción.
- Diseño adaptable inspirado en la aplicación web TIA.

## Requisitos y configuración

Instala Flutter, Xcode (iOS), Android Studio (Android), conecta la VPN corporativa y consigue una API key válida. Luego edita `lib/core/config/app_config.dart` y reemplaza exclusivamente:

```dart
static const String apiKey = '<PEGAR_API_KEY_REAL_AQUI>';
```

No confirmes ni subas la clave real. Está hardcodeada por decisión operativa interna; para producción se recomienda un backend/proxy o gestión segura de secretos.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Cupón de prueba: `9999127000000012`.

## iOS

En simulador, `flutter run`; la conectividad depende de la VPN de la Mac. Para iPhone físico, abre `ios/Runner.xcworkspace` en Xcode si necesitas elegir Team/firma, conecta la VPN en el iPhone y ejecuta desde Flutter o Xcode. `Info.plist` contiene una excepción ATS para HTTP hacia `132.142.160.202` y la descripción de red local.

Si la excepción por IP no funciona en una versión concreta de iOS, solo para pruebas internas puede evaluarse `NSAllowsArbitraryLoads=true`; es menos seguro y no está habilitado por defecto.

## Android

En emulador o dispositivo, ejecuta `flutter run`. En un equipo físico activa el modo desarrollador y conecta primero la VPN. El manifest incluye `INTERNET`; `network_security_config.xml` permite HTTP solo al host interno (además de `usesCleartextTraffic`).

## Red y solución de problemas

- No conecta: revisa VPN, red corporativa, IP `132.142.160.202`, puerto `5001` y API key.
- 401: la API key no es válida o no está autorizada.
- Timeout: revisa el acceso a la red corporativa.
- HTTP bloqueado en iOS: revisa ATS en `ios/Runner/Info.plist`.
- HTTP bloqueado en Android: revisa cleartext y `network_security_config.xml`.
- El iPhone/Android físico necesita su propia VPN conectada; no hereda la VPN del computador.

## Arquitectura

`UI -> Repository -> API Client`

La estructura detallada está en `docs/PROJECT_STRUCTURE.md`. Los identificadores Android e iOS son `com.gdn.tech.appcupones`.
