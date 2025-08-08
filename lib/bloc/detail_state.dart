part of 'detail_bloc.dart';

@freezed
class DetailState with _$DetailState {
  const factory DetailState.initial() = Initial;
  const factory DetailState.loading() = Loading;
  const factory DetailState.loaded(BondDetail detail, {required int tab}) =
      Loaded;
  const factory DetailState.error(String message) = Error;
}
