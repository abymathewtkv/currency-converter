import 'package:flutter_bloc/flutter_bloc.dart';

class ShakeCubit extends Cubit<double> {
  ShakeCubit() : super(0);

  Future<void> shake() async {
    const values = [0.0, -10.0, 10.0, -10.0, 0.0];
    for (final v in values) {
      emit(v);
      await Future.delayed(const Duration(milliseconds: 60));
    }
  }
}
