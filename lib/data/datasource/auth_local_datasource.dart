// Khusus buat handle sesuatu yang disimpan di penyimpanan lokal hp
// Kayak token, data user atau lainnya. Disini penyimpanan lokal pake
// Shared preferences, tapi bisa juga pake yang lain seperti Hive, Sqflite, dll
// Shared preferences => penyimpanan lokal di hp atau penyimpanan data kecil 
// (token, sesi login )
// sifatnya presisten (data tetap ada walaupun aplikasi ditutup)

import 'package:jayla_ticketing/data/model/response/auth_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatasource {
  // Buat simpan data yang login
  Future<void> saveAuthData(AuthResponseModel data) async {
    // ambil instance dari shared preferences, kayak buka lemari buat nyimpen barang
    final pref = await SharedPreferences.getInstance();
    await pref.setString('auth_data', data.toJson());
  }

  // Remove data yang login
  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('auth_data');
  }

  // Ambil data yang login
  Future<AuthResponseModel> getAuthData() async {
    final pref = await SharedPreferences.getInstance();
    final data = pref.getString('auth_data');
    if(data != null) {
      return AuthResponseModel.fromJson(data);
    } else {
      throw Exception('Data auth tidak ditemukan');
    }
  }

  // cek apakah user udah login atau belum
  Future<bool> isLogin() async {
    final pref = await SharedPreferences.getInstance();
    return pref.containsKey('auth_data');
  }
}