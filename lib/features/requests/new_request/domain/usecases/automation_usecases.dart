import '../repositories/automation_repository.dart';
import '../../data/models/ai_draft_model.dart';

class GenerateAiDraftUseCase {
  final AutomationRepository repository;
  GenerateAiDraftUseCase(this.repository);

  Future<AiDraftModel> call(int customerId, String imagePath) {
    return repository.generateDraft(customerId, imagePath);
  }
}

class AcceptAiDraftUseCase {
  final AutomationRepository repository;
  AcceptAiDraftUseCase(this.repository);

  Future<void> call(Map<String, dynamic> data, String? imagePath) {
    return repository.acceptDraft(data, imagePath);
  }
}