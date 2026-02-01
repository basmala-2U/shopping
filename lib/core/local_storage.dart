import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// simple class to save and load data locally
class LocalStorage {

  // key used to save favorites list
  static const String _favoritesKey = 'favorites';

  // key used to save cart data
  static const String _cartKey = 'cart';

  // save favorites list in device storage
  static Future<void> saveFavorites(List<int> favorites) async {

    // get shared preferences instance
    final prefs = await SharedPreferences.getInstance();

    // convert list to json and save it
    await prefs.setString(_favoritesKey, json.encode(favorites));
  }

  // get favorites list from device storage
  static Future<List<int>> getFavorites() async {

    // get shared preferences instance
    final prefs = await SharedPreferences.getInstance();

    // read saved string
    final String? favoritesString = prefs.getString(_favoritesKey);

    // if nothing saved return empty list
    if (favoritesString == null) return [];

    // convert json string to list
    final List<dynamic> decoded = json.decode(favoritesString);

    // convert dynamic list to int list
    return decoded.cast<int>();
  }

  // save cart map in device storage
  static Future<void> saveCart(Map<int, int> cart) async {

    // get shared preferences instance
    final prefs = await SharedPreferences.getInstance();

    // convert int keys to string because json does not support int keys
    Map<String, dynamic> cartToSave = {};

    cart.forEach((key, value) {
      cartToSave[key.toString()] = value;
    });

    // convert map to json and save it
    await prefs.setString(_cartKey, json.encode(cartToSave));
  }

  // get cart map from device storage
  static Future<Map<int, int>> getCart() async {

    // get shared preferences instance
    final prefs = await SharedPreferences.getInstance();

    // read saved cart string
    final String? cartString = prefs.getString(_cartKey);

    // if nothing saved return empty map
    if (cartString == null) return {};

    // convert json string to map
    final Map<String, dynamic> decoded = json.decode(cartString);

    // convert string keys back to int keys
    Map<int, int> cart = {};

    decoded.forEach((key, value) {
      cart[int.parse(key)] = value as int;
    });

    // return final cart map
    return cart;
  }
}
