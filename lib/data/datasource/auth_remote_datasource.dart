import 'package:dartz/dartz.dart';
import 'package:jayla_ticketing/core/constants/variable.dart';
import 'package:jayla_ticketing/data/datasource/auth_local_datasource.dart';
import 'package:jayla_ticketing/data/model/request/login_request_model.dart';
import 'package:jayla_ticketing/data/model/response/auth_response_model.dart';
import 'package:http/http.dart' as http;

class AuthRemoteDatasource {

  Future<Either<String, AuthResponseModel>> login(
    LoginRequestModel dataLogin) async {
      final response = await http.post(
        Uri.parse('${Variable.baseUrl}/api/login'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
        body: dataLogin.toJson(),
      );

      if(response.statusCode == 200) {
        return Right(AuthResponseModel.fromJson(response.body));
      } else {
        return Left(response.body);
      }
    }

    // untuk logout
    Future<Either<String, String>> logout() async {
      final authData = await AuthLocalDatasource().getAuthData();
      final response = await http.post(
        Uri.parse('${Variable.baseUrl}/api/logout'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${authData.token}',
        },
      );

      if(response.statusCode == 200) {
        return Right('Logout berhasil');
      } else {
        return Left(response.body);
      }
    }
}