import 'package:material_ui/material_ui.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String price;

  const ProductCard({super.key, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 96, height: 96), // fixed image slot
        const SizedBox(width: 12), // spacing, const
        Expanded(
          // takes the leftover width
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(name),
              const SizedBox(height: 4),
              Text(price),
            ],
          ),
        ),
      ],
    );
  }
}
