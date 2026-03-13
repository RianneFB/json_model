import 'dart:convert';


RealtimeCurrencyExchangeRate realtimeCurrencyExchangeRateFromJson(String str) =>
    RealtimeCurrencyExchangeRate.fromJson(json.decode(str));

String realtimeCurrencyExchangeRateToJson(RealtimeCurrencyExchangeRate data) =>
    json.encode(data.toJson());

class RealtimeCurrencyExchangeRate {
  final String fromCurrencyCode;
  final String fromCurrencyName;
  final String toCurrencyCode;
  final String toCurrencyName;
  final double exchangeRate;
  final DateTime lastRefreshed;
  final String timeZone;
  final double bidPrice;
  final double askPrice;

  RealtimeCurrencyExchangeRate({
    required this.fromCurrencyCode,
    required this.fromCurrencyName,
    required this.toCurrencyCode,
    required this.toCurrencyName,
    required this.exchangeRate,
    required this.lastRefreshed,
    required this.timeZone,
    required this.bidPrice,
    required this.askPrice,
  });

  factory RealtimeCurrencyExchangeRate.fromJson(Map<String, dynamic> json) {
    return RealtimeCurrencyExchangeRate(
      fromCurrencyCode: json["1. From_Currency Code"],
      fromCurrencyName: json["2. From_Currency Name"],
      toCurrencyCode: json["3. To_Currency Code"],
      toCurrencyName: json["4. To_Currency Name"],
      exchangeRate: double.parse(json["5. Exchange Rate"]),
      lastRefreshed: DateTime.parse(json["6. Last Refreshed"]),
      timeZone: json["7. Time Zone"],
      bidPrice: double.parse(json["8. Bid Price"]),
      askPrice: double.parse(json["9. Ask Price"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "1. From_Currency Code": fromCurrencyCode,
      "2. From_Currency Name": fromCurrencyName,
      "3. To_Currency Code": toCurrencyCode,
      "4. To_Currency Name": toCurrencyName,
      "5. Exchange Rate": exchangeRate.toString(),
      "6. Last Refreshed": lastRefreshed.toIso8601String(),
      "7. Time Zone": timeZone,
      "8. Bid Price": bidPrice.toString(),
      "9. Ask Price": askPrice.toString(),
    };
  }
}