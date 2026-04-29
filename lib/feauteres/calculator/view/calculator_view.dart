import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  final _amountCtrl = TextEditingController();
  final _percentCtrl = TextEditingController();
  final _durationCtrl = TextEditingController();

  String _durationUnit = 'Ай';
  final List<String> _units = ['Ай', 'Жыл'];

  // placeholder results
  int monthlyPayment = 0;
  int totalPayment = 0;
  int overPayment = 0;

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.greenBg,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _percentCtrl.dispose();
    _durationCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор'),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        leading:
            router.canPop() ? AutoLeadingButton(color: Colors.black) : null,
        automaticallyImplyLeading: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1) Loan amount
            _buildSectionTitle('Насыянын суммасы'),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomTextField(
                controller: _amountCtrl,
                keyBoardType: TextInputType.number,
                hint: '0 с',
              ),
            ),

            const SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    'Насыянын проценти',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.greenBg,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Аннуитетный',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomTextField(
                controller: _percentCtrl,
                hint: '18 %',
              ),
            ),

            // 3) Duration + unit dropdown
            _buildSectionTitle('Насыянын убактысы'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // numeric input
                  Expanded(
                    child: CustomTextField(
                      controller: _durationCtrl,
                      keyBoardType: TextInputType.number,
                      hint: '6',
                    ),
                  ),
                  const SizedBox(width: 5),
                  // unit dropdown
                  Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.bgBlack,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _durationUnit,
                        items: _units
                            .map((u) =>
                                DropdownMenuItem(value: u, child: Text(u)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setState(() {
                              _durationUnit = v;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 4) Results
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _ResultRow(
                    label: 'Бир айдын суммасы',
                    amount: '$monthlyPayment с',
                  ),
                  const Divider(height: 24),
                  _ResultRow(
                    label: 'Бериле турчу бардык сумма',
                    amount: '$totalPayment с',
                  ),
                  const Divider(height: 24),
                  _ResultRow(
                    label: 'Ашықча төлөм',
                    amount: '$overPayment с',
                  ),
                ],
              ),
            ),

            // 5) Footer logo
            Padding(
              padding: const EdgeInsets.only(top: 24, right: 16),
              child: Align(
                alignment: Alignment.centerRight,
                child: Image.asset(
                  'assets/icons/png/login.png',
                  height: 40,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 6) Calculate button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                title: 'Санап берүү',
                onPressed: () {
                  final amount = int.tryParse(_amountCtrl.text) ?? 0;
                  final percent = double.tryParse(_percentCtrl.text) ?? 0.0;
                  final duration = int.tryParse(_durationCtrl.text) ?? 0;

                  if (amount == 0 || percent == 0.0 || duration == 0) return;

                  // Переводим длительность в месяцы
                  final months =
                      _durationUnit == 'Жыл' ? duration * 12 : duration;

                  // Месячная процентная ставка
                  final monthlyRate = percent / 12 / 100;

                  // Формула аннуитетного платежа
                  final annuityFactor =
                      (monthlyRate * (pow(1 + monthlyRate, months))) /
                          (pow(1 + monthlyRate, months) - 1);
                  final monthly = (amount * annuityFactor).round();
                  final total = monthly * months;
                  final over = total - amount;

                  setState(() {
                    monthlyPayment = monthly;
                    totalPayment = total;
                    overPayment = over;
                  });
                },
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String amount;
  const _ResultRow({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Spacer(),
          ],
        ),
        Row(
          children: [
            const Spacer(),
            Text(
              amount,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
