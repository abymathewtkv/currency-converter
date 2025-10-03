class CurrencyResponse {
  final String base;
  final double amount;
  final double result;
  final double rate;

  CurrencyResponse({
    required this.base,
    required this.amount,
    required this.result,
    required this.rate,
  });

  factory CurrencyResponse.fromJson(Map<String, dynamic> json, String to) {
    return CurrencyResponse(
      base: json["base"],
      amount: double.parse(json["amount"].toString()),
      result: (json["result"][to] as num).toDouble(),
      rate: (json["result"]["rate"] as num).toDouble(),
    );
  }
}
