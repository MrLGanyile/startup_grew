class Address {
  String addressId;
  String countryCode;
  String countryName;
  String stateOrProvinceName;
  String cityName;
  String streetAddress;

  Address({
    required this.addressId,
    required this.countryCode,
    required this.countryName,
    required this.stateOrProvinceName,
    required this.cityName,
    required this.streetAddress,
  });

  Map<String, dynamic> toJson() => {
    'addressId': addressId,
    'countryCode': countryCode,
    'countryName': countryName,
    'stateOrProvinceName': stateOrProvinceName,
    'cityName': cityName,
    'streetAddress': streetAddress,
  };

  factory Address.fromJson(dynamic json) => Address(
    addressId: json['addressId'],
    countryCode: json['countryCode'],
    countryName: json['countryName'],
    stateOrProvinceName: json['stateOrProvinceName'],
    cityName: json['cityName'],
    streetAddress: json['streetAddress'],
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is Address &&
        countryCode == other.countryCode &&
        countryName == other.countryName &&
        stateOrProvinceName == other.stateOrProvinceName &&
        cityName == other.cityName &&
        streetAddress == other.streetAddress;
  }

  @override
  int get hashCode => streetAddress.hashCode;
}
