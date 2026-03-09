import 'package:flutter/material.dart';
import '../data/api_service.dart';
import '../data/model/restaurant.dart';
import 'restaurant_provider.dart';

class SearchProvider extends ChangeNotifier {
  final ApiService apiService;

  SearchProvider({required this.apiService});

  late RestaurantResult _searchResult;
  ResultState _state = ResultState.noData;
  String _message = '';

  RestaurantResult get result => _searchResult;
  ResultState get state => _state;
  String get message => _message;

  Future<void> search(String query) async {
    try {
      _state = ResultState.loading;
      notifyListeners();

      final result = await apiService.searchRestaurant(query);

      if (result.restaurants.isEmpty) {
        _state = ResultState.noData;
        _message = 'Tidak ada hasil';
      } else {
        _state = ResultState.hasData;
        _searchResult = result;
      }
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error --> $e';
    }

    notifyListeners();
  }
}
