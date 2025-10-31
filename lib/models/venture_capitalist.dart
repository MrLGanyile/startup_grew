import 'address.dart';
import 'investor.dart';

class VentureCapitalist extends Investor {
  String? ventureCapitalistId;
  String? companyName;
  Address? address;

  VentureCapitalist({
    this.ventureCapitalistId,
    this.companyName,
    this.address,
    fieldsOfInterest,
    joinedOn,
    preference,
  }) : super(
         fieldsOfInterest: fieldsOfInterest,
         joinedOn: joinedOn,
         preference: preference,
       );

  @override
  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = super.toJson();
    map.addAll({
      'ventureCapitalistId': ventureCapitalistId,
      'companyName': companyName,
      'address': address?.toJson(),
    });
    return map;
  }

  factory VentureCapitalist.fromJson(dynamic json) => VentureCapitalist(
    ventureCapitalistId: json['ventureCapitalistId'],
    companyName: json['companyName'],
    address: Address.fromJson(json['address']),
    fieldsOfInterest: json['fieldsOfInterest'] != null
        ? Investor.convertToSet(json['fieldsOfInterest'])
        : null,
    joinedOn: json['joinedOn'],
  );

  @override
  bool isValid() {
    return false;
  }
}
