import 'package:material_ui/material_ui.dart';

class DemoDirectoryPage extends StatelessWidget {
  const DemoDirectoryPage({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.entries,
    super.key,
  });

  final String title;
  final String subtitle;
  final String searchHint;
  final List<(String, String, String, IconData)> entries;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            decoration: InputDecoration(
              hintText: searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 18),
          ...entries.map(
            (entry) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              color: theme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(entry.$4, color: theme.colorScheme.primary),
                ),
                title: Text(
                  entry.$1,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${entry.$2} · ${entry.$3}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
