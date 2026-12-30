import 'package:material_ui/material_ui.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  static const _products = [
    ('PVC Pipe · ½ inch', 'Hardware', '4 left', Icons.water_outlined),
    ('Cement · OPC 43', 'Building materials', '6 bags', Icons.foundation),
    ('Wall putty · 20 kg', 'Paint & finishing', '3 left', Icons.format_paint),
    ('GI Wire · 10 gauge', 'Hardware', '5 rolls', Icons.cable_rounded),
    ('Primer · 4 L', 'Paint & finishing', '7 cans', Icons.palette_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Products',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Product creation is coming soon.'),
                    behavior: SnackBarBehavior.floating,
                  ),
                ),
                tooltip: 'Add product',
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            '245 products · 7 need a restock',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          const TextField(
            decoration: InputDecoration(
              hintText: 'Search products',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1D7),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Color(0xFFB87918)),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Low stock alert',
                    style: TextStyle(
                      color: Color(0xFF6D4B18),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '7 items',
                  style: TextStyle(
                    color: Color(0xFF6D4B18),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._products.map(
            (product) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 9),
              color: theme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(product.$4, color: theme.colorScheme.primary),
                ),
                title: Text(
                  product.$1,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(product.$2),
                trailing: Text(
                  product.$3,
                  style: const TextStyle(
                    color: Color(0xFFB87918),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
