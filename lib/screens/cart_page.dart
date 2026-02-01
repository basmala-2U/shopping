import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../model/product.dart';
import '../core/local_storage.dart';

class CartPage extends StatefulWidget {

  // callback to update cart badge or counter
  final VoidCallback? onCartUpdate;

  const CartPage({super.key, this.onCartUpdate});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  // map to store product id and quantity
  Map<int, int> cart = {};

  @override
  void initState() {
    super.initState();

    // load saved cart when page opens
    _loadCart();
  }

  // get cart from local storage
  Future<void> _loadCart() async {
    final loadedCart = await LocalStorage.getCart();

    setState(() {
      cart = loadedCart;
    });
  }

  // increase product quantity
  void _increaseQuantity(int productId) async {
    setState(() {
      cart[productId] = (cart[productId] ?? 0) + 1;
    });

    // save changes
    await LocalStorage.saveCart(cart);

    // notify parent widget
    widget.onCartUpdate?.call();
  }

  // decrease product quantity
  void _decreaseQuantity(int productId) async {
    setState(() {

      // do not go below 1
      if (cart[productId] != null && cart[productId]! > 1) {
        cart[productId] = cart[productId]! - 1;
      }

    });

    await LocalStorage.saveCart(cart);
    widget.onCartUpdate?.call();
  }

  // remove product from cart
  void _removeFromCart(int productId) async {
    setState(() {
      cart.remove(productId);
    });

    await LocalStorage.saveCart(cart);
    widget.onCartUpdate?.call();
  }

  // calculate subtotal price
  double get _subtotal {
    double total = 0;

    cart.forEach((productId, quantity) {

      // get product by id
      final product = products.firstWhere((p) => p.id == productId);

      total += product.price * quantity;
    });

    return total;
  }

  // shipping cost
  double get _shipping => cart.isEmpty ? 0 : 12.50;

  // final total
  double get _total => _subtotal + _shipping;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // main background
      backgroundColor: Colors.white,

      // top app bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        // page title
        title: Column(
          children: [

            // cart title
            Text(
              'My Cart',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            // number of items
            Text(
              '${cart.length} Items',
              style: TextStyle(
                color: AppColors.textLight,
                fontSize: 14,
              ),
            ),
          ],
        ),

        centerTitle: true,
      ),

      // main page content
      body: cart.isEmpty

      // show empty cart message
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // empty cart icon
            Icon(
              Icons.shopping_cart_outlined,
              size: 100,
              color: Colors.grey[300],
            ),

            const SizedBox(height: 20),

            // empty text
            Text(
              'the cart is empty',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textLight,
              ),
            ),

            const SizedBox(height: 10),

          ],
        ),
      )

      // show cart content
          : Column(
        children: [

          // product list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cart.length,

              itemBuilder: (context, index) {

                // get product id
                final productId = cart.keys.elementAt(index);

                // get quantity
                final quantity = cart[productId]!;

                // get product data
                final product =
                products.firstWhere((p) => p.id == productId);

                return _buildCartItem(product, quantity);
              },
            ),
          ),

          // invoice summary
          Container(
            padding: const EdgeInsets.all(20),

            // rounded top design
            decoration: BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),

            child: Column(
              children: [

                // subtotal
                _buildPriceRow('Sub total :', _subtotal),

                const SizedBox(height: 10),

                // shipping
                _buildPriceRow('Shipping :', _shipping),

                const SizedBox(height: 10),

                Divider(color: Colors.grey[300]),

                const SizedBox(height: 10),

                // total
                _buildPriceRow('Bag Total :', _total, isTotal: true),

                const SizedBox(height: 20),

                // checkout button
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {},

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: const Text(
                      'Checkout',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // build single cart item
  Widget _buildCartItem(Product product, int quantity) {
    return Container(

      // spacing between items
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(12),

      // item background
      decoration: BoxDecoration(
        color: AppColors.secondaryColor,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Row(
        children: [

          // product image
          Container(
            width: 80,
            height: 80,

            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),

              child: Image.network(
                'https://m.media-amazon.com/images/I/71Wbn0u1sQL._AC_UY1000_.jpg',
                fit: BoxFit.cover,

                // show loading indicator
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;

                  return const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                },

                // show error icon if image fails
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.broken_image,
                    color: Colors.grey[400],
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 12),

          // product info section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // name and size
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),

                    Text(
                      product.size,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // price section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          '£${product.price.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),

                      ],
                    ),

                    // quantity controls
                    Row(
                      children: [

                        // increase button
                        _buildQuantityButton(
                          Icons.add,
                              () => _increaseQuantity(product.id),
                        ),

                        // quantity text
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),

                          child: Text(
                            '$quantity',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),

                        // decrease button
                        _buildQuantityButton(
                          Icons.remove,
                              () => _decreaseQuantity(product.id),
                        ),

                        const SizedBox(width: 12),

                        // delete button
                        GestureDetector(
                          onTap: () => _removeFromCart(product.id),

                          child: Icon(
                            Icons.delete_outline,
                            color: AppColors.primaryColor,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // build plus and minus button
  Widget _buildQuantityButton(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,

      child: Container(
        padding: const EdgeInsets.all(4),

        // circle design
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey[300]!),
        ),

        child: Icon(
          icon,
          size: 18,
          color: AppColors.textDark,
        ),
      ),
    );
  }

  // build price row
  Widget _buildPriceRow(String label, double price, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        // label text
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.textDark : AppColors.textLight,
          ),
        ),

        // price text
        Text(
          '£ ${price.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
