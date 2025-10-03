import 'dart:async';
import 'dart:convert';
import 'package:currency_converter/data/models/currency_reponse.dart';
import 'package:http/http.dart' as http;
import 'package:retry/retry.dart';
import '../../config/env.dart';

class CurrencyRepository {
  Future<CurrencyResponse> convert({
    required String from,
    required String to,
    required double amount,
  }) async {
    final url = Uri.parse(
      "${Env.baseUrl}/convert?from=$from&to=$to&amount=$amount&access_key=${Env.apiKey}",
    );

    final r = RetryOptions(maxAttempts: 3);

    final response = await r.retry(
      () => http.get(url).timeout(const Duration(seconds: 5)),
      retryIf: (e) => e is http.ClientException || e is TimeoutException,
    );

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return CurrencyResponse.fromJson(jsonBody, to);
    } else {
      throw Exception("Failed to fetch conversion");
    }
  }
}
