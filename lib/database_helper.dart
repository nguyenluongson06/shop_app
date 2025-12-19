import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:shop_app/models/product.dart';
import 'package:shop_app/models/user.dart';


class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'shop_app.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT,
        password TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        description TEXT,
        price REAL,
        rating REAL
      )
    ''');

    // chèn dữ liệu fake
    await db.insert('products', Product(
      name: 'T-Shirt',
      description: 'Lorem ipsum',
      price: 165.99,
      rating: 4.5,
    ).toMap());
    await db.insert('products', Product(
      name: 'Shirt',
      description: 'Consectetur adipiscing elit',
      price: 165.99,
      rating: 4.0,
    ).toMap());
     await db.insert('products', Product(
      name: 'Polo',
      description: 'Lorem ipsum',
      price: 50.00,
      rating: 3.5,
    ).toMap());
     await db.insert('products', Product(
      name: 'Jeans',
      description: 'Consectetur adipiscing elit',
      price: 200.00,
      rating: 5.0,
    ).toMap());
  }

  Future<int> registerUser(User user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  Future<bool> loginUser(String username, String password) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );
    return maps.isNotEmpty;
  }

  Future<List<Product>> getProducts() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('products');
    return List.generate(maps.length, (i) {
      return Product.fromMap(maps[i]);
    });
  }
}
