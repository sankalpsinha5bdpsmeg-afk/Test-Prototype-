import 'package:material_ui/material_ui.dart';

/// Wrap any scrollable (ListView, GridView, CustomScrollView,
/// SingleChildScrollView) to get the WhatsApp/Discord-style
/// parabolic stretch when pulling past the edge.
class ParabolicStretch extends StatelessWidget {
  const ParabolicStretch({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return StretchingOverscrollIndicator(
      axisDirection: AxisDirection.down,
      child: child,
    );
  }
}
