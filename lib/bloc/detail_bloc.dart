import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../data/detail_model.dart';
import '../data/api_service.dart';

part 'detail_event.dart';
part 'detail_state.dart';
part 'detail_bloc.freezed.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final ApiService apiService;
  DetailBloc(this.apiService) : super(const DetailState.initial()) {
    on<LoadBondDetail>(_onLoadBondDetail);
    on<ChangeTab>(_onChangeTab);
  }

  Future<void> _onLoadBondDetail(
    LoadBondDetail event,
    Emitter<DetailState> emit,
  ) async {
    emit(const DetailState.loading());
    try {
      final detail = await apiService.fetchBondDetail(event.isin);
      emit(DetailState.loaded(detail, tab: 0));
    } catch (e) {
      emit(DetailState.error(e.toString()));
    }
  }

  void _onChangeTab(ChangeTab event, Emitter<DetailState> emit) {
    final current = state;
    if (current is Loaded) {
      emit(current.copyWith(tab: event.tab));
    }
  }
}
