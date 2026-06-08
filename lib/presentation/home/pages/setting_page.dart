import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayla_ticketing/core/assets/assets.dart';
import 'package:jayla_ticketing/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:jayla_ticketing/presentation/auth/pages/login.dart';
import 'package:jayla_ticketing/presentation/home/dialog/logout_dialog.dart';
import 'package:jayla_ticketing/presentation/home/dialog/sync_dialog.dart';
import 'package:jayla_ticketing/presentation/home/widget/setting_button.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Setting'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(24),
        crossAxisSpacing: 15,
        mainAxisSpacing: 24,
        children: [
          SettingButton(
              iconPath: Assets.icons.settings.printer.path,
              title: 'Printer',
              subtitle: 'Kelola Printer',
              onPressed: () {}),
          BlocListener<LogoutBloc, LogoutState>(
            listener: (context, state) {
              // Ini buat biar kita ga nulis kondisi di semua state
              state.maybeWhen(
                success: () {
                  Navigator.pushReplacement(context, 
                  MaterialPageRoute(builder: (context) => LoginPage()));
                },
                orElse: () {});
            },
            child: SettingButton(
                iconPath: Assets.icons.settings.logout.path,
                title: 'Logout',
                subtitle: 'Keluar dari akun',
                onPressed: () {
                  showDialog(
                      context: context, builder: (context) => LogoutDialog());
                }),
          ),
          SettingButton(
              iconPath: Assets.icons.settings.syncData.path,
              title: 'Sync Category',
              subtitle: 'Sinkronkan data Kategori',
              onPressed: () {
                showDialog(
                    context: context, builder: (context) => SyncDataDialog());
              }),
          SettingButton(
              iconPath: Assets.icons.settings.syncData.path,
              title: 'Sync Produk',
              subtitle: 'Sinkronkan data Produk',
              onPressed: () {
                showDialog(
                    context: context, builder: (context) => SyncDataDialog());
              }),
          SettingButton(
              iconPath: Assets.icons.settings.syncData.path,
              title: 'Sync Order',
              subtitle: 'Sinkronkan data Order',
              onPressed: () {
                showDialog(
                    context: context, builder: (context) => SyncDataDialog());
              }),
          SettingButton(
              iconPath: Assets.icons.settings.printer.path,
              title: 'Profile',
              subtitle: 'Kelola Profil',
              onPressed: () {}),
        ],
      ),
    );
  }
}
