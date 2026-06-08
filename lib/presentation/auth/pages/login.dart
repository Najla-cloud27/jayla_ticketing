import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayla_ticketing/core/assets/assets.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:jayla_ticketing/core/constants/colors.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/data/datasource/auth_local_datasource.dart';
import 'package:jayla_ticketing/presentation/auth/bloc/login/login_bloc.dart';
import 'package:jayla_ticketing/presentation/home/pages/main_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Scaffold(
        backgroundColor: AppColors.primary,
        body: Stack(children: [
          SizedBox(
              height: 260,
              child: Center(
                child: Assets.images.logoBlue.image(height: 200),
              )),
          Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                  child: ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                      child: ColoredBox(
                          color: Colors.white,
                          child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 28, vertical: 44),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomTextField(
                                    controller: emailController,
                                    label: 'Email Address',
                                  ),
                                  SpaceHeight(36),
                                  CustomTextField(
                                    controller: passwordController,
                                    label: 'Password',
                                    obscureText: true,
                                  ),
                                  SpaceHeight(84),
                                  // Jadi fungsi BlocListener itu buat dengerin perubahan state dari bloc,
                                  // kalo ada perubahan state dia bakal jalanin fungsi yang kita 
                                  //masukin ke listener.
                                  // Biasanya dipakai untuk aksi sekali jalan dan tidak
                                  // handling perubaham UI
                                  // Kayak pindah hlaman,
                                  // Tampilan snackbar, dialog, simpan token ke penyimpanan lokal, dll
                                  BlocListener<LoginBloc, LoginState>(
                                    listener: (context, state) {
                                      state.maybeWhen(
                                          orElse: () {},
                                          success: (jayla) async {
                                            await AuthLocalDatasource()
                                                .saveAuthData(jayla);
                                            context.pushReplacement(MainPage());
                                          },
                                          error: (error) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(
                                              content: Text(error),
                                              backgroundColor: Colors.red,
                                            ));
                                          });
                                    },
                                    child:
                                    // Buat membangun UI berdasarkan state dari bloc
                                    // Jadi kalau state berubah, dia bakal bangun ulang tampilan
                                        BlocBuilder<LoginBloc, LoginState>(
                                      builder: (context, state) {
                                        return state.maybeWhen(
                                          orElse: () {
                                            return Button.filled(
                                            onPressed: () {
                                              context.read<LoginBloc>().add(
                                                LoginEvent.login(
                                                  email: emailController.text, 
                                                  password: passwordController.text)
                                              );
                                            }, label: 'Login');
                                          },
                                          loading: () => Center(
                                            child: CircularProgressIndicator())
                                        );
                                      },
                                    ),
                                  )
                                ],
                              ))))))
        ]));
  }
}
