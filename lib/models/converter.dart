import 'field.dart';

class Converter {
  static String fieldAsString(Field field) {
    switch (field) {
      case Field.technology:
        return "Technology";
    }
  }

  static Field? toField(String field) {
    switch (field) {
      case "Technology":
        return Field.technology;
      default:
        return null;
    }
  }
}
