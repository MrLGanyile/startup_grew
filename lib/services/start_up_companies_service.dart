import '../models/field.dart';
import '../models/fillable.dart';
import 'service.dart';
import 'start_up_company_service.dart';

class StartUpCompaniesService extends Service implements Fillable {
  List<StartUpCompanyService>? startUpCompanyServices;

  StartUpCompaniesService() : super(false);

  Future<void> fillStartUpsByField(Field field) async {
    return Future.delayed(Duration(seconds: 1));
  }

  Future<void> fillStartUpsByDateBefore(DateTime toDate) async {
    return Future.delayed(Duration(seconds: 1));
  }

  Future<void> fillStartUpsByDateAfter(DateTime fromDate) async {
    return Future.delayed(Duration(seconds: 1));
  }

  @override
  Future<void> fillByCountry(String countryCode) async {}

  @override
  Future<void> fillByCountryAndProvince(
    String country,
    String stateOrProvince,
  ) async {}

  @override
  Future<void> fillByCountryProvinceAndCity(
    String country,
    String stateOrProvince,
    String city,
  ) async {}
}
