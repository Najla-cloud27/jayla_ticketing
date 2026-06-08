import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/core/extensions/string_ext.dart';
import 'package:jayla_ticketing/data/model/response/category_response_model.dart';
import 'package:jayla_ticketing/data/model/response/product_response_model.dart';
import 'package:jayla_ticketing/presentation/home/bloc/kategori/kategori_bloc.dart';
import 'package:jayla_ticketing/presentation/home/bloc/product/product_bloc.dart';

class AddTicketDialog extends StatefulWidget {
  const AddTicketDialog({super.key});

  @override
  State<AddTicketDialog> createState() => _AddTicketDialogState();
}

class _AddTicketDialogState extends State<AddTicketDialog> {
  final criterias = ['single', 'grup'];

  late final TextEditingController nameController;
  late final TextEditingController priceController;
  late final ValueNotifier<Category?> categoryNotifier;
  late final ValueNotifier<String> criteriaNotifier;
  int parseCurrency(String text) =>
      int.tryParse(text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  @override
  void initState() {
    nameController = TextEditingController();
    priceController = TextEditingController();
    categoryNotifier = ValueNotifier<Category?>(null);
    criteriaNotifier = ValueNotifier<String>('single');

    context.read<KategoriBloc>().add(KategoriEvent.fetch());
    priceController.text = parseCurrency(priceController.text).currencyFormatRp;
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    categoryNotifier.dispose();
    criteriaNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SingleChildScrollView(
        child: Column(
          children: [
            SpaceHeight(8),
            CustomTextField(
              controller: nameController,
              label: 'Nama Tiket',
            ),
            SpaceHeight(8),
            CustomTextField(
              controller: priceController,
              label: 'Harga Tiket',
              keyboardType: TextInputType.number,
              onChanged: (value) {
                final parsedValue = parseCurrency(value).currencyFormatRp;
                priceController.value = TextEditingValue(
                  text: parsedValue,
                  selection:
                      TextSelection.collapsed(offset: parsedValue.length),
                );
              },
            ),
            SpaceHeight(8),
            BlocBuilder<KategoriBloc, KategoriState>(
              builder: (context, state) {
                return state.maybeWhen(orElse: () {
                  return SizedBox();
                }, success: (categories) {
                  final categoryName = categories
                      .map((category) => category.name)
                      .whereType<String>()
                      .toList();
                  return ValueListenableBuilder(
                    valueListenable: categoryNotifier,
                    builder: (context, value, _) => CustomDropdown(
                      value: value?.name,
                      items: categoryName,
                      label: 'Kategori Tiket',
                      onChanged: (value) {
                        final selectedCategory = categories.firstWhere(
                          (category) => category.name == value,
                        );
                        categoryNotifier.value = selectedCategory;
                      },
                    ),
                  );
                });
              },
            ),
            SpaceHeight(8),
            ValueListenableBuilder(
              valueListenable: criteriaNotifier,
              builder: (context, value, _) => CustomDropdown(
                value: value,
                items: criterias,
                label: 'Kriteria Tiket',
                onChanged: (value) => criteriaNotifier.value = value!,
              ),
            ),
            SpaceHeight(40),
            Row(
              children: [
                Flexible(
                  child: Button.filled(
                    onPressed: () => context.pop(),
                    label: 'Batalkan',
                    borderRadius: 12,
                    color: AppColors.buttonCancel,
                    textColor: AppColors.grey,
                  ),
                ),
                SpaceWidth(12),
                Flexible(
                  child: BlocConsumer<ProductBloc, ProductState>(
                    listener: (context, state) {
                      state.maybeWhen(
                          orElse: () {},
                          success: (product) {
                            context.pop();
                          });
                    },
                    builder: (context, state) {
                      return state.maybeWhen(
                          loading: () => Center(
                                child: CircularProgressIndicator(),
                              ),
                          orElse: () {
                            return Button.filled(
                              onPressed: () {
                                final selectedCategory = categoryNotifier.value;
                                final categoryId = selectedCategory?.id;
                                final Product product = Product(
                                  name: nameController.text,
                                  price: priceController.text.toIntegerFromText,
                                  stock: 100,
                                  categoryId: categoryId,
                                  criteria: criteriaNotifier.value.toLowerCase()
                                );
                                context.read<ProductBloc>().add(ProductEvent.createTicket(product));
                              },
                              label: 'Simpan',
                              borderRadius: 12,
                            );
                          });
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
