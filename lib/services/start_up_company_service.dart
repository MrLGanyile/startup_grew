import '../models/start_up_company.dart';
import 'service.dart';

class StartUpCompanyService extends Service {
  StartUpCompany? startUpCompany;

  StartUpCompanyService() : super(false);

  Future<void> saveStartUpCompany(StartUpCompany startUpCompary) async {}
  Future<void> setStartUpById(String startUpCompanyId) async {}
  Future<void> setStartUpByName(String startUpCompanyId) async {}
}
