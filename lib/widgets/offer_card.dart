import 'package:material_ui/material_ui.dart';

/// كارت صغير بيتقسم مع إخواته على العرض المتاح بـ Expanded.
class OfferCard extends StatelessWidget {
  final String label;

  const OfferCard({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: const Color(0xFF2FD3C6),
      alignment: Alignment.center,
      child: Text(label),
    );
  }
}
