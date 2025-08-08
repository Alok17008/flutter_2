part of 'detail_bloc.dart';

@freezed
class DetailEvent with _$DetailEvent {
  const factory DetailEvent.loadBondDetail(String isin) = LoadBondDetail;
  const factory DetailEvent.changeTab(int tab) = ChangeTab;
}
