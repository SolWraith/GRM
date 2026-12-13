import 'package:flutter/material.dart';

import '../models/currency_data.dart';

class CurrencySection extends StatelessWidget {
  const CurrencySection({
    super.key,
  });

  Widget currencyRow(
    String label,
    int value,
  ) {
    final weight =
        (value * 0.01).toStringAsFixed(2);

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
          Expanded(
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                value.toString(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 1,
            height: 24,
            color: Colors.grey,
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 80,
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                '$weight kg',
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currency = CurrencyData();

    return Column(
      children: [
        currencyRow(
          'PP',
          currency.pp,
        ),
        currencyRow(
          'GP',
          currency.gp,
        ),
        currencyRow(
          'SP',
          currency.sp,
        ),
        currencyRow(
          'CP',
          currency.cp,
        ),
        const Divider(),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Total GP Value',
              ),
            ),
            Text(
              currency.totalGpValue
                  .toStringAsFixed(2),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Total Weight (kg)',
              ),
            ),
            Text(
              currency.totalWeight
                  .toStringAsFixed(2),
            ),
          ],
        ),
      ],
    );
  }
}