import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/model/restaurant.dart';

enum ResultState { loading, noData, hasData, error }

class RestaurantProvider extends ChangeNotifier {
  final ApiService apiService;

  RestaurantProvider({required this.apiService}) {
    fetchAllRestaurant();
  }

  late RestaurantResult _restaurantResult;
  ResultState _state = ResultState.loading;
  String _message = '';

  RestaurantResult get result => _restaurantResult;
  ResultState get state => _state;
  String get message => _message;

  Future<void> fetchAllRestaurant() async {
    try {
      _state = ResultState.loading;
      notifyListeners();

      final result = await apiService.fetchRestaurantList();

      if (result.restaurants.isEmpty) {
        _state = ResultState.noData;
        _message = 'Data kosong';
      } else {
        _state = ResultState.hasData;
        _restaurantResult = result;
      }
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error --> $e';
    }

    notifyListeners();
  }
}
