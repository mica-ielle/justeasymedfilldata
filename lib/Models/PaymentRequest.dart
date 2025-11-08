class PaymentRequest {
  late final int amount;
  late final String currency;
  late final String beneficiaryName;
  late final String beneficiaryPhone;
  late final String channel;
  late final String description;
  late final String reference;

  PaymentRequest({
    required this.amount,
    required this.currency,
    required this.beneficiaryName,
    required this.beneficiaryPhone,
    required this.channel,
    required this.description,
    required this.reference,
  });

  factory PaymentRequest.fromJson(Map<String, dynamic> json) {
    return PaymentRequest(
      amount: json['amount'],
      currency: json['currency'],
      beneficiaryName: json['name'],
      beneficiaryPhone: json['phone'],
      channel: json['channel'],
      description: json['description'],
      reference: json['reference'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currency': currency,
      'name': beneficiaryName,
      'phone': beneficiaryPhone,
      'channel': channel,
      'description': description,
      'reference': reference,
    };
  }

  PaymentRequest.empty();

}
