import 'model.dart';
import 'specific_field.dart';

class Idea extends Model {
  String? ideaId;
  String? startUpCompanyFK;
  String? description;
  Set<SpecificField>? specificFields;
  DateTime? dateCreated;

  Idea({
    this.ideaId,
    this.startUpCompanyFK,
    this.description,
    this.specificFields,
    this.dateCreated,
  });

  Map<String, dynamic> toJson() => {
    'ideaId': ideaId,
    'startUpCompanyFK': startUpCompanyFK,
    'description': description,
    'specificFields': specificFields,
  };

  factory Idea.fromJson(dynamic json) => Idea(
    ideaId: json['ideaId'],
    startUpCompanyFK: json['startUpCompanyFK'],
    description: json['description'],
    specificFields: json['specificFields'],
    dateCreated: json['dateCreated'],
  );

  void addSpecificField(SpecificField specificField) {}

  void removeSpecificField(SpecificField specificField) {}

  @override
  bool isValid() {
    return false;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is Idea && startUpCompanyFK == other.startUpCompanyFK;
  }

  @override
  int get hashCode => description.hashCode;
}
