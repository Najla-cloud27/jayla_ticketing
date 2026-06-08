import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:jayla_ticketing/core/constants/colors.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/presentation/home/bloc/product/product_bloc.dart';

class DeleteTicketDialog extends StatelessWidget {
  final int id;
  const DeleteTicketDialog({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Hapus Data Tiket',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SpaceHeight(12),
          Text(
            'Apakah anda yakin untuk menghapus data tiket ini?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.black.withOpacity(0.5),
            ),
          ),
          SpaceHeight(20),
          Row(
            children: [
              Flexible(
                child: Button.filled(
                  onPressed: () => context.pop(),
                  label: 'Batalkan',
                  borderRadius: 8,
                  color: AppColors.buttonCancel,
                  textColor: AppColors.grey,
                  height: 44,
                  fontSize: 14,
                ),
              ),
              SpaceWidth(12),
              Flexible(
                child: Button.filled(
                  onPressed: () {
                    context.read<ProductBloc>().add(ProductEvent.deleteTicket(id));
                    context.pop();
                  }, 
                  label: 'Hapus',
                  borderRadius: 8,
                  height: 44,
                  fontSize: 14,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
