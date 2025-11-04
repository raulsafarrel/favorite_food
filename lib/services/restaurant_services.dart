import 'package:favorite_food/models/restaurant_model.dart';
import 'package:favorite_food/services/services_util.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RestaurantServices {
  Future<List<RestaurantModel>> fetchRestaurants() async {
    try {
      final uri = Uri.parse("${baseUrl}/list");
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> listResto = data['restaurants'];

        return listResto.map((json) => RestaurantModel.fromJson(json)).toList();
      } else {
        print(response.body);
        throw Exception('gagal memuat resto');
      }
    } catch (e) {
      print(e);
      throw Exception('terjadi kesalahan pada aplikasi');
    }
  }

  Future<RestaurantModel> fetchDetailRestaurant(String? id) async {
    try {
      final uri = Uri.parse("${baseUrl}/detail/${id}");
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final resto = data['restaurant'];
        print(resto);
        return RestaurantModel.fromJson(resto);
      } else {
        throw Exception("gagal memuat resto");
      }
    } catch (e) {
      print(e);
      throw Exception("terjadi kesalahan pada aplikasi");
    }
  }

  Future<List<RestaurantModel>> fetchSearchRestaurant(String? query) async {
    try {
      final uri = Uri.parse("${baseUrl}/search?q=${query}");
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> listResto = data['restaurants'];
        return listResto.map((e) => RestaurantModel.fromJson(e)).toList();
      } else {
        throw Exception("gagal mencari restoran");
      }
    } catch (e) {
      print(e);
      throw Exception("terjadi kesalahan pada aplikasi");
    }
  }
}
