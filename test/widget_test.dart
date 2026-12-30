import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_bill/pages/dashboard_pages.dart';
import 'package:smart_bill/state/dashboard_bloc.dart';
import 'package:smart_bill/theme/app_theme.dart';

void main() {
  test('app theme applies the registered Google Sans family', () {
    expect(AppTheme.light.textTheme.bodyMedium?.fontFamily, 'GoogleSans');
  });

  testWidgets('dashboard tabs work and More hides appearance controls', (
    tester,
  ) async {
    final bloc = DashboardBloc();
    await tester.pumpWidget(
      BlocProvider.value(
        value: bloc,
        child: const MaterialApp(home: DashboardPage()),
      ),
    );

    expect(find.text('Hello, Admin'), findsOneWidget);
    expect(find.text('Rs. 48,250'), findsOneWidget);
    await tester.tap(find.text('Products'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Low stock alert'), findsOneWidget);

    await tester.tap(find.text('Customers'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Ramesh Hardware'), findsOneWidget);

    await tester.tap(find.text('Suppliers'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Himalayan Building Supply'), findsOneWidget);

    await tester.tap(find.text('More'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Settings and shop details'), findsOneWidget);
    expect(find.text('APPEARANCE'), findsNothing);
    expect(find.text('Color theme'), findsNothing);
    expect(find.text('Demo Hardware Store'), findsOneWidget);
  });
}
