# Zera'sFood

App móvil en **Flutter** para registrar y analizar los ingresos y gastos de un restaurante de comidas rápidas que abre los fines de semana y los festivos. Funciona **sin conexión** con SQLite y sincroniza con **Firebase** cuando hay internet.

## Funcionalidades

- **Cuentas de usuario:** registro, inicio de sesión y cambio de contraseña con Firebase Authentication.
- **Ingresos:** monto, cantidad, medio de pago (efectivo o Nequi), categoría y fecha.
- **Gastos:** insumos, servicios y otros, con categoría y descripción.
- **Categorías propias** de ingreso y de gasto.
- **Dashboard** con el balance total y las tarjetas de ingresos y gastos.
- **Reportes mensuales:** totales por medio de pago, producto más vendido y resumen de ingresos contra gastos.
- **Ajustes** de la app y pantalla de ayuda.
- **Sincronización bidireccional SQLite ↔ Firestore:** se trabaja sin conexión y los datos se suben y se bajan cuando hay red.

## Arquitectura

Arquitectura limpia, con cada funcionalidad separada en tres capas:

```
lib/
├─ main.dart                    # Arranque, Firebase, rutas
├─ injection_container.dart     # Inyección de dependencias (get_it)
├─ db/database.dart             # Esquema SQLite (usuarios, categorías, ingresos, gastos, configuración)
└─ features/
   ├─ auth/
   │  ├─ domain/                # Entidades, contratos de repositorio y casos de uso
   │  │  ├─ entities/
   │  │  ├─ repositories/
   │  │  └─ usecases/           # login_user, register_user, change_password, logout_user
   │  ├─ data/                  # Implementación del repositorio (SQLite + Firebase Auth)
   │  └─ presentation/          # Controladores (Provider) y pantallas
   ├─ ingreso/  gasto/  categoria/
   ├─ dashboard/  stats/  transaction/
   ├─ settings/  account/
   └─ sincronizacion/           # FirestoreSincronizador (subir / descargar)
```

- **domain** no depende de Flutter ni de la base de datos: solo reglas y contratos.
- **data** implementa esos contratos con SQLite (`sqflite`) y Firestore.
- **presentation** usa `Provider`/`ChangeNotifier` para el estado de la interfaz.
- Las dependencias se registran una sola vez en `injection_container.dart` con `get_it`.

## Tecnologías

| Área | Herramienta |
|---|---|
| UI | Flutter 3 · Material 3 |
| Estado | Provider |
| Inyección de dependencias | get_it |
| Base de datos local | sqflite |
| Nube | Firebase Auth · Cloud Firestore |
| Formatos | intl (fechas y moneda en español) |

## Cómo ejecutarla

Requisitos: Flutter 3.7 o superior y un emulador o dispositivo.

```bash
git clone https://github.com/Zeraa10/ZerasFood.git
cd ZerasFood
flutter pub get
flutter run
```

> El repositorio incluye la configuración pública del proyecto de Firebase (`firebase_options.dart`, `google-services.json`). Para usar tu propio proyecto, ejecuta `flutterfire configure`.

## Pruebas

```bash
flutter test
```

Las pruebas comprueban que ingresos, gastos y categorías se guarden y se lean de vuelta sin perder datos, que es la base de la sincronización entre SQLite y Firestore.

## Contexto

Proyecto de formación (SENA). Nació de un negocio real: un restaurante familiar de comidas rápidas que necesitaba saber cuánto ganaba cada fin de semana sin depender de cuadernos ni de hojas de cálculo.
