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

  Widget operationButton({
    required bool add,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 22,
      height: 22,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              add ? Colors.green : Colors.red,
          foregroundColor: Colors.white,
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
        ),
        onPressed: onPressed,
        child: FittedBox(
          child: Text(
            add ? '+' : '-',
          ),
        ),
      ),
    );
  }

  Widget amountColumn({
    required String label,
    required int amount,
  }) {
    return SizedBox(
      height: 42,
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
                style: TextStyle(
                  color: amount < 0
                      ? Colors.red
                      : const Color(
                          0xFF400000,
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget weightColumn(
    double weight,
  ) {
    return SizedBox(
      height: 42,
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          '${weight.toStringAsFixed(2)} kg',
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF400000),
          ),
        ),
      ),
    );
  }

  Widget controlsColumn({
    required String label,
    required TextEditingController controller,
  }) {
    return SizedBox(
      height: 42,
      child: Row(
        children: [
          operationButton(
            add: false,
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
                hintStyle:
                    const TextStyle(
                  color:
                      Color(0x80400000),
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
                      BorderRadius.circular(
                    6,
                  ),
                  borderSide:
                      const BorderSide(
                    color: Color(
                      0xFF400000,
                    ),
                  ),
                ),
                focusedBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    6,
                  ),
                  borderSide:
                      const BorderSide(
                    color: Color(
                      0xFF400000,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 2),

          operationButton(
            add: true,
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
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 42,
                child: Column(
                  children: [
                    amountColumn(
                      label: 'PP',
                      amount: currency.pp,
                    ),
                    amountColumn(
                      label: 'GP',
                      amount: currency.gp,
                    ),
                    amountColumn(
                      label: 'SP',
                      amount: currency.sp,
                    ),
                    amountColumn(
                      label: 'CP',
                      amount: currency.cp,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 6),

              Container(
                width: 1,
                color: const Color(
                  0xFF400000,
                ),
              ),

              const SizedBox(width: 6),

              SizedBox(
                width: 82,
                child: Column(
                  children: [
                    weightColumn(
                      currency.ppWeight,
                    ),
                    weightColumn(
                      currency.gpWeight,
                    ),
                    weightColumn(
                      currency.spWeight,
                    ),
                    weightColumn(
                      currency.cpWeight,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                flex: 35,
                child: Column(
                  children: [
                    controlsColumn(
                      label: 'PP',
                      controller:
                          ppController,
                    ),
                    controlsColumn(
                      label: 'GP',
                      controller:
                          gpController,
                    ),
                    controlsColumn(
                      label: 'SP',
                      controller:
                          spController,
                    ),
                    controlsColumn(
                      label: 'CP',
                      controller:
                          cpController,
                    ),
                  ],
                ),
              ),
            ],
          ),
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
    );
  }
}