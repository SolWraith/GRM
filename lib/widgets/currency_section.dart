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

  final ppController =
      TextEditingController();

  final gpController =
      TextEditingController();

  final spController =
      TextEditingController();

  final cpController =
      TextEditingController();

  void modifyCurrency(
    int? value,
    String type,
    bool add,
  ) {
    if (value == null) {
      return;
    }

    setState(() {
      switch (type) {
        case 'PP':
          currency.pp += add ? value : -value;
          break;

        case 'GP':
          currency.gp += add ? value : -value;
          break;

        case 'SP':
          currency.sp += add ? value : -value;
          break;

        case 'CP':
          currency.cp += add ? value : -value;
          break;
      }
    });
  }

  Widget currencyRow({
    required String label,
    required int amount,
    required double weight,
    required TextEditingController controller,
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

          const SizedBox(width: 8),

          IconButton(
            onPressed: () {
              final value =
                  int.tryParse(
                controller.text,
              );

              modifyCurrency(
                value,
                label,
                false,
              );

              controller.clear();
            },
            icon:
                const Icon(Icons.remove),
          ),

          SizedBox(
            width: 70,
            child: TextField(
              controller: controller,
              keyboardType:
                  TextInputType.number,
              textAlign:
                  TextAlign.center,
            ),
          ),

          IconButton(
            onPressed: () {
              final value =
                  int.tryParse(
                controller.text,
              );

              modifyCurrency(
                value,
                label,
                true,
              );

              controller.clear();
            },
            icon:
                const Icon(Icons.add),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        currencyRow(
          label: 'PP',
          amount: currency.pp,
          weight: currency.ppWeight,
          controller: ppController,
        ),

        currencyRow(
          label: 'GP',
          amount: currency.gp,
          weight: currency.gpWeight,
          controller: gpController,
        ),

        currencyRow(
          label: 'SP',
          amount: currency.sp,
          weight: currency.spWeight,
          controller: spController,
        ),

        currencyRow(
          label: 'CP',
          amount: currency.cp,
          weight: currency.cpWeight,
          controller: cpController,
        ),

        const Divider(),

        Row(
          children: [
            const Expanded(
              child: Text(
                'Tot. GP value',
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
                'Tot. weight',
              ),
            ),
            Text(
              '${currency.totalWeight.toStringAsFixed(2)} kg',
            ),
          ],
        ),
      ],
    );
  }
}