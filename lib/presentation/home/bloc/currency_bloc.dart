import 'package:currency_converter/data/repositories_impl/auth_repo_impl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class CurrencyEvent {}

class ConvertCurrency extends CurrencyEvent {
  final double amount;
  ConvertCurrency(this.amount);
}

class SwapCurrencies extends CurrencyEvent {}

class ChangeFromCurrency extends CurrencyEvent {
  final String from;
  ChangeFromCurrency(this.from);
}

class ChangeToCurrency extends CurrencyEvent {
  final String to;
  ChangeToCurrency(this.to);
}

abstract class CurrencyState {}

class CurrencyInitial extends CurrencyState {
  final String from;
  final String to;
  CurrencyInitial({this.from = "USD", this.to = "INR"});
}

class CurrencyLoading extends CurrencyState {
  final String from;
  final String to;
  CurrencyLoading(this.from, this.to);
}

class CurrencyLoaded extends CurrencyState {
  final double result;
  final double amount;
  final String from;
  final String to;
  final double rate;
  CurrencyLoaded(this.result, this.amount, this.from, this.to, this.rate);
}

class CurrencyError extends CurrencyState {
  final String message;
  CurrencyError(this.message);
}

class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  String _from = "USD";
  String _to = "INR";
  final CurrencyRepository _repository = CurrencyRepository();

  CurrencyBloc() : super(CurrencyInitial()) {
    on<ChangeFromCurrency>((event, emit) {
      _from = event.from;
      emit(CurrencyInitial(from: _from, to: _to));
    });

    on<ChangeToCurrency>((event, emit) {
      _to = event.to;
      emit(CurrencyInitial(from: _from, to: _to));
    });

    on<SwapCurrencies>((event, emit) {
      final temp = _from;
      _from = _to;
      _to = temp;
      emit(CurrencyInitial(from: _from, to: _to));
    });

    on<ConvertCurrency>((event, emit) async {
      emit(CurrencyLoading(_from, _to));
      try {
        final response = await _repository.convert(
          from: _from,
          to: _to,
          amount: event.amount,
        );
        emit(
          CurrencyLoaded(
            response.result,
            response.amount,
            _from,
            _to,
            response.rate,
          ),
        );
      } catch (e) {
        emit(CurrencyError("Conversion failed: ${e.toString()}"));
      }
    });
  }
}
