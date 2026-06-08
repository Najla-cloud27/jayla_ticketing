import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayla_ticketing/core/assets/assets.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:jayla_ticketing/core/constants/colors.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/data/model/response/product_response_model.dart';
import 'package:jayla_ticketing/presentation/home/bloc/checkout/checkout_bloc.dart';
import 'package:jayla_ticketing/presentation/home/model/order_item_model.dart';

class OrderCard extends StatefulWidget {
  final Product itemProduk;
  const OrderCard({super.key, required this.itemProduk});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.stroke),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.itemProduk.name ?? 'Gada Nama',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                   context.read<CheckoutBloc>().add(
                        CheckoutEvent.removeCheckout(widget.itemProduk),
                      );
 },
                child: Assets.icons.reduceQuantity.svg(),
              ),
              BlocBuilder<CheckoutBloc, CheckoutState>(
                  builder: (context, state) {
                final quantity = state.maybeWhen(
                  success: (checkout) => checkout
                      .firstWhere(
                        (e) => e.product.id == widget.itemProduk.id,
                        orElse: () =>
                            OrderItem(product: widget.itemProduk, quantity: 0),
                      )
                      .quantity,
                  orElse: () => 0,
                );
                return Text(
                  quantity.toString(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                );
              }),
              InkWell(
                onTap: () {
                  context
                      .read<CheckoutBloc>()
                      .add(CheckoutEvent.addCheckout(widget.itemProduk));
                },
                child: Assets.icons.addQuantity.svg(),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                widget.itemProduk.category?.name ?? 'Ga ada kategoir',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey,
                ),
              ),
            ],
          ),
          SpaceHeight(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.itemProduk.price!.currencyFormatRp,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              BlocBuilder<CheckoutBloc, CheckoutState>(
                  builder: (context, state) {
                return state.maybeWhen(
                  success: (checkout) {
                    final quantity = checkout.firstWhere((e) => e.product.id == widget.itemProduk.id,
                    orElse: () => OrderItem(product: widget.itemProduk, quantity: 0)).quantity;
                    return Text(
                      (widget.itemProduk.price! * quantity).currencyFormatRp,
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                    );
                  },
                  orElse: () => Text(
                    '0',
                    style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                );
              })
            ],
          )
        ],
      ),
    );
  }
}
