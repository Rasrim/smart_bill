import 'package:material_ui/material_ui.dart';
import 'package:smart_bill/widgets/demo_directory_page.dart';

class CustomersPage extends StatelessWidget {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoDirectoryPage(
      title: 'Customers',
      subtitle: 'Your customer list',
      searchHint: 'Search customers',
      entries: [
        (
          'Ramesh Hardware',
          'Regular customer',
          'Last purchase · Rs. 3,250',
          Icons.person_outline_rounded,
        ),
        (
          'Sita Construction',
          'Business customer',
          'Last purchase · Rs. 8,000',
          Icons.person_outline_rounded,
        ),
        (
          'Milan Builders',
          'Business customer',
          'Last purchase · Rs. 12,600',
          Icons.person_outline_rounded,
        ),
        (
          'Karki Traders',
          'Regular customer',
          'Last purchase · Rs. 2,450',
          Icons.person_outline_rounded,
        ),
      ],
    );
  }
}
