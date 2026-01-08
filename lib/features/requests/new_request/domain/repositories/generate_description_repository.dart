// lib/features/requests/new_request/domain/repositories/generate_description_repository.dart
import '../../data/models/generated_description_model.dart';

abstract class GenerateDescriptionRepository {
  Future<GeneratedDescriptionModel> generate({
    required int customerId,
    required String imagePath,
    void Function(int sent, int total)? onSendProgress,
  });
}
