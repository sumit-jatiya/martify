class AdminSettingsModel {
  final String storeName;
  final String contactEmail;
  final String currency;
  final String themeColor;

  final String upiId;
  final String razorpayKey;
  final String stripeKey;

  final double defaultShippingRate;
  final String defaultCarrier;

  AdminSettingsModel({
    required this.storeName,
    required this.contactEmail,
    required this.currency,
    required this.themeColor,
    required this.upiId,
    required this.razorpayKey,
    required this.stripeKey,
    required this.defaultShippingRate,
    required this.defaultCarrier,
  });

  factory AdminSettingsModel.fromMap(Map<String, dynamic> map) {
    return AdminSettingsModel(
      storeName: map['storeName'] ?? '',
      contactEmail: map['contactEmail'] ?? '',
      currency: map['currency'] ?? 'INR',
      themeColor: map['themeColor'] ?? '#FFFFFF',
      upiId: map['upiId'] ?? '',
      razorpayKey: map['razorpayKey'] ?? '',
      stripeKey: map['stripeKey'] ?? '',
      defaultShippingRate: (map['defaultShippingRate'] ?? 0).toDouble(),
      defaultCarrier: map['defaultCarrier'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'storeName': storeName,
      'contactEmail': contactEmail,
      'currency': currency,
      'themeColor': themeColor,
      'upiId': upiId,
      'razorpayKey': razorpayKey,
      'stripeKey': stripeKey,
      'defaultShippingRate': defaultShippingRate,
      'defaultCarrier': defaultCarrier,
    };
  }
}
