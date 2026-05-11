import 'package:get/get.dart';
import '../model/product.dart';

class CartController extends GetxController {
  final RxList<Product> _cartItems = <Product>[].obs;

  List<Product> get cartItems => _cartItems;

  void addProduct(Product product) {
    _cartItems.add(product);
  }

  void removeProduct(Product product) {
    _cartItems.remove(product);
  }

  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.price);
}