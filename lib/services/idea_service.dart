import '/models/specific_field.dart';

import '../models/idea.dart';
import 'service.dart';

enum IdeaSavingStatus { ideaSaved, ideaInvalid, ideaForCompanyAlreadyExist }

class IdeaService extends Service {
  Idea? _idea;

  IdeaService(this._idea) : super(false);

  get idea => _idea;

  Future<IdeaSavingStatus> saveIdea() async {
    return IdeaSavingStatus.ideaInvalid;
  }

  Future<void> setIdeaById(String ideaId) async {}

  Future<void> addSpecificField(SpecificField specificField) async {}
}
