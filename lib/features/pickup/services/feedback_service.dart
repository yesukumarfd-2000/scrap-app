import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';

class FeedbackService {
  final Dio _dio = DioClient.dio;

  Future<void> submitFeedback({
    required String pickupId,
    required int rating,
    required List<String> tags,
    String? comment,
  }) async {
    await _dio.put(
      '/customer/pickups/$pickupId/feedback',
      data: {
        "rating": rating,
        "feedbackTags": tags,
        "comment": comment,
      },
    );
  }
}