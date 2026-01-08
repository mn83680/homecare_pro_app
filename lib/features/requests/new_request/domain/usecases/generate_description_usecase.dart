// lib/features/requests/new_request/domain/usecases/generate_description_usecase.dart
import '../../data/models/generated_description_model.dart';
import '../repositories/generate_description_repository.dart';

class GenerateDescriptionParams {
  final int customerId;
  final String imagePath;
  final void Function(int sent, int total)? onSendProgress;
  GenerateDescriptionParams({
    required this.customerId,
    required this.imagePath,
    this.onSendProgress,
  });
}

class GenerateDescriptionUseCase {
  final GenerateDescriptionRepository repo;
  GenerateDescriptionUseCase(this.repo);

  Future<GeneratedDescriptionModel> call(GenerateDescriptionParams p) {
    return repo.generate(
      customerId: p.customerId,
      imagePath: p.imagePath,
      onSendProgress: p.onSendProgress,
    );
  }
}
