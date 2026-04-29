import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/dialogs/error_popup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../widgets/custom_button.dart';
import '../blocs/static_add_sum/static_add_sum_bloc.dart';

class LivestockAddExpenseView extends StatefulWidget {
  const LivestockAddExpenseView({
    super.key,
    required this.userPetId,
  });

  final int userPetId;

  @override
  State<LivestockAddExpenseView> createState() =>
      _LivestockAddExpenseViewState();
}

class _LivestockAddExpenseViewState extends State<LivestockAddExpenseView> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();

  @override
  void dispose() {
    _priceController.dispose();
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text(
              'Жаңы чыгаша',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              _buildLabel('Сумма'),
              const SizedBox(height: 4),
              customTextField(
                controller: _priceController,
                hintText: '0 c',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Сумма бош болбошу керек';
                  }
                  final parsed = int.tryParse(value.trim());
                  if (parsed == null || parsed <= 0) {
                    return 'Сумма туура эмес';
                  }
                  return null;
                },
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              _buildLabel('Комментарий (Аты)'),
              const SizedBox(height: 4),
              customTextField(
                controller: _nameController,
                hintText: 'Кошумча сөздөр',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Комментарий бош болбошу керек';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              _buildLabel('Саны'),
              const SizedBox(height: 4),
              customTextField(
                controller: _quantityController,
                hintText: '0',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Сан бош болбошу керек';
                  }
                  final parsed = int.tryParse(value.trim());
                  if (parsed == null || parsed <= 0) {
                    return 'Сан туура эмес';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: BlocConsumer<StaticAddSumBloc, StaticAddSumState>(
                    listener: (context, state) {
                  if (state is StaticAddSumFetched) {
                    Navigator.of(context).pop(true);
                  } else if (state is StaticAddSumError) {
                    showErrorPopup(
                      context,
                      message: state.message,
                      onButtonTap: () {},
                    );
                  }
                }, builder: (context, state) {
                  return CustomButton(
                    title: 'Кошуу',
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final price = int.parse(_priceController.text.trim());
                        final name = _nameController.text.trim();
                        final quantity =
                            int.parse(_quantityController.text.trim());

                        context.read<StaticAddSumBloc>().add(
                              StaticAddSumEvent.addExpense(
                                userPetsId: widget.userPetId,
                                recommendationId: -1,
                                price: price,
                                name: name,
                                quantity: quantity,
                              ),
                            );
                      }
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget customTextField({
    required TextEditingController controller,
    required String hintText,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.bgBlack,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.grey.shade500,
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.greenBg,
      ),
    );
  }
}
