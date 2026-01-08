// lib/features/requests/new_request/cubit/description_gen_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/core/errors/exceptions.dart';
import '../domain/usecases/generate_description_usecase.dart';
import 'description_gen_state.dart';

class DescriptionGenCubit extends Cubit<DescriptionGenState> {
  final GenerateDescriptionUseCase usecase;
  DescriptionGenCubit(this.usecase) : super(DescriptionGenIdle());

  Future<void> generate({
    required int customerId,
    required String imagePath,
  }) async {
    emit(DescriptionGenLoading());
    try {
      final res = await usecase(
        GenerateDescriptionParams(
          customerId: customerId,
          imagePath: imagePath,
        ),
      );

      if (res.success == true && (res.description?.isNotEmpty ?? false)) {
        emit(DescriptionGenSuccess(res.description!, warning: res.warning));
      } else {
        final err = (res.error?.toString().trim().isNotEmpty ?? false)
            ? res.error!.toString()
            : 'تعذر توليد وصف المشكلة.';
        emit(DescriptionGenError(err));
      }
    } on ServerException catch (e) {
      emit(DescriptionGenError(e.message ?? 'تعذر الوصول إلى الخادم. حاول مجددًا.'));
    } catch (e) {
      emit(DescriptionGenError('حدث خطأ غير متوقع: $e'));
    }
  }
}
