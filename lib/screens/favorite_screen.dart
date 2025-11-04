import 'package:favorite_food/screens/home_screen.dart';
import 'package:favorite_food/states/restaurant_provider.dart';
import 'package:favorite_food/states/ui_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<RestaurantProvider>(
        context,
        listen: false,
      ).getAllRestaurantsDb();
    });
  }

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = context.watch<UiProvider>();
    RestaurantProvider provider = context.watch<RestaurantProvider>();
    uiProvider.checkDarkMode();
    return Scaffold(
      backgroundColor: uiProvider.defaultBackgroundColor,
      appBar: AppBar(
        backgroundColor: uiProvider.defaultBackgroundColor,
        iconTheme: IconThemeData(color: uiProvider.defaultTextColor),
        title: Text(
          "Halaman Favorit",
          style: TextStyle(color: uiProvider.defaultTextColor),
        ),
        centerTitle: true,
      ),
      body: _buildBody(uiProvider, provider),
    );
  }

  Widget _buildBody(UiProvider uiProvider, RestaurantProvider provider) {
    switch (provider.status) {
      case LoadingStatus.loading:
        return Center(child: CircularProgressIndicator());
      case LoadingStatus.error:
        return Center(child: Text("gagal menampilkan resto"));
      case LoadingStatus.loaded:
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: provider.restaurants
                  .map(
                    (e) => RestaurantWidget(
                      id: e.id,
                      image: e.pictureId,
                      name: e.name,
                      address: e.city,
                      rating: e.rating,
                    ),
                  )
                  .toList(),
            ),
          ),
        );
    }
  }
}
