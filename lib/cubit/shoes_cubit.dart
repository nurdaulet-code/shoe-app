import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/shoes_model.dart';
import '../service/api_service.dart';

part 'shoes_state.dart';

class ShoesCubit extends Cubit<ShoesState> {
  final ApiService api;

  ShoesCubit(this.api) : super(ShoesInitial());

  void fetchShoes() async {
    try {
      emit(ShoesLoading());

      final shoes = await api.getShoes();

      emit(ShoesLoaded(shoes));
    } catch (e) {
      emit(ShoesError(e.toString()));
    }
  }
}