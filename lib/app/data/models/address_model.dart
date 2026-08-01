class AddressModel {
  final String id;
  final String userId;
  final String recipientName;
  final String phone;
  final String detailAddress;
  final String city;
  final String province;
  final String district;
  final String postalCode;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.userId,
    required this.recipientName,
    required this.phone,
    required this.detailAddress,
    required this.city,
    required this.province,
    required this.district,
    required this.postalCode,
    required this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json["id"] ?? json["_id"] ?? "",
      userId: json["user_id"] ?? "",
      recipientName: json["recipient_name"] ?? json["receiver_name"] ?? "",
      phone: json["phone"] ?? "",
      detailAddress: json["detail_address"] ?? json["address"] ?? "",
      city: json["city"] ?? "",
      province: json["province"] ?? "",
      district: json["district"] ?? "",
      postalCode: json["postal_code"] ?? "",
      isDefault: json["is_default"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "user_id": userId,
      "receiver_name": recipientName,
      "phone": phone,
      "detail_address": detailAddress,
      "city": city,
      "province": province,
      "district": district,
      "postal_code": postalCode,
      "is_default": isDefault,
    };
  }
}