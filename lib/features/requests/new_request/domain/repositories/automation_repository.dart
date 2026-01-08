import 'dart:io';
import 'package:homecare/features/requests/new_request/data/models/ai_draft_model.dart';
import '../../data/datasources/automation_remote_data_source.dart';

abstract class AutomationRepository {
  Future<AiDraftModel> generateDraft(int customerId, String imagePath);
  Future<void> acceptDraft(Map<String, dynamic> draftData, String? originalImagePath);
}

class AutomationRepositoryImpl implements AutomationRepository {
  final AutomationRemoteDataSource remoteDataSource;

  AutomationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AiDraftModel> generateDraft(int customerId, String imagePath) async {
    return await remoteDataSource.generateDraft(customerId: customerId, imagePath: imagePath);
  }

  @override
  Future<void> acceptDraft(Map<String, dynamic> draftData, String? originalImagePath) async {
    File? imgFile;
    if (originalImagePath != null) {
      imgFile = File(originalImagePath);
    }
    return await remoteDataSource.acceptDraft(data: draftData, imageFile: imgFile);
  }
}