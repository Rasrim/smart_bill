import 'package:get_it/get_it.dart';
import 'package:smart_bill/state/dashboard_bloc.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerFactory<DashboardBloc>(DashboardBloc.new);
}
