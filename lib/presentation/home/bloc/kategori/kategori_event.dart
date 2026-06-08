part of 'kategori_bloc.dart';

@freezed
class KategoriEvent with _$KategoriEvent {
  const factory KategoriEvent.started() = _Started;
  const factory KategoriEvent.fetch() = _Fetch;
  const factory KategoriEvent.fecthfilter() = _FetchFilter;
}