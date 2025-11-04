import 'package:favorite_food/models/restaurant_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Dbhelper {
  static final _databaseName = 'resto.db';
  static final _databaseVersion = 1;
  static final _tableName = 'favorite_resto';

  // kolom tabel
  static final id = 'id';
  static final name = 'name';
  static final description = 'description';
  static final pictureId = 'pictureId';
  static final city = 'city';
  static final rating = 'rating';

  // singleton instance
  Dbhelper._privateConstructor();
  static final Dbhelper instance = Dbhelper._privateConstructor();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute(''' 
    CREATE TABLE $_tableName (
      $id TEXT PRIMARY KEY NOT NULL,
      $name TEXT NOT NULL,
      $description TEXT NOT NULL,
      $pictureId TEXT NOT NULL,
      $city TEXT NOT NULL,
      $rating TEXT NOT NULL
    )
    ''');
  }

  // Operasi CRUD (CREATE, READ, UPDATE, DELETE)
  Future<int> insert(RestaurantModel restaurant) async {
    Database db = await database;
    return await db.insert(_tableName, restaurant.toMap());
  }

  Future<List<RestaurantModel>> queryAllFavoriteResto() async {
    Database db = await database;
    final List<Map<String, dynamic>> restaurants = await db.query(_tableName);
    print(restaurants);
    return List.generate(restaurants.length, (i) {
      return RestaurantModel.fromJson(restaurants[i]);
    });
  }

  Future<List<RestaurantModel>> queryDetailResto(String? restId) async {
    Database db = await database;
    final List<Map<String, dynamic>> data = await db.query(
      _tableName,
      where: '$id = ?',
      whereArgs: [restId],
    );

    return List.generate(data.length, (i) {
      return RestaurantModel.fromJson(data[i]);
    });
  }

  Future<int> delete(String? restoId) async {
    Database db = await database;
    return await db.delete(_tableName, where: '$id = ?', whereArgs: [restoId]);
  }
}
