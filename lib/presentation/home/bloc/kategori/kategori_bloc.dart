import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jayla_ticketing/data/datasource/category_remote_datasource.dart';
import 'package:jayla_ticketing/data/model/response/category_response_model.dart';

part 'kategori_event.dart';
part 'kategori_state.dart';
part 'kategori_bloc.freezed.dart';

class KategoriBloc extends Bloc<KategoriEvent, KategoriState> {
  
  final CategoryRemoteDatasource categoryRemoteDatasource;
  KategoriBloc(
    this.categoryRemoteDatasource,
  ) : super(_Initial()) {
    on<_Fetch>((event, emit) async {
      emit(_Loading());
      final jayl = await categoryRemoteDatasource.getCategories();
      jayl.fold((error) => emit(_Error(error)),
          (data) => emit(_Success(data.data ?? [])));
    });
  }
}
