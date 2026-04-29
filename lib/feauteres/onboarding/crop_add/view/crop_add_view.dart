import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_drop_down_search.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/breed_model.dart';
import '../blocs/breed/breed_bloc.dart';

class CropAddView extends StatefulWidget {
  const CropAddView({super.key});

  @override
  State<CropAddView> createState() => _CropAddViewState();
}

class _CropAddViewState extends State<CropAddView> {
  String? _selectedBreed;
  final _countController = TextEditingController(text: '1');
  List<BreedModel> list = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _countController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text(
            'Өсүмдүктү көрсөтүңүз',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Breed
                const Text(
                  'Өсүмдүктүн аталышын жазыңыз',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                BlocConsumer<BreedBloc, BreedState>(
                  listener: (context, state) {
                    if (state is BreedFetched) {
                      setState(() {
                        list.addAll(state.list);
                      });
                    }
                  },
                  builder: (context, state) {
                    return CustomDropDownSearch(
                      items: state is BreedFetched
                          ? state.list.map((e) => e.name).toList()
                          : [],
                      onSelected: (p0) {
                        _selectedBreed = p0;
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Count
                const Text(
                  'Канча гектар',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  controller: _countController,
                  keyBoardType: TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),

        // Bottom “Кошуу” button
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 50,
            ),
            child: SizedBox(
              height: 50,
              child: CustomButton(
                verticalPadding: 2,
                title: 'Кошуу',
                onPressed: () {
                  final breedInd =
                      list.indexWhere((e) => e.name == _selectedBreed);
                  if (_formKey.currentState!.validate()) {
                    router.maybePop({
                      'selectedBreed': list[breedInd].id,
                      'selectedBreedName': list[breedInd].name,
                      'amount': int.tryParse(_countController.text.trim()),
                    });
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
