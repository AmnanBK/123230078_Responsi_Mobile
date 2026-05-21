import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  // Rx variabel reaktif
  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final data = await ApiService.fetchProducts();
      products.assignAll(data);

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = e.toString();
    }
  }

  Future<void> refreshProducts() async {
    await fetchProducts();
  }
}
