import 'package:flutter/material.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:jayla_ticketing/core/constants/colors.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/data/datasource/auth_local_datasource.dart';
import 'package:jayla_ticketing/presentation/auth/pages/login.dart';
import 'package:jayla_ticketing/presentation/auth/pages/splash_screen.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Logout',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SpaceHeight(20),
          Text(
            'Apakah anda yakin untuk Logout dari aplikasi?',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 16, color: AppColors.black.withOpacity(0.5)),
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
                  onPressed: () async {
                    context.pop();
                    await AuthLocalDatasource().removeAuthData();
                    context.pushReplacement( SplashScreen());
                  },
                  label: 'Logout',
                  borderRadius: 8,
                  height: 44,
                  fontSize: 14,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
