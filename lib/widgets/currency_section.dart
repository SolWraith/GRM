import 'package:flutter/material.dart';

import '../models/currency_data.dart';

class CurrencySection extends StatefulWidget {
  const CurrencySection({
    super.key,
  });

  @override
  State<CurrencySection> createState() =>
      _CurrencySectionState();
}

class _CurrencySectionState
    extends State<CurrencySection> {

  final CurrencyData currency =
      CurrencyData();

  final TextEditingController gpController =
      TextEditingController();

  void addToGp() {
    final value =
        int.tryParse(gpController.text);

    if (value == null) {
      return;
    }

    setState(() {
      currency.gp += value;
    });

    gpController.clear();
  }

  Widget simpleRow({
    required String label,
    required int amount,
    required double weight,
  }) {
    final amountColor =
        amount < 0 ? Colors.red : null;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 2,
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
                amount.toString(),
                style: TextStyle(
                  color: amountColor,
                ),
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
            width: 90,
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                '${weight.toStringAsFixed(2)} kg',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget gpRow() {
    final amountColor =
        currency.gp < 0 ? Colors.red : null;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 2,
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 40,
            child: Text('GP'),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                currency.gp.toString(),
                style: TextStyle(
                  color: amountColor,
                ),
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
            width: 90,
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                '${currency.gpWeight.toStringAsFixed(2)} kg',
              ),
            ),
          ),

          const SizedBox(width: 8),

          SizedBox(
            width: 80,
            child: TextField(
              controller: gpController,
              keyboardType:
                  TextInputType.number,
            ),
          ),

          IconButton(
            onPressed: addToGp,
            icon: const Icon(
              Icons.add,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        simpleRow(
          label: 'PP',
          amount: currency.pp,
          weight: currency.ppWeight,
        ),

        gpRow(),

        simpleRow(
          label: 'SP',
          amount: currency.sp,
          weight: currency.spWeight,
        ),

        simpleRow(
          label: 'CP',
          amount: currency.cp,
          weight: currency.cpWeight,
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

        const SizedBox(height: 4),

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