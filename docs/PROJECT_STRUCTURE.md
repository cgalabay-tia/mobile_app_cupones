# Estructura del proyecto

La aplicación mantiene el flujo `UI -> Repository -> API Client` y evita capas innecesarias.

- `lib/core/config`: URL, API key, timeout y cupón de prueba centralizados.
- `lib/core/network`: cliente HTTP directo y excepciones con mensajes operativos.
- `lib/core/storage`: historial de consultas y auditoría mediante `shared_preferences`.
- `lib/core/theme`: colores, tarjetas, inputs y botones comunes.
- `lib/features/coupons/data`: repositorio que traduce JSON de red a modelos de UI.
- `lib/features/coupons/models`: respuesta tolerante del cupón y registro de acción local.
- `lib/features/coupons/presentation/screens`: estado y coordinación de la pantalla principal.
- `lib/features/coupons/presentation/widgets`: búsqueda, resultado, badges, modal, JSON, historial y auditoría.
- `test`: pruebas del mapeo y de los límites/deduplicación del almacenamiento.

La pantalla usa `setState`, suficiente para el tamaño y el flujo lineal de esta herramienta interna.
