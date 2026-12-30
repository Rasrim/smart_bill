import 'package:material_ui/material_ui.dart';
import 'package:smart_bill/theme/app_theme.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.light = false, this.compact = false});

  final bool light;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final iconSize = compact ? 24.0 : 30.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: compact ? 42 : 50,
          height: compact ? 42 : 50,
          decoration: BoxDecoration(
            color: light
                ? Colors.white.withValues(alpha: 0.14)
                : AppTheme.brand,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.receipt_long_rounded,
            color: Colors.white,
            size: iconSize,
          ),
        ),
        const SizedBox(width: 11),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Smart',
                style: TextStyle(color: light ? Colors.white : AppTheme.ink),
              ),
              const TextSpan(
                text: 'Bill',
                style: TextStyle(color: Color(0xFF12A889)),
              ),
            ],
          ),
          style: TextStyle(
            fontSize: compact ? 23 : 27,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.1,
          ),
        ),
      ],
    );
  }
}
