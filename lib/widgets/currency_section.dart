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
        amount < 0 ? Colors.red : const Color(0xFF400000);

    const weightStyle = TextStyle(
      fontSize: 11,
      color: Color(0xFF400000),
    );

    return SizedBox(
      height: 40,
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF400000),
              ),
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                amount.toString(),
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: amountColor,
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          SizedBox(
            width: 70,
            child: Align(
              alignment:
                  Alignment.centerRight,
              child: Text(
                '${weight.toStringAsFixed(2)} kg',
                style: weightStyle,
              ),
            ),
          ),

          const SizedBox(width: 2),

          SizedBox(
            width: 22,
            height: 22,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
              ),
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
              child: const FittedBox(
                child: Text('-'),
              ),
            ),
          ),

          const SizedBox(width: 2),

          SizedBox(
            width: 63,
            child: TextField(
              controller: controller,
              keyboardType:
                  TextInputType.number,
              textAlign:
                  TextAlign.center,
              decoration:
                  InputDecoration(
                hintText: '0',
                hintStyle: const TextStyle(
                  color: Color(0xB3400000),
                ),
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 6,
                ),
                enabledBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(6),
                  borderSide:
                      const BorderSide(
                    color: Color(
                      0xFF400000,
                    ),
                    width: 1,
                  ),
                ),
                focusedBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(6),
                  borderSide:
                      const BorderSide(
                    color: Color(
                      0xFF400000,
                    ),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 2),

          SizedBox(
            width: 22,
            height: 22,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
              ),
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
              child: const FittedBox(
                child: Text('+'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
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
                const Divider(
                  color: Color(0xFF400000),
                ),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Tot. GP value',
                        style: TextStyle(
                          color:
                              Color(0xFF400000),
                        ),
                      ),
                    ),
                    Text(
                      currency.totalGpValue
                          .toStringAsFixed(2),
                      style: const TextStyle(
                        color:
                            Color(0xFF400000),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Tot. weight',
                        style: TextStyle(
                          fontSize: 11,
                          color:
                              Color(0xFF400000),
                        ),
                      ),
                    ),
                    Text(
                      '${currency.totalWeight.toStringAsFixed(2)} kg',
                      style: const TextStyle(
                        fontSize: 11,
                        color:
                            Color(0xFF400000),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}