import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/presentation/home/bloc/checkout/checkout_bloc.dart';
import 'package:jayla_ticketing/presentation/home/bloc/kategori/kategori_bloc.dart';
import 'package:jayla_ticketing/presentation/home/bloc/product/product_bloc.dart';
import 'package:jayla_ticketing/presentation/home/model/product_model.dart';
import 'package:jayla_ticketing/presentation/home/pages/order_detail_page.dart';
import 'package:jayla_ticketing/presentation/home/widget/order_card.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  String searchQuery = '';
  int? selectedCategoryId;

// initState itu sesuatu yang di running sekali saat hlaman dibuka atau dibuat
// jadi kalau kita mau fetch data dari API atau database, kita bisa taruh di initState
  @override
  void initState() {
    context.read<ProductBloc>().add(ProductEvent.getLocalProducts());
    context.read<KategoriBloc>().add(KategoriEvent.fetch());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Penjualan'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                    hintText: 'Search tickets ....',
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.primary,
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ))),
          ),

          // Category Filter
          Container(
              height: 40,
              margin: EdgeInsets.only(bottom: 12),
              child: BlocBuilder<KategoriBloc, KategoriState>(
                  builder: (context, state) {
                return state.maybeWhen(
                  success: (categories) {
                    return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: FilterChip(
                                  selected: selectedCategoryId == null,
                                  selectedColor:
                                      AppColors.primary.withOpacity(0.2),
                                  backgroundColor: Colors.grey[200],
                                  label: Text('All'),
                                  labelStyle: TextStyle(
                                    color: selectedCategoryId == null
                                        ? AppColors.primary
                                        : Colors.black,
                                  ),
                                  onSelected: (bool selected) {
                                    setState(() {
                                      selectedCategoryId = null;
                                    });
                                  }),
                            );
                          }

                          final category = categories[index - 1];
                          return Padding(
                            padding: EdgeInsets.only(right: 8),
                            child: FilterChip(
                              selected: selectedCategoryId == category.id,
                              selectedColor: AppColors.primary.withOpacity(0.2),
                              backgroundColor: Colors.grey[200],
                              label: Text(category.name ?? ''),
                              labelStyle: TextStyle(
                                color: selectedCategoryId == category.id
                                    ? AppColors.primary
                                    : Colors.black,
                              ),
                              onSelected: (bool selected) {
                                setState(() {
                                  selectedCategoryId =
                                      selected ? category.id : null;
                                });
                              },
                            ),
                          );
                        });
                  },
                  orElse: () => SizedBox(),
                );
              })),

          // Product List
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                final products = state
                    .maybeWhen(
                  orElse: () => [],
                  success: (products) => products,
                )
                    .where((product) {
                  bool matchesSearch =
                      product.name.toLowerCase().contains(searchQuery);
                  bool matchesCategory = selectedCategoryId == null ||
                      product.category?.id == selectedCategoryId;
                  return matchesSearch && matchesCategory;
                }).toList();

                if (products.isEmpty) {
                  return Center(
                    child: Text('Tidak ada data tiket yang ditemukan'),
                  );
                }
                return ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    itemBuilder: (context, index) =>
                        OrderCard(itemProduk: products[index]),
                    separatorBuilder: (context, index) => SpaceHeight(12),
                    itemCount: products.length);
              },
            ),
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(24),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Order SUmmary'),
                  BlocBuilder<CheckoutBloc, CheckoutState>(
                    builder: (context, state) {
                      return state.maybeWhen(success: (checkout) {
                        final total = checkout.fold<int>(
                            0,
                            (previousValue, element) =>
                                previousValue +
                                element.product.price! * element.quantity);
                        return Text(
                          total.currencyFormatRp,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        );
                      }, orElse: () => Text('0', style: 
                      TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18
                      ),));
                    },
                  )
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Button.filled(
                  onPressed: () {
                    context.push(OrderDetailPage());
                  },
                  label: 'Process'),
            )
          ],
        ),
      ),
    );
  }
}
