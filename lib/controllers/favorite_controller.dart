import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/product_model.dart';

class FavoriteController extends GetxController {
  late Box<Product> favoriteBox;
  final RxList<Product> favorites = <Product>[].obs;
  VoidCallback? _boxListener;

  @override
  void onInit() {
    super.onInit();
    favoriteBox = Hive.box<Product>('favoriteBox');
    _loadFavorites();

    _boxListener = () {
      _loadFavorites();
    };
    favoriteBox.listenable().addListener(_boxListener!);
  }

  @override
  void onClose() {
    final listener = _boxListener;
    if (listener != null) {
      favoriteBox.listenable().removeListener(listener);
    }
    super.onClose();
  }

  void _loadFavorites() {
    favorites.assignAll(favoriteBox.values.toList());
  }

  bool isFavorite(int productId) {
    return favoriteBox.containsKey(productId);
  }

  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product.id)) {
      await favoriteBox.delete(product.id);
      Get.snackbar(
        'Removed',
        '${product.name} removed from favorites',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } else {
      await favoriteBox.put(product.id, product);
      Get.snackbar(
        'Added',
        '${product.name} added to favorites',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
    _loadFavorites();
  }

  Future<void> removeFavorite(int productId) async {
    if (favoriteBox.containsKey(productId)) {
      final product = favoriteBox.get(productId);
      await favoriteBox.delete(productId);
      Get.snackbar(
        'Removed',
        '${product?.name ?? 'Product'} removed from favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      _loadFavorites();
    }
  }
}
