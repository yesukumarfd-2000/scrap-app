import 'package:flutter/material.dart';
import '../models/scrap_rate_model.dart';
import '../services/home_service.dart';

class HomeController extends ChangeNotifier {
  final HomeService service = HomeService();

  List<ScrapRateModel> rates = [];
  bool loading = false;

  Future<void> fetchRates() async {
    loading = true;
    notifyListeners();

    try {
      rates = await service.getScrapRates();
    } catch (e) {
      debugPrint('Error fetching scrap rates: $e');
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
