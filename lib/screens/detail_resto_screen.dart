import 'package:favorite_food/states/restaurant_provider.dart';
import 'package:favorite_food/states/ui_provider.dart';
import 'package:favorite_food/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Detailrestoscreen extends StatefulWidget {
  String? id;
  Detailrestoscreen({super.key, this.id});

  @override
  State<Detailrestoscreen> createState() => _DetailrestoscreenState();
}

class _DetailrestoscreenState extends State<Detailrestoscreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<RestaurantProvider>(
        context,
        listen: false,
      ).fetchDetailRestaurant(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = Provider.of<UiProvider>(context);
    final restaurantProvider = context.watch<RestaurantProvider>();
    Provider.of<RestaurantProvider>(context, listen: false).checkIsLikeResto();
    uiProvider.checkDarkMode();
    return Scaffold(
      backgroundColor: uiProvider.defaultBackgroundColor,
      body: _buildBody(uiProvider, restaurantProvider),
    );
  }

  Widget _buildBody(
    UiProvider uiProvider,
    RestaurantProvider restaurantProvider,
  ) {
    switch (restaurantProvider.status) {
      case LoadingStatus.loading:
        return Center(child: CircularProgressIndicator());
      case LoadingStatus.error:
        return Center(child: Text("Gagal Mendapatkan Detai;"));
      case LoadingStatus.loaded:
        return Container(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 250,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    child: Image.network(
                      "https://restaurant-api.dicoding.dev/images/medium/${restaurantProvider.restaurant.pictureId!}",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DetailTitleWidget(
                        name: restaurantProvider.restaurant.name,
                        address: restaurantProvider.restaurant.city,
                      ),
                      SizedBox(height: 35),
                      Text(
                        "Summary",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: uiProvider.defaultTextColor,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        restaurantProvider.restaurant.description!,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Daftar Makanan",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: uiProvider.defaultTextColor,
                        ),
                      ),
                      SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: restaurantProvider
                                .restaurant
                                .menus!
                                .foods!
                                .map(
                                  (e) => DaftarMenuWidget(
                                    isFood: true,
                                    name: e.name,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Daftar Minuman",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: uiProvider.defaultTextColor,
                        ),
                      ),
                      SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: restaurantProvider
                                .restaurant
                                .menus!
                                .drinks!
                                .map(
                                  (e) => DaftarMenuWidget(
                                    isFood: false,
                                    name: e.name,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Ulasan Pelanggan",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: uiProvider.defaultTextColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      Column(
                        children: restaurantProvider.restaurant.customerReviews!
                            .map(
                              (e) => CustomerReviewWidget(
                                uiProvider: uiProvider,
                                name: e.name,
                                description: e.review,
                                date: e.date,
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
    }
  }
}

class CustomerReviewWidget extends StatelessWidget {
  String? name;
  String? description;
  String? date;
  final UiProvider uiProvider;
  CustomerReviewWidget({
    super.key,
    required this.uiProvider,
    this.name,
    this.description,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 210,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name!,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: greyTextColor,
                  ),
                ),
                SizedBox(height: 5),
                Text(description!, style: TextStyle(color: greyTextColor)),
              ],
            ),
          ),
          Text(date!, style: TextStyle(color: greyTextColor)),
        ],
      ),
    );
  }
}

class DaftarMenuWidget extends StatelessWidget {
  String? name;
  bool? isFood = false;
  DaftarMenuWidget({super.key, this.name, this.isFood});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.all(10),
      width: 150,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xFFFAFAFA),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isFood!
              ? Icon(Icons.food_bank, size: 40)
              : Icon(Icons.local_drink, size: 40),
          SizedBox(height: 5),
          Text(
            name!,
            style: TextStyle(fontSize: 15),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class DetailTitleWidget extends StatelessWidget {
  String? name;
  String? address;

  DetailTitleWidget({super.key, this.name, this.address});

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = context.watch<UiProvider>();
    RestaurantProvider restoProvider = context.watch<RestaurantProvider>();

    return SizedBox(
      width: double.infinity,
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name!,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: uiProvider.defaultTextColor,
                ),
              ),
              SizedBox(height: 2),
              Row(
                children: [
                  Icon(Icons.location_pin, size: 15, color: Colors.red),
                  SizedBox(width: 5),
                  Text(
                    address!,
                    style: TextStyle(color: uiProvider.defaultTextColor),
                  ),
                ],
              ),
            ],
          ),
          GestureDetector(
            onTap: () async => await restoProvider.insertFavoriteResto(
              restoProvider.restaurant,
            ),
            child: SizedBox(
              width: 30,
              height: 30,
              child: Icon(
                Icons.favorite,
                size: 30,
                color: restoProvider.isLike
                    ? Colors.red
                    : uiProvider.defaultTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
