import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../data/bond_model.dart';
import '../data/api_service.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ApiService apiService;
  HomeBloc(this.apiService) : super(const HomeState.initial()) {
    on<LoadBonds>(_onLoadBonds);
    on<SearchBonds>(_onSearchBonds);
  }

  Future<void> _onLoadBonds(LoadBonds event, Emitter<HomeState> emit) async {
    emit(const HomeState.loading());
    try {
      final bonds = await apiService.fetchBonds();
      emit(HomeState.loaded(bonds));
    } catch (e) {
      emit(HomeState.error(e.toString()));
    }
  }

  Future<void> _onSearchBonds(
    SearchBonds event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeState.loading());
    try {
      final bonds = await apiService.fetchBonds();
      final filtered = bonds
          .where(
            (bond) =>
                bond.isin.contains(event.query) ||
                (bond.companyName ?? '').toLowerCase().contains(
                  event.query.toLowerCase(),
                ),
          )
          .toList();
      emit(HomeState.loaded(filtered));
    } catch (e) {
      emit(HomeState.error(e.toString()));
    }
  }
}
