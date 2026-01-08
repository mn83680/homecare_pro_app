import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/models/ai_draft_model.dart';
import '../domain/usecases/automation_usecases.dart';

// --- States ---
abstract class AutomationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AutomationInitial extends AutomationState {}
class AutomationLoading extends AutomationState {}

class AutomationDraftLoaded extends AutomationState {
  final AiDraftModel draft;
  final String imagePath; // نحتفظ بالمسار لإعادة إرساله عند القبول
  AutomationDraftLoaded({required this.draft, required this.imagePath});
  @override
  List<Object?> get props => [draft, imagePath];
}

class AutomationSuccess extends AutomationState {}

class AutomationError extends AutomationState {
  final String message;
  AutomationError(this.message);
  @override
  List<Object?> get props => [message];
}

// --- Cubit ---
class AutomationCubit extends Cubit<AutomationState> {
  final GenerateAiDraftUseCase generateUseCase;
  final AcceptAiDraftUseCase acceptUseCase;

  AutomationCubit({
    required this.generateUseCase,
    required this.acceptUseCase,
  }) : super(AutomationInitial());

  // 1. توليد المسودة
  Future<void> generateDraft(int customerId, String imagePath) async {
    emit(AutomationLoading());
    try {
      final draft = await generateUseCase.call(customerId, imagePath);
      emit(AutomationDraftLoaded(draft: draft, imagePath: imagePath));
    } catch (e) {
      emit(AutomationError(e.toString()));
    }
  }

  // 2. قبول المسودة كما هي
  Future<void> acceptDraft(int customerId, AiDraftModel draft, String imagePath) async {
    emit(AutomationLoading());
    try {
      // تحضير البيانات كما يطلبها الـ API /automation/accept/
      final Map<String, dynamic> data = {
        'customer_id': customerId,
        'service_type': draft.serviceType,
        'problem_description': draft.problemDescription,
        'risk_level': draft.riskLevel,
        'budget_estimate': draft.budgetEstimate,
        'recommended_time': draft.recommendedTime,
        'budget_type': 'fixed', // افتراضي، أو حسب منطق التحليل
        'is_draft': false,
      };

      await acceptUseCase.call(data, imagePath);
      emit(AutomationSuccess());
    } catch (e) {
      emit(AutomationError(e.toString()));
    }
  }

  void reset() {
    emit(AutomationInitial());
  }
}