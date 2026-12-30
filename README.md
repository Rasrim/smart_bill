# SmartBill

SmartBill is a Flutter app prototype for hardware-shop billing and inventory
management. The dashboard, products, customers, and suppliers screens use
hardcoded sample data and are not persisted or connected to a backend.

## Architecture

- `flutter_bloc` manages dashboard navigation and app appearance state.
- `get_it` acts as the service locator. `lib/di/service_locator.dart` registers
  the dashboard BLoC as a factory, and `BlocProvider` owns its app-level
  lifecycle.
- `material_ui` supplies Flutter's standalone Material Design widgets.

## Run and test

```sh
flutter pub get
flutter run
flutter test
```

Further reading: [Flutter Bloc](https://pub.dev/packages/flutter_bloc),
[get_it](https://pub.dev/packages/get_it), and
[Flutter Material UI](https://pub.dev/packages/material_ui).
