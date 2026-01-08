import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../cubit/rating_cubit.dart';
import '../../data/models/review_model.dart';

class RatingDialogWidget extends StatefulWidget {
  final int requestId;
  final int providerId;
  final int customerId;
  final ReviewModel? existingReview; // ✅ إذا كان null فهو جديد، وإلا فهو تعديل

  const RatingDialogWidget({
    super.key,
    required this.requestId,
    required this.providerId,
    required this.customerId,
    this.existingReview,
  });

  @override
  State<RatingDialogWidget> createState() => _RatingDialogWidgetState();
}

class _RatingDialogWidgetState extends State<RatingDialogWidget> {
  late double _rating;
  late TextEditingController _commentController;

  @override
  void initState() {
    super.initState();
    _rating = widget.existingReview?.rating.toDouble() ?? 3.0;
    _commentController = TextEditingController(text: widget.existingReview?.reviewText ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingReview != null;

    return AlertDialog(
      title: Text(isEditing ? 'Update Review' : 'Rate Service'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RatingBar.builder(
            initialRating: _rating,
            minRating: 1,
            direction: Axis.horizontal,
            allowHalfRating: false,
            itemCount: 5,
            itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
            onRatingUpdate: (rating) => _rating = rating,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _commentController,
            decoration: const InputDecoration(
              hintText: 'Write your experience...',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            final review = ReviewModel(
              id: widget.existingReview?.id, // مهم للتعديل
              customerId: widget.customerId,
              providerId: widget.providerId,
              requestId: widget.requestId,
              rating: _rating.toInt(),
              reviewText: _commentController.text,
            );

            if (isEditing) {
              context.read<RatingCubit>().updateReview(review);
            } else {
              context.read<RatingCubit>().submitReview(review);
            }
            Navigator.pop(context);
          },
          child: Text(isEditing ? 'Update' : 'Submit'),
        ),
      ],
    );
  }
}