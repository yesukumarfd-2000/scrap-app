import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';

class PickupService {
  final Dio _dio = DioClient.dio;

  Future<Map<String, dynamic>> schedulePickup(
      Map<String, dynamic> payload) async {
    final response = await _dio.post(
      '/customer/pickups',
      data: payload,
    );
    print("post response ${response.data}");
    return response.data; // ✅ MUST RETURN
  }
 

  Future<Map<String, dynamic>> getMyPickups() async {
    final response = await _dio.get('/customer/pickups');
    print("get response ${response.data}");
    return response.data;
  }
  Future<Map<String, dynamic>> getPickupById(String pickupId) async {
    final response = await _dio.get('/customer/pickups/$pickupId');
     return response.data;
  }

}
