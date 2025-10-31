import 'investor.dart';

class AngelInvestor extends Investor implements Comparable<AngelInvestor> {
  String? investorId;
  String fullName;
  String? surname;
  String? telephone;
  String? cellphone;

  AngelInvestor({
    this.investorId,
    this.fullName = '',
    this.surname = '',
    this.telephone,
    this.cellphone,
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
      'investorId': investorId,
      'fullName': fullName,
      'surname': surname,
      'telephone': telephone,
      'cellphone': cellphone,
    });
    return map;
  }

  factory AngelInvestor.fromJson(dynamic json) => AngelInvestor(
    investorId: json['investorId'],
    fullName: json['fullName'],
    surname: json['surname'],
    telephone: json['telephone'],
    cellphone: json['cellphone'],
    fieldsOfInterest: json['fieldsOfInterest'] != null
        ? Investor.convertToSet(json['fieldsOfInterest'])
        : null,
    joinedOn: json['joinedOn'],
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is AngelInvestor &&
        fullName == other.fullName &&
        surname == other.surname &&
        (telephone == other.telephone || cellphone == other.cellphone);
  }

  @override
  int get hashCode => investorId.hashCode;

  @override
  int compareTo(AngelInvestor other) => fullName.compareTo(other.fullName);

  @override
  bool isValid() {
    return false;
  }
}
