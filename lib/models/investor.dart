import 'converter.dart';
import 'field.dart' show Field;
import 'model.dart';
import 'preference.dart';

abstract class Investor extends Model {
  Set<Field>? fieldsOfInterest;
  DateTime? joinedOn;
  Preference? preference;
  Investor({this.fieldsOfInterest, this.joinedOn, this.preference});

  Map<String, dynamic> toJson() => {
    'fieldsOfInterest': convertToList(fieldsOfInterest),
    'Joined On': joinedOn,
    'preference': preference?.toJson(),
  };

  static List<Field> convertToList(Set<Field>? fieldsOfInterest) {
    if (fieldsOfInterest == null) {
      return [];
    }

    return fieldsOfInterest.toList();
  }

  static Set<Field> convertToSet(List<dynamic> list) {
    Set<Field> set = {};

    for (dynamic item in list) {
      Field? field = Converter.toField(item as String);

      if (field != null) {
        set.add(field);
      }
    }

    return set;
  }
}
