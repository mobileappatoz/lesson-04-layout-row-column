import 'package:material_ui/material_ui.dart';

import '../widgets/offer_card.dart';
import '../widgets/product_card.dart';

class LayoutPage extends StatelessWidget {
  const LayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout I')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Product card: Row + Expanded'),
            const SizedBox(height: 8),
            const ProductCard(name: 'Arabic coffee', price: '45 EGP'),
            const SizedBox(height: 24),
            const Text('Four cards on one width: Expanded, no overflow'),
            const SizedBox(height: 8),
            const SizedBox(
              height: 96,
              // flex decides the share of the leftover space (default 1)
              child: Row(
                key: Key('offer-row'),
                children: [
                  Expanded(child: OfferCard(label: 'A')),
                  Expanded(flex: 2, child: OfferCard(label: 'B')),
                  Expanded(child: OfferCard(label: 'C')),
                  Expanded(child: OfferCard(label: 'D')),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Flexible: the child may be smaller than its share'),
            const SizedBox(height: 8),
            const Row(
              children: [
                SizedBox(width: 96),
                Flexible(
                  child: Text(
                    'A very long product name that does not fit in one line',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text('A scrollable inside a Column needs Expanded'),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.circle, size: 8),
                  title: Text('Row ${index + 1}'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
