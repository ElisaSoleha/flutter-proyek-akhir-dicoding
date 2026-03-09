import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/model/restaurant_detail.dart';
import 'restaurant_provider.dart';

class DetailProvider extends ChangeNotifier {
  final ApiService apiService;
  final String id;

  DetailProvider({required this.apiService, required this.id}) {
    fetchDetail();
  }

  late RestaurantDetailResult _detailResult;
  ResultState _state = ResultState.loading;
  String _message = '';

  RestaurantDetailResult get result => _detailResult;
  ResultState get state => _state;
  String get message => _message;

  Future<void> fetchDetail() async {
    try {
      _state = ResultState.loading;
      notifyListeners();

      final detail = await apiService.fetchRestaurantDetail(id);

      _state = ResultState.hasData;
      _detailResult = detail;
    } catch (e) {
      _state = ResultState.error;
      _message = 'Gagal memuat detail';
    }

    notifyListeners();
  }
}
