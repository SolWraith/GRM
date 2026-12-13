import 'package:flutter/material.dart';

class CurrencySection extends StatelessWidget {
  const CurrencySection({
    super.key,
  });

  Widget currencyRow(
    String label,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(label),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text('0'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        currencyRow('PP'),
        currencyRow('GP'),
        currencyRow('SP'),
        currencyRow('CP'),
        const Divider(),
        const Row(
          children: [
            Expanded(
              child: Text(
                'Total GP Value',
              ),
            ),
            Text('0'),
          ],
        ),
      ],
    );
  }
}