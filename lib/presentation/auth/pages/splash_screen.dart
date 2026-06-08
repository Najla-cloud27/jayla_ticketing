import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/data/datasource/auth_local_datasource.dart';
import 'package:jayla_ticketing/presentation/auth/pages/login.dart';
import 'package:jayla_ticketing/presentation/home/pages/main_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: FutureBuilder(
          // FutureBuilder itu widget yang bisa ngebangun tampilan
          // berdasarkan hasil dari sebuah Future. Jadi dia bakal nungguin Future selesai,
          // terus dia bakal bangun tampilan sesuai dengan hasilnya.
            future: Future.delayed(
                Duration(seconds: 3), () => AuthLocalDatasource().isLogin()),
            builder: (context, snapshot) {
              // snapshot itu hasil dari Future
              // atau laporan hasil dari pengecekan apakah user udah login atau belum
              // Jadi bisa diisi hasil apakah proses nya masih loading atau sudah selesai,
              // datanya seperti apa atau errornya seperti apa
              if (snapshot.connectionState == ConnectionState.done) {
                // snapshot.connectionState itu buat cek status future
                // snapshot.data itu hasil dari future, isinya true atau false
                if (snapshot.data == true) {
                  return MainPage();
                } else {
                  return LoginPage();
                }
              }
              return Stack(
                children: [
                  Column(
                    children: [
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.all(80),
                        child: Center(
                          child: Assets.images.logoBlue.image(height: 200),
                        ),
                      ),
                      Spacer(),
                      Text(
                        'Jayla Ticketing',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                      SpaceHeight(40)
                    ],
                  )
                ],
              );
            }));
  }
}
