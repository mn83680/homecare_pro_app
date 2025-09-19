import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/service_categories/service_categories_cubit.dart';
import '../../cubits/service_categories/service_categories_state.dart';

class ServiceCategoriesWidget extends StatelessWidget {
  const ServiceCategoriesWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ✅ جلب الفئات مرة واحدة فقط عند بناء الواجهة
    context.read<ServiceCategoriesCubit>().fetchServiceCategories();

    return BlocBuilder<ServiceCategoriesCubit, ServiceCategoriesState>(
      builder: (context, state) {
        if (state is ServiceCategoriesLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ServiceCategoriesLoaded) {
          if (state.categories.isEmpty) {
            return const Center(child: Text('لا توجد فئات خدمات حالياً.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            shrinkWrap: true,
            itemCount: state.categories.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final category = state.categories[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                child: ListTile(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.shade100,
                    child: const Icon(Icons.category, color: Colors.blue),
                  ),
                  title: Text(
                    category.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    category.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () {
                      // ✅ منطق الحذف لاحقاً
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('حذف الفئة... (غير مفعل)')),
                      );
                    },
                  ),
                ),
              );
            },
          );
        } else if (state is ServiceCategoriesError) {
          return Center(
            child: Text(
              'خطأ: ${state.message}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
