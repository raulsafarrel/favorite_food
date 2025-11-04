class RestaurantModel {
  String? id;
  String? name;
  String? description;
  String? pictureId;
  String? city;
  String? rating;
  List<CategoryModel>? categories;
  MenuModel? menus;
  List<CustomerReviewModel>? customerReviews;

  RestaurantModel({
    this.id,
    this.name,
    this.description,
    this.pictureId,
    this.city,
    this.rating,
    this.categories,
    this.menus,
    this.customerReviews,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'pictureId': pictureId,
      'city': city,
      'rating': rating,
    };
  }

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      pictureId: json['pictureId'].toString(),
      city: json['city'],
      rating: json['rating'].toString(),
      categories: json.containsKey("categories")
          ? List<CategoryModel>.from(
              json['categories'].map((val) => CategoryModel.fromJson(val)),
            )
          : [],
      menus: json.containsKey("menus")
          ? MenuModel.fromJson(json['menus'])
          : MenuModel(),
      customerReviews: json.containsKey("customerReviews")
          ? List<CustomerReviewModel>.from(
              json['customerReviews'].map(
                (val) => CustomerReviewModel.fromJson(val),
              ),
            )
          : [],
    );
  }
}

class CategoryModel {
  String? name;

  CategoryModel({this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(name: json['name']);
  }
}

class DrinkModel {
  String? name;

  DrinkModel({this.name});

  factory DrinkModel.fromJson(Map<String, dynamic> json) {
    return DrinkModel(name: json['name']);
  }
}

class CustomerReviewModel {
  String? name;
  String? review;
  String? date;

  CustomerReviewModel({this.name, this.review, this.date});

  factory CustomerReviewModel.fromJson(Map<String, dynamic> json) {
    return CustomerReviewModel(
      name: json['name'],
      review: json['review'],
      date: json['date'],
    );
  }
}

class MenuModel {
  List<DrinkModel>? foods;
  List<DrinkModel>? drinks;

  MenuModel({this.foods, this.drinks});

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      foods: List<DrinkModel>.from(
        json['foods'].map((e) => DrinkModel.fromJson(e)),
      ),
      drinks: List<DrinkModel>.from(
        json['drinks'].map((e) => DrinkModel.fromJson(e)),
      ),
    );
  }
}
