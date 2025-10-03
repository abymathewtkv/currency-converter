class CurrencyFlags {
  static String getCountryCode(String currencyCode) {
    switch (currencyCode) {
      case "USD":
        return "US";
      case "INR":
        return "IN";
      case "EUR":
        return "EU";
      case "GBP":
        return "GB";
      case "AUD":
        return "AU";
      case "CAD":
        return "CA";
      case "JPY":
        return "JP";
      case "CNY":
        return "CN";
      case "NZD":
        return "NZ";
      case "CHF":
        return "CH";
      case "SGD":
        return "SG";
      case "HKD":
        return "HK";
      case "ZAR":
        return "ZA";
      case "BRL":
        return "BR";
      case "RUB":
        return "RU";
      case "MXN":
        return "MX";
      case "KRW":
        return "KR";
      case "SEK":
        return "SE";
      case "NOK":
        return "NO";
      case "DKK":
        return "DK";
      case "TRY":
        return "TR";
      case "THB":
        return "TH";
      case "AED":
        return "AE";
      case "SAR":
        return "SA";
      case "EGP":
        return "EG";
      case "PKR":
        return "PK";
      case "BDT":
        return "BD";
      case "LKR":
        return "LK";
      case "MYR":
        return "MY";
      case "IDR":
        return "ID";
      case "PHP":
        return "PH";
      case "NGN":
        return "NG";
      case "KES":
        return "KE";
      case "GHS":
        return "GH";
      default:
        return "US";
    }
  }
}
