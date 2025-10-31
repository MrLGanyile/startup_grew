import 'field.dart';
import 'model.dart';
import 'specific_field.dart';

class Preference extends Model {
  String? preferenceId;
  String? investoreFK;
  String? threeLinesPreferenceVersion;
  String? paragraphPreferenceVersion;
  String? pagePreferenceVersion;
  Set<Field> fieldsOfInterest;
  Set<SpecificField> specificFieldsOfInterest;

  Preference(
    this.preferenceId,
    this.investoreFK,
    this.threeLinesPreferenceVersion,
    this.paragraphPreferenceVersion,
    this.pagePreferenceVersion,
    this.fieldsOfInterest,
    this.specificFieldsOfInterest,
  );

  Map<String, dynamic> toJson() => {
    'preferenceId': preferenceId,
    'investoreFK': investoreFK,
    'threeLinesPreferenceVersion': threeLinesPreferenceVersion,
    'paragraphPreferenceVersion': paragraphPreferenceVersion,
    'pagePreferenceVersion': pagePreferenceVersion,
    'fieldsOfInterest': fieldsOfInterest,
    'specificFieldsOfInterest': specificFieldsOfInterest,
  };

  @override
  bool isValid() {
    return false;
  }
}
