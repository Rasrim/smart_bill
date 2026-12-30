import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class DashboardEvent {
  const DashboardEvent();
}

class DashboardTabSelected extends DashboardEvent {
  const DashboardTabSelected(this.index);

  final int index;
}

class DashboardThemeChanged extends DashboardEvent {
  const DashboardThemeChanged(this.themeMode);

  final ThemeMode themeMode;
}

class DashboardTextSizeChanged extends DashboardEvent {
  const DashboardTextSizeChanged(this.largeText);

  final bool largeText;
}

@immutable
class DashboardState {
  const DashboardState({
    this.selectedTab = 0,
    this.themeMode = ThemeMode.light,
    this.largeText = false,
  });

  final int selectedTab;
  final ThemeMode themeMode;
  final bool largeText;

  DashboardState copyWith({
    int? selectedTab,
    ThemeMode? themeMode,
    bool? largeText,
  }) {
    return DashboardState(
      selectedTab: selectedTab ?? this.selectedTab,
      themeMode: themeMode ?? this.themeMode,
      largeText: largeText ?? this.largeText,
    );
  }
}

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(const DashboardState()) {
    on<DashboardTabSelected>((event, emit) {
      if (event.index >= 0 && event.index < 5) {
        emit(state.copyWith(selectedTab: event.index));
      }
    });
    on<DashboardThemeChanged>(
      (event, emit) => emit(state.copyWith(themeMode: event.themeMode)),
    );
    on<DashboardTextSizeChanged>(
      (event, emit) => emit(state.copyWith(largeText: event.largeText)),
    );
  }
}
