import 'package:material_ui/material_ui.dart';
import 'package:smart_bill/app.dart';
import 'package:smart_bill/di/service_locator.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}
