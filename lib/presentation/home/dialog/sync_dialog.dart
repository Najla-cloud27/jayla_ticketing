import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:jayla_ticketing/core/constants/colors.dart';

class SyncDataDialog extends StatelessWidget {
  const SyncDataDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SpaceHeight(40),
          SpinKitDualRing(
            color: AppColors.primary,
            size: 80,),
            SpaceHeight(16),
            Text(
              'Synchronizing Data...',
              style: TextStyle(
                
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            )
        ],
      ),
    );
  }
}