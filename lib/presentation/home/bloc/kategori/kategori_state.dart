part of 'kategori_bloc.dart';

@freezed
class KategoriState with _$KategoriState {
  const factory KategoriState.initial() = _Initial;
  const factory KategoriState.loading() = _Loading;
  const factory KategoriState.success(List<Category> categories) = _Success;
  const factory KategoriState.error(String message) = _Error;
}
