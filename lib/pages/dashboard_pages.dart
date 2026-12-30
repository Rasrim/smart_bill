import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_bill/pages/customers_pages.dart';
import 'package:smart_bill/pages/home_pages.dart';
import 'package:smart_bill/pages/more_pages.dart';
import 'package:smart_bill/pages/products_pages.dart';
import 'package:smart_bill/pages/suppliers_pages.dart';
import 'package:smart_bill/state/dashboard_bloc.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.space_dashboard_outlined),
      selectedIcon: Icon(Icons.space_dashboard_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.inventory_2_outlined),
      selectedIcon: Icon(Icons.inventory_2_rounded),
      label: 'Products',
    ),
    NavigationDestination(
      icon: Icon(Icons.groups_outlined),
      selectedIcon: Icon(Icons.groups_rounded),
      label: 'Customers',
    ),
    NavigationDestination(
      icon: Icon(Icons.store_mall_directory_outlined),
      selectedIcon: Icon(Icons.store_mall_directory_rounded),
      label: 'Suppliers',
    ),
    NavigationDestination(
      icon: Icon(Icons.menu_rounded),
      selectedIcon: Icon(Icons.menu_open_rounded),
      label: 'More',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.selectedTab,
            children: const [
              HomePage(),
              ProductsPage(),
              CustomersPage(),
              SuppliersPage(),
              MorePage(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: state.selectedTab,
            destinations: _destinations,
            onDestinationSelected: (index) =>
                context.read<DashboardBloc>().add(DashboardTabSelected(index)),
          ),
        );
      },
    );
  }
}
