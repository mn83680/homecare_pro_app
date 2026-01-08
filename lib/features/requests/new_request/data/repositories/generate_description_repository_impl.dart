// lib/features/requests/new_request/data/repositories/generate_description_repository_impl.dart
import '../../domain/repositories/generate_description_repository.dart';
import '../datasources/generate_description_remote_data_source.dart';
import '../models/generated_description_model.dart';

class GenerateDescriptionRepositoryImpl
    implements GenerateDescriptionRepository {
  final GenerateDescriptionRemoteDataSource remote;
  GenerateDescriptionRepositoryImpl({required this.remote});

  @override
  Future<GeneratedDescriptionModel> generate({
    required int customerId,
    required String imagePath,
    void Function(int sent, int total)? onSendProgress,
  }) {
    return remote.generate(
      customerId: customerId,
      imagePath: imagePath,
      onSendProgress: onSendProgress,
    );
  }
}
