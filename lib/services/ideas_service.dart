import '../models/field.dart';
import '../models/fillable.dart';
import '../models/specific_field.dart';
import 'idea_service.dart';
import 'service.dart';

class IdeasService extends Service implements Fillable {
  Set<IdeaService>? _ideaServices;

  IdeasService() : super(false);

  Future<void> fillIdeaServicesByField(Field field) async {}

  Future<void> fillIdeaServicesBySpecificField(
    SpecificField specificField,
  ) async {}

  Future<void> fillIdeaServicesByLessThan(double requiredCapital) async {}

  Future<void> fillIdeaServicesByMoreThan(double requiredCapital) async {}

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
