import 'package:dartz/dartz.dart';
import 'package:jayla_ticketing/core/constants/variable.dart';
import 'package:jayla_ticketing/data/datasource/auth_local_datasource.dart';
import 'package:jayla_ticketing/data/model/request/create_ticket_request_model.dart';
import 'package:jayla_ticketing/data/model/response/cretae_ticket_response.dart';
import 'package:jayla_ticketing/data/model/response/product_response_model.dart';
import 'package:http/http.dart' as http;

class ProductRemoteDatasource {
  // buat ambil data produk dari API
  Future<Either<String, ProductResponseModel>> getProducts() async {
    final authData = await AuthLocalDatasource().getAuthData();
    final response = await http.get(
      Uri.parse('${Variable.baseUrl}/api/api-product'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${authData.token}',
      },
    );
    if(response.statusCode == 200) {
      return Right(ProductResponseModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }

  // Ini untuk tambah data produk
  Future<Either<String, CreateTicketResponsetModel>> createTicket(
    CreateTicketRequestModel model
  ) async {
    final authData = await AuthLocalDatasource().getAuthData();
    final response = await http.post(
      Uri.parse('${Variable.baseUrl}/api/api-product'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${authData.token}',
      },
      body: model.toJson(),
    );
    if(response.statusCode == 200) {
      return Right(CreateTicketResponsetModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }

  // buat update data produk
  Future<Either<String, CreateTicketResponsetModel>> updateTicket(
    CreateTicketRequestModel requestModel, int id
  ) async {
    final authData = await AuthLocalDatasource().getAuthData();
    // karena patch itu bisa buat update data sebagian aja atau yang kita mau
    // Tapi kalau pake put itu harus update semua data, 
    //kalau ada yang gak di update nanti datanya jadi null
    final response = await http.patch(
      Uri.parse('${Variable.baseUrl}/api/api-product/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${authData.token}',
      },
      body: requestModel.toJson(),
    );
    if(response.statusCode == 200) {
      return Right(CreateTicketResponsetModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }

  // Delete tiket
  Future<Either<String, String>> deleteTicket(int id) async {
    final authData = await AuthLocalDatasource().getAuthData();
    final response = await http.delete(
      Uri.parse('${Variable.baseUrl}/api/api-product/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${authData.token}',
      },
    );
    if(response.statusCode == 200) {
      return Right('Delete berhasil');
    } else {
      return Left(response.body);
    }
  }
}



// Saat ngirim data baru atau memperbarui data : post, patch, put berarti butuh body
// Kalau buat get atau delete, sebenernya cukup endpoint dan header