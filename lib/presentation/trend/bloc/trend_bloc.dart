import 'package:flutter_bloc/flutter_bloc.dart';

abstract class TrendEvent {}

class LoadTrend extends TrendEvent {}

abstract class TrendState {}

class TrendInitial extends TrendState {}

class TrendLoading extends TrendState {}

class TrendLoaded extends TrendState {
  final List<double> values;
  TrendLoaded(this.values);
}

class TrendBloc extends Bloc<TrendEvent, TrendState> {
  TrendBloc() : super(TrendInitial()) {
    on<LoadTrend>((event, emit) async {
      emit(TrendLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(TrendLoaded([82.1, 83.0, 84.2, 83.5, 85.0]));
    });
  }
}
