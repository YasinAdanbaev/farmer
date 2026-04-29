import 'package:farmer/core/routes/app_router.dart';
import 'package:farmer/feauteres/widgets/custom_button.dart';
import 'package:farmer/feauteres/widgets/custom_drop_down_search.dart';
import 'package:farmer/feauteres/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/breed_model.dart';
import '../blocs/breed/breed_bloc.dart';

class LiveStockAddView extends StatefulWidget {
  const LiveStockAddView({super.key});

  @override
  State<LiveStockAddView> createState() => _LiveStockAddViewState();
}

class _LiveStockAddViewState extends State<LiveStockAddView> {
  String? _selectedBreed;
  String? _selectedAge;
  final _countController = TextEditingController(text: '1');
  List<BreedModel> list = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final List<String> _ages = [
    '1 ай',
    '2 ай',
    '3 ай',
    '4 ай',
    '5 ай',
    '6 ай',
    '7 ай',
    '8 ай',
    '9 ай',
    '10 ай',
    '11 ай',
    '12 ай',
  ];

  List<String> getSuggestions(String query) {
    List<String> matches = <String>[];
    matches.addAll(_ages);

    matches.retainWhere((s) => s.toLowerCase().contains(query.toLowerCase()));
    return matches;
  }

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
            'Малды санын көрсөтүңүз',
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
                  'Уйдун породасы',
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

                // Age
                const Text(
                  'Уйдун айы',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                CustomDropDownSearch(
                  items: _ages,
                  onSelected: (p0) {
                    _selectedAge = p0;
                  },
                ),

                const SizedBox(height: 16),

                // Count
                const Text(
                  'Үйдүн саны',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  controller: _countController,
                  keyBoardType: TextInputType.number,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),

        // Bottom “Кошуу” button
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SizedBox(
              height: 50,
              child: CustomButton(
                title: 'Кошуу',
                verticalPadding: 2,
                onPressed: () {
                  final ind = _ages.indexWhere((e) => e == _selectedAge);
                  final breedInd =
                      list.indexWhere((e) => e.name == _selectedBreed);
                  if (_formKey.currentState!.validate()) {
                    router.maybePop({
                      'selectedBreed': list[breedInd].id,
                      'selectedBreedName': list[breedInd].name,
                      'selectedAge': ind + 1,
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
