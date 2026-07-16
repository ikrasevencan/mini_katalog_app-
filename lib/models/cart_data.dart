import 'product.dart';

// Sepetteki tek bir satırı temsil eder: hangi ürün, kaç adet.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;
}

// Sepetteki tüm satırları tutan global liste (basit state simülasyonu).
final List<CartItem> cartItems = [];

// Bir ürünü sepete ekler.
// Ürün sepette zaten varsa adedini 1 artırır, yoksa yeni bir satır oluşturur.
void addToCart(Product product) {
  final index =
      cartItems.indexWhere((item) => item.product.id == product.id);

  if (index >= 0) {
    cartItems[index].quantity++;
  } else {
    cartItems.add(CartItem(product: product));
  }
}