import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../model/product.dart';
import '../core/local_storage.dart';

// home screen widget
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // store favorite product ids
  List<int> favorites = [];

  @override
  void initState() {
    super.initState();

    // load favorites when page starts
    _loadFavorites();
  }

  // get favorites from local storage
  Future<void> _loadFavorites() async {
    final loadedFavorites = await LocalStorage.getFavorites();

    setState(() {
      favorites = loadedFavorites;
    });
  }

  // add or remove product from favorites
  void _toggleFavorite(int productId) async {
    setState(() {

      // if already favorite remove it
      if (favorites.contains(productId)) {
        favorites.remove(productId);
      }

      // if not favorite add it
      else {
        favorites.add(productId);
      }
    });

    // save updated favorites
    await LocalStorage.saveFavorites(favorites);
  }

  // add product to cart
  Future<void> _addToCart(int productId) async {

    // get saved cart
    final cart = await LocalStorage.getCart();

    // if product exists increase quantity
    if (cart.containsKey(productId)) {
      cart[productId] = cart[productId]! + 1;
    }

    // if new product add it with quantity 1
    else {
      cart[productId] = 1;
    }

    // save cart again
    await LocalStorage.saveCart(cart);


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // page background color
      backgroundColor: Colors.white,

      body: SafeArea(
        child: ListView(

          // add space around content
          padding: const EdgeInsets.all(16),

          children: [

            //  header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                // welcome text
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello,',
                      style: TextStyle(
                        fontSize: 18,
                        color: AppColors.textLight,
                      ),
                    ),

                    Text(
                      'Brie Larson',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),

                // profile icon
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.secondaryColor,
                  child: Icon(
                    Icons.person,
                    size: 35,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            //products grid
            GridView.builder(
              // allow grid inside listview
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 items per row
                childAspectRatio: 0.75,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),

              // number of products
              itemCount: products.length,

              // build each product card
              itemBuilder: (context, index) {

                final product = products[index];

                // check if product is favorite
                final isFavorite = favorites.contains(product.id);

                return _buildProductCard(product, isFavorite);
              },
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }


  // build single product card
  Widget _buildProductCard(Product product, bool isFavorite) {
    return GestureDetector(

      // add product to cart when pressed
      onTap: () => _addToCart(product.id),

      child: Container(

        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(15),
        ),

        child: Stack(
          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // product image
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),

                      child: Image.network(
                        'https://static.zara.net/assets/public/3b4c/2e1b/973248629f66/68c86933b041/03918550800-e1/03918550800-e1.jpg?ts=1768217562991&w=1320',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,

                        // show loading while image downloads
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;

                          return const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          );
                        },

                        // show icon if image fails
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.broken_image,
                            size: 40,
                            color: Colors.grey[400],
                          );
                        },
                      ),
                    ),
                  ),
                ),


                // product name and price
                Padding(
                  padding: const EdgeInsets.all(10.0),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(
                        product.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textDark,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        '£${product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // favorite heart button
            Positioned(
              top: 8,
              right: 8,

              child: GestureDetector(

                // toggle favorite when pressed
                onTap: () => _toggleFavorite(product.id),

                child: Container(
                  padding: const EdgeInsets.all(6),

                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),

                  child: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,

                    color: isFavorite ? Colors.red : Colors.grey,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
