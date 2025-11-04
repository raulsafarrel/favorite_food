import 'package:favorite_food/screens/detail_resto_screen.dart';
import 'package:favorite_food/screens/favorite_screen.dart';
import 'package:favorite_food/screens/setting_screen.dart';
import 'package:favorite_food/states/restaurant_provider.dart';
import 'package:favorite_food/states/ui_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = Provider.of<UiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: uiProvider.defaultBackgroundColor,
        title: Text(
          "Home",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: uiProvider.defaultTextColor,
          ),
        ),
        actions: [
          Container(
            padding: EdgeInsets.only(right: 15),
            child: Row(
              children: [
                SizedBox(width: 15),
                GestureDetector(
                  onTap: () async {
                    await Get.to(() => FavoriteScreen());
                    Provider.of<RestaurantProvider>(
                      context,
                      listen: false,
                    ).fetchRestaurants();
                  },
                  child: Icon(
                    Icons.favorite,
                    color: uiProvider.defaultTextColor,
                  ),
                ),
                SizedBox(width: 15),
                GestureDetector(
                  onTap: () => Get.to(() => Settingscreen()),
                  child: Icon(
                    Icons.settings,
                    color: uiProvider.defaultTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: uiProvider.defaultBackgroundColor,
      body: Consumer<RestaurantProvider>(
        builder: (context, provider, child) {
          switch (provider.status) {
            case LoadingStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case LoadingStatus.error:
              return const Center(child: Text("Gagal Ambil API"));
            case LoadingStatus.loaded:
              return Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleWidget(),
                    SizedBox(height: 10),
                    SearchRestaurantWidget(restaurantProvider: provider),
                    SizedBox(height: 20),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * .7,
                      child: ListView.builder(
                        itemCount: provider.restaurants.length,
                        itemBuilder: (context, index) {
                          final restaurants = provider.restaurants[index];
                          return RestaurantWidget(
                            id: restaurants.id,
                            name: restaurants.name,
                            address: restaurants.city,
                            rating: restaurants.rating,
                            image: restaurants.pictureId,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
          }
        },
      ),
    );
  }
}

class SearchRestaurantWidget extends StatelessWidget {
  RestaurantProvider? restaurantProvider;
  SearchRestaurantWidget({super.key, this.restaurantProvider});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextField(
        controller: restaurantProvider!.searchController,
        decoration: InputDecoration(
          suffixIcon: Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          hintText: 'Mau kemana ?',
          contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        ),
        onSubmitted: (value) async {
          restaurantProvider!.fetchSearchRestaurant();
        },
      ),
    );
  }
}

class RestaurantWidget extends StatelessWidget {
  String? id;
  String? image;
  String? name;
  String? address;
  String? rating;

  RestaurantWidget({
    super.key,
    this.id,
    this.image = "assets/images/gambar.jpg",
    this.name = "",
    this.address = "",
    this.rating = "",
  });

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = Provider.of<UiProvider>(context);
    uiProvider.checkDarkMode();
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 10),
      height: 100,
      child: GestureDetector(
        onTap: () => Get.to(() => Detailrestoscreen(id: id)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // gambar
            SizedBox(
              width: 130,
              height: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  "https://restaurant-api.dicoding.dev/images/medium/${image!}",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 20),
            // isian
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name!,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: uiProvider.defaultTextColor,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_pin, size: 15, color: Colors.grey),
                    // SizedBox(width: 5),
                    Text(address!, style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Spacer(),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    SizedBox(width: 5),
                    Text(
                      rating!,
                      style: TextStyle(color: uiProvider.defaultTextColor),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = Provider.of<UiProvider>(context);
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Restaurant",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: uiProvider.defaultTextColor,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "Recommended restaurant for you ?",
            style: TextStyle(color: uiProvider.defaultTextColor),
          ),
        ],
      ),
    );
  }
}
