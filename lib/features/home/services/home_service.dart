import 'package:dio/dio.dart';
import '../models/scrap_rate_model.dart';

class HomeService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://scrapmanagement.techlanditsolutions.com',
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  /// STATIC city for now (Mumbai)
  Future<List<ScrapRateModel>> getScrapRates() async {
    try {
      final response = await _dio.get(
        '/customer/pickups/rates',
        queryParameters: {
          'city': 'Mumbai',
        },
      );

      final List data = response.data['data'];

      return data
          .map((e) => ScrapRateModel.fromJson(e))
          .toList();
    } catch (e) {
      rethrow;
    }
  }
}
