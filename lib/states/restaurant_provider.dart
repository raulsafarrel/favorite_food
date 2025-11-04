import 'package:favorite_food/db/DbHelper.dart';
import 'package:favorite_food/models/restaurant_model.dart';
import 'package:favorite_food/services/restaurant_services.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';

enum LoadingStatus { loading, loaded, error }

class RestaurantProvider with ChangeNotifier {
  // variabel
  final RestaurantServices _restaurantServices = RestaurantServices();

  List<RestaurantModel> _restaurants = [];
  RestaurantModel? _restaurant;
  LoadingStatus _status = LoadingStatus.loading;
  String _errorMessage = '';
  TextEditingController searchController = TextEditingController();
  bool _isLike = false;

  // getter
  List<RestaurantModel> get restaurants => _restaurants;
  RestaurantModel get restaurant => _restaurant!;
  LoadingStatus get status => _status;
  String get errorMessage => _errorMessage;
  bool get isLike => _isLike;

  RestaurantProvider() {
    fetchRestaurants();
  }

  // setter
  Future<void> fetchRestaurants() async {
    _status = LoadingStatus.loading;
    notifyListeners();

    try {
      _restaurants = await _restaurantServices.fetchRestaurants();
      _status = LoadingStatus.loaded;
      final fcmToken = await FirebaseMessaging.instance.getToken();
      print("FCM Token: $fcmToken");
    } catch (e) {
      _status = LoadingStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }

  Future<void> fetchDetailRestaurant(id) async {
    _status = LoadingStatus.loading;
    notifyListeners();

    try {
      _restaurant = await _restaurantServices.fetchDetailRestaurant(id);
      _status = LoadingStatus.loaded;
    } catch (e) {
      _status = LoadingStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }

  Future<void> fetchSearchRestaurant() async {
    _status = LoadingStatus.loading;
    notifyListeners();

    try {
      _restaurants = await _restaurantServices.fetchSearchRestaurant(
        searchController.value.text,
      );
      _status = LoadingStatus.loaded;
    } catch (e) {
      _status = LoadingStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  Future<void> getAllRestaurantsDb() async {
    _status = LoadingStatus.loading;
    notifyListeners();

    try {
      _restaurants = await Dbhelper.instance.queryAllFavoriteResto();
      _status = LoadingStatus.loaded;
    } catch (e) {
      print(e);
      _status = LoadingStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  Future<void> insertFavoriteResto(RestaurantModel? val) async {
    try {
      List<RestaurantModel> resto = await Dbhelper.instance.queryDetailResto(
        _restaurant!.id,
      );

      if (resto.length == 0) {
        // print(val!.toMap());
        await Dbhelper.instance.insert(val!);
        _isLike = true;
      }
    } catch (e, s) {
      print(s);
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }

  Future<void> checkIsLikeResto() async {
    try {
      List<RestaurantModel> resto = await Dbhelper.instance.queryDetailResto(
        _restaurant!.id,
      );

      if (resto.length > 0) {
        _isLike = true;
      } else {
        _isLike = false;
      }
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }
}
