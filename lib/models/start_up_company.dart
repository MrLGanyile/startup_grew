import 'field.dart';
import 'model.dart';

class StartUpCompany extends Model {
  String? startUpCompanyId;
  String? companyName;
  bool isRegistered;
  Field? field;
  int numberOfDirectors;
  double requiredCapital;
  DateTime? joinedOn;

  StartUpCompany({
    this.startUpCompanyId,
    this.companyName,
    this.isRegistered = false,
    this.field,
    this.numberOfDirectors = 0,
    this.requiredCapital = 0,
    this.joinedOn,
  });

  Map<String, dynamic> toJson() => {
    'startUpCompanyId': startUpCompanyId,
    'companyName': companyName,
    'isRegistered': isRegistered,
    'field': field,
    'numberOfDirectors': numberOfDirectors,
    'requiredCapital': requiredCapital,
  };

  factory StartUpCompany.fromJson(dynamic json) => StartUpCompany(
    startUpCompanyId: json['startUpCompanyId'],
    companyName: json['companyName'],
    isRegistered: json['isRegistered'],
    field: json['field'],
    numberOfDirectors: json['numberOfDirectors'],
    requiredCapital: json['requiredCapital'],
    joinedOn: json['joinedOn'],
  );

  @override
  bool isValid() {
    return false;
  }
}
