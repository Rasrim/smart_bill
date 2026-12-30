import 'package:material_ui/material_ui.dart';
import 'package:smart_bill/widgets/demo_directory_page.dart';

class SuppliersPage extends StatelessWidget {
  const SuppliersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoDirectoryPage(
      title: 'Suppliers',
      subtitle: 'Your shop suppliers',
      searchHint: 'Search suppliers',
      entries: [
        (
          'Himalayan Building Supply',
          'Building materials',
          'Contact · 01-555-0142',
          Icons.local_shipping_outlined,
        ),
        (
          'Everest Hardware Traders',
          'Tools and hardware',
          'Contact · 01-555-0188',
          Icons.local_shipping_outlined,
        ),
        (
          'Kathmandu Paint House',
          'Paint and finishing',
          'Contact · 01-555-0126',
          Icons.local_shipping_outlined,
        ),
        (
          'Valley Pipe & Fittings',
          'Pipes and plumbing',
          'Contact · 01-555-0194',
          Icons.local_shipping_outlined,
        ),
      ],
    );
  }
}
