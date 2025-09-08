import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/cart_item.dart';

abstract class CartLocalDataSource {
  Future<void> saveCart(List<CartItem> items);
  Future<List<CartItem>> loadCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  static const String key = "cart_items";

  @override
  Future<void> saveCart(List<CartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = items.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(key, jsonList);
  }

  @override
  Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(key);
    if (jsonList == null) return [];
    return jsonList.map((e) => CartItem.fromJson(jsonDecode(e))).toList();
  }
}
