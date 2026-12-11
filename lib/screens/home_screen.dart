import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'product_detail_screen.dart';
import 'profile_screen.dart';
import 'my_orders_screen.dart';
import 'admin_orders_screen.dart';
import 'wishlist_screen.dart';
import 'login_screen.dart';

const Color appPurple = Color(0xFF6C3CE9);
const Color appPurpleDark = Color(0xFF4A22C4);
const Color appAccent = Color(0xFFFFB400);
const Color appBackground = Color(0xFFF7F5FF);

class Product {
  final int id;
  final String name;
  final String category; // CategoryItem.name ke barabar hona chahiye
  final double price;
  final String imageKeyword;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageKeyword,
  });

  String get imageAsset => 'assets/images/product_$id.jpg';
}

const List<Product> smartBizProducts = [
  // ---------------- Clothes ----------------
  Product(id: 1, name: 'Lawn Unstitched Suit', category: 'Clothes', price: 3500, imageKeyword: 'lawn unstitched suit'),
  Product(id: 2, name: 'Printed Lawn Suit', category: 'Clothes', price: 4200, imageKeyword: 'printed lawn suit'),
  Product(id: 3, name: 'Men Navy Kurta Shalwar', category: 'Clothes', price: 3200, imageKeyword: 'navy kurta shalwar'),
  Product(id: 4, name: 'White Men Kurta Shalwar', category: 'Clothes', price: 2800, imageKeyword: 'white kurta shalwar'),
  Product(id: 5, name: 'Black Abaya', category: 'Clothes', price: 4500, imageKeyword: 'black abaya'),
  Product(id: 6, name: 'Embroidered Black Abaya', category: 'Clothes', price: 5500, imageKeyword: 'embroidered black abaya'),
  Product(id: 7, name: 'Pink Ladies Scarf', category: 'Clothes', price: 900, imageKeyword: 'pink ladies scarf'),
  Product(id: 8, name: 'Silk Hijab', category: 'Clothes', price: 1200, imageKeyword: 'silk hijab'),

  // ---------------- Electronics ----------------
  Product(id: 10, name: 'Silver Smart Watch', category: 'Electronics', price: 6800, imageKeyword: 'silver smart watch'),
  Product(id: 11, name: 'Rose Gold Smart Watch', category: 'Electronics', price: 7200, imageKeyword: 'rose gold smart watch'),
  Product(id: 21, name: 'Wireless Earbuds', category: 'Electronics', price: 3500, imageKeyword: 'wireless earbuds'),
  Product(id: 22, name: 'Bluetooth Speaker', category: 'Electronics', price: 4200, imageKeyword: 'bluetooth speaker'),
  Product(id: 23, name: 'Power Bank 10000mAh', category: 'Electronics', price: 2800, imageKeyword: 'power bank'),

  // ---------------- Grocery ----------------
  Product(id: 24, name: 'Basmati Rice 5 kg', category: 'Grocery', price: 1800, imageKeyword: 'basmati rice'),
  Product(id: 25, name: 'Cooking Oil 3 L', category: 'Grocery', price: 2300, imageKeyword: 'cooking oil bottle'),
  Product(id: 26, name: 'Green Tea 100 Bags', category: 'Grocery', price: 650, imageKeyword: 'green tea bags'),
  Product(id: 27, name: 'Red Lentils (Masoor Daal) 1 kg', category: 'Grocery', price: 400, imageKeyword: 'red lentils masoor daal'),
  Product(id: 28, name: 'Honey 500 g', category: 'Grocery', price: 1200, imageKeyword: 'honey jar'),

  // ---------------- Home & Living ----------------
  Product(id: 29, name: 'Cotton Bed Sheet Set', category: 'Home & Living', price: 3200, imageKeyword: 'cotton bed sheet'),
  Product(id: 30, name: 'Decorative Wall Clock', category: 'Home & Living', price: 1800, imageKeyword: 'wall clock'),
  Product(id: 31, name: 'Ceramic Dinner Set', category: 'Home & Living', price: 6500, imageKeyword: 'ceramic dinner set'),
  Product(id: 32, name: 'Cushion Covers Set', category: 'Home & Living', price: 1500, imageKeyword: 'cushion covers'),
  Product(id: 33, name: 'LED Table Lamp', category: 'Home & Living', price: 2200, imageKeyword: 'led table lamp'),

  // ---------------- Beauty ----------------
  Product(id: 34, name: 'Matte Lipstick Set', category: 'Beauty', price: 1600, imageKeyword: 'matte lipstick set'),
  Product(id: 35, name: 'Rose Face Wash', category: 'Beauty', price: 700, imageKeyword: 'face wash'),
  Product(id: 36, name: 'Eau de Parfum 100 ml', category: 'Beauty', price: 4500, imageKeyword: 'perfume bottle'),
  Product(id: 37, name: 'Moisturizing Face Cream', category: 'Beauty', price: 950, imageKeyword: 'face cream jar'),
  Product(id: 38, name: 'Makeup Brush Set', category: 'Beauty', price: 1300, imageKeyword: 'makeup brush set'),

  // ---------------- Sports ----------------
  Product(id: 16, name: 'Navy Sports Sneakers', category: 'Sports', price: 4200, imageKeyword: 'navy sports sneakers'),
  Product(id: 39, name: 'Football', category: 'Sports', price: 1800, imageKeyword: 'football'),
  Product(id: 40, name: 'Badminton Racket Set', category: 'Sports', price: 2200, imageKeyword: 'badminton racket'),
  Product(id: 41, name: 'Yoga Mat', category: 'Sports', price: 1500, imageKeyword: 'yoga mat'),
  Product(id: 42, name: 'Dumbbell Set 10 kg', category: 'Sports', price: 3800, imageKeyword: 'dumbbell set'),

  // ---------------- Toys ----------------
  Product(id: 43, name: 'Remote Control Car', category: 'Toys', price: 2500, imageKeyword: 'remote control car'),
  Product(id: 44, name: 'Teddy Bear 2 ft', category: 'Toys', price: 1800, imageKeyword: 'teddy bear'),
  Product(id: 45, name: 'Building Blocks Set', category: 'Toys', price: 1900, imageKeyword: 'building blocks'),
  Product(id: 46, name: 'Doll with Dress', category: 'Toys', price: 1400, imageKeyword: 'doll with dress'),
  Product(id: 47, name: 'Puzzle Game Set', category: 'Toys', price: 900, imageKeyword: 'puzzle game'),

  // ---------------- Accessories ----------------
  Product(id: 9, name: 'Stylish Sunglasses', category: 'Accessories', price: 1500, imageKeyword: 'black sunglasses'),
  Product(id: 12, name: 'Brown Leather Handbag', category: 'Accessories', price: 3500, imageKeyword: 'brown leather handbag'),
  Product(id: 13, name: 'Pink Shoulder Handbag', category: 'Accessories', price: 3200, imageKeyword: 'pink shoulder handbag'),
  Product(id: 14, name: 'Brown Leather Wallet', category: 'Accessories', price: 1100, imageKeyword: 'brown leather wallet'),
  Product(id: 19, name: 'Gold Fashion Bracelet', category: 'Accessories', price: 1400, imageKeyword: 'gold fashion bracelet'),
  Product(id: 20, name: 'Brown Leather Belt', category: 'Accessories', price: 1000, imageKeyword: 'brown leather belt'),

  // ---------------- Footwear ----------------
  Product(id: 15, name: 'White Casual Sneakers', category: 'Footwear', price: 3900, imageKeyword: 'white casual sneakers'),
  Product(id: 17, name: 'Ladies Beige Sandals', category: 'Footwear', price: 2200, imageKeyword: 'beige ladies sandals'),
  Product(id: 18, name: 'Brown Casual Shoes', category: 'Footwear', price: 3500, imageKeyword: 'brown casual shoes'),
];

// Product ids shown in the "Featured Products" row.
const List<int> featuredProductIds = [10, 15, 12, 5, 1, 9, 16, 11];

// Category tiles shown on the home screen.
// productCategory = Product.category jis se ye tile match karta hai.
class CategoryItem {
  final String name;
  final IconData icon;
  final Color color;
  final Color background;
  final String? productCategory;

  const CategoryItem({
    required this.name,
    required this.icon,
    required this.color,
    required this.background,
    this.productCategory,
  });
}

const List<CategoryItem> homeCategories = [
  CategoryItem(
    name: 'Electronics',
    icon: Icons.devices,
    color: Color(0xFF2F6FED),
    background: Color(0xFFE3EDFF),
    productCategory: 'Electronics',
  ),
  CategoryItem(
    name: 'Clothes',
    icon: Icons.checkroom,
    color: Color(0xFF1E88E5),
    background: Color(0xFFE1F0FD),
    productCategory: 'Clothes',
  ),
  CategoryItem(
    name: 'Grocery',
    icon: Icons.local_grocery_store,
    color: Color(0xFF2E9E4F),
    background: Color(0xFFE2F5E8),
    productCategory: 'Grocery',
  ),
  CategoryItem(
    name: 'Home & Living',
    icon: Icons.home_outlined,
    color: Color(0xFF3B6FD8),
    background: Color(0xFFE6ECFB),
    productCategory: 'Home & Living',
  ),
  CategoryItem(
    name: 'Beauty',
    icon: Icons.face_retouching_natural,
    color: Color(0xFFD6336C),
    background: Color(0xFFFCE4EC),
    productCategory: 'Beauty',
  ),
  CategoryItem(
    name: 'Sports',
    icon: Icons.sports_soccer,
    color: Color(0xFF2F6FED),
    background: Color(0xFFE3EDFF),
    productCategory: 'Sports',
  ),
  CategoryItem(
    name: 'Toys',
    icon: Icons.toys,
    color: Color(0xFF3B8EE0),
    background: Color(0xFFE3F0FC),
    productCategory: 'Toys',
  ),
  CategoryItem(
    name: 'Accessories',
    icon: Icons.diamond_outlined,
    color: Color(0xFF8E24AA),
    background: Color(0xFFF3E5F5),
    productCategory: 'Accessories',
  ),
  CategoryItem(
    name: 'Footwear',
    icon: Icons.directions_walk,
    color: Color(0xFFEF6C00),
    background: Color(0xFFFFF0E0),
    productCategory: 'Footwear',
  ),
];

class BannerItem {
  final String title;
  final String subtitle;
  final String buttonText;
  final IconData icon; // image na milne par ye icon dikhega
  final String imageAsset;
  final List<Color> colors;

  const BannerItem({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.icon,
    required this.imageAsset,
    required this.colors,
  });
}

const List<BannerItem> homeBanners = [
  BannerItem(
    title: 'Better Products\nBigger Dreams',
    subtitle: 'Shop your favourite products\nand support small businesses.',
    buttonText: 'Shop Now',
    icon: Icons.shopping_bag_outlined,
    imageAsset: 'assets/images/banner_1.png',
    colors: [Color(0xFF3A1FA8), Color(0xFF6C3CE9)],
  ),
  BannerItem(
    title: 'New Arrivals\nin Fashion',
    subtitle: 'Lawn suits, abayas, watches\nand much more.',
    buttonText: 'Explore',
    icon: Icons.checkroom,
    imageAsset: 'assets/images/banner_2.png',
    colors: [Color(0xFF1B5FC4), Color(0xFF4C8DF6)],
  ),
  BannerItem(
    title: 'Shop Smart,\nGrow Together',
    subtitle: 'Quality products at\nprices you will love.',
    buttonText: 'Browse',
    icon: Icons.favorite_outline,
    imageAsset: 'assets/images/banner_3.png',
    colors: [Color(0xFF8E24AA), Color(0xFFD05CE3)],
  ),
];

// Temporary order history stored while the app is running.
class OrderRecord {
  final String customerName;
  final String phone;
  final String city;
  final String address;
  final List<String> productNames;
  final double total;
  final DateTime date;
  final String status;
  final String paymentMethod;

  OrderRecord({
    required this.customerName,
    required this.phone,
    required this.city,
    required this.address,
    required this.productNames,
    required this.total,
    required this.date,
    this.status = 'Pending',
    this.paymentMethod = 'Cash on Delivery',
  });
}

class OrderHistory {
  static final List<OrderRecord> orders = [];
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey allProductsKey = GlobalKey();
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final PageController bannerController = PageController();

  Timer? bannerTimer;
  int bannerIndex = 0;

  String? selectedCategory;
  String searchText = '';

  final Map<int, int> cartItems = {};

  // Wishlist: un products ki ids jin par dil laal hai
  final Set<int> wishlist = {};
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? wishlistSub;

  int get cartCount =>
      cartItems.values.fold(0, (total, quantity) => total + quantity);

  bool get isFiltering => selectedCategory != null || searchText.isNotEmpty;

  List<Product> get filteredProducts {
    String? productCategory;

    if (selectedCategory != null) {
      for (final item in homeCategories) {
        if (item.name == selectedCategory) {
          productCategory = item.productCategory;
        }
      }
    }

    return smartBizProducts.where((product) {
      final matchesCategory = selectedCategory == null ||
          (productCategory != null && product.category == productCategory);

      final matchesSearch =
      product.name.toLowerCase().contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  List<Product> get featuredProducts {
    return featuredProductIds
        .map((id) => smartBizProducts.firstWhere((p) => p.id == id))
        .toList();
  }

  @override
  void initState() {
    super.initState();

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      wishlistSub = FirebaseFirestore.instance
          .collection('wishlists')
          .doc(currentUser.uid)
          .snapshots()
          .listen((snap) {
        final ids = (snap.data()?['productIds'] as List? ?? [])
            .map((e) => (e as num).toInt());

        if (!mounted) return;

        setState(() {
          wishlist
            ..clear()
            ..addAll(ids);
        });
      }, onError: (_) {});
    }

    bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !bannerController.hasClients) return;

      final next = (bannerIndex + 1) % homeBanners.length;

      bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    bannerTimer?.cancel();
    wishlistSub?.cancel();
    bannerController.dispose();
    scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------- cart

  void addToCart(Product product, {int quantity = 1}) {
    if (quantity < 1) return;

    setState(() {
      cartItems[product.id] = (cartItems[product.id] ?? 0) + quantity;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$quantity x ${product.name} added to cart'),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.green,
        ),
      );
  }

  void removeOneFromCart(Product product) {
    setState(() {
      final quantity = cartItems[product.id] ?? 0;

      if (quantity <= 1) {
        cartItems.remove(product.id);
      } else {
        cartItems[product.id] = quantity - 1;
      }
    });
  }

  // Cart se poora item hata do (chahe quantity kitni bhi ho)
  void removeFromCart(Product product) {
    setState(() => cartItems.remove(product.id));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} removed from cart'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  // Dil par tap: wishlist mein add / remove
  void toggleWishlist(Product product) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Please login first.')),
        );
      return;
    }

    final adding = !wishlist.contains(product.id);

    // Foran screen par badlo
    setState(() {
      if (adding) {
        wishlist.add(product.id);
      } else {
        wishlist.remove(product.id);
      }
    });

    // Phir background mein Firebase mein save karo
    FirebaseFirestore.instance.collection('wishlists').doc(user.uid).set({
      'productIds': adding
          ? FieldValue.arrayUnion([product.id])
          : FieldValue.arrayRemove([product.id]),
    }, SetOptions(merge: true)).catchError((e) {
      if (!mounted) return;

      // Save na ho saka to wapas purani halat
      setState(() {
        if (adding) {
          wishlist.remove(product.id);
        } else {
          wishlist.add(product.id);
        }
      });

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Wishlist save nahi hui: $e')));
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            adding ? 'Added to wishlist' : 'Removed from wishlist',
          ),
          duration: const Duration(milliseconds: 900),
        ),
      );
  }

  void openWishlist() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WishlistScreen(
          onAddToCart: addToCart,
          onOpenDetails: openProductDetails,
        ),
      ),
    );
  }

  void openProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          productName: product.name,
          category: product.category,
          price: product.price,
          imageAsset: product.imageAsset,
          onAddToCart: (quantity) {
            addToCart(product, quantity: quantity);
          },
          onBuyNow: (quantity) {
            buyNow(product, quantity: quantity);
          },
        ),
      ),
    );
  }

  void openCheckout(List<Product> products, {bool clearCart = false}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutScreen(
          products: products,
          onOrderPlaced: () {
            if (clearCart) {
              setState(() => cartItems.clear());
            }
          },
        ),
      ),
    );
  }

  void buyNow(Product product, {int quantity = 1}) {
    final orderProducts = List<Product>.generate(quantity, (_) => product);
    openCheckout(orderProducts);
  }

  void openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CartScreen(
          products: smartBizProducts,
          initialCart: Map<int, int>.from(cartItems),
          onIncrease: addToCart,
          onDecrease: removeOneFromCart,
          onRemove: removeFromCart,
          onCheckout: () {
            final orderProducts = <Product>[];

            for (final entry in cartItems.entries) {
              final product =
              smartBizProducts.firstWhere((p) => p.id == entry.key);

              for (int i = 0; i < entry.value; i++) {
                orderProducts.add(product);
              }
            }

            if (orderProducts.isNotEmpty) {
              openCheckout(orderProducts, clearCart: true);
            }
          },
        ),
      ),
    );
  }

  void openOrders() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MyOrdersScreen()),
    );
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  void openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          onMyOrders: openOrders,
          onMyCart: openCart,
          onMyWishlist: openWishlist,
          onLogout: logout,
        ),
      ),
    );
  }

  // ------------------------------------------------------------ helpers

  void selectCategory(String? name) {
    setState(() => selectedCategory = name);

    if (scrollController.hasClients) {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void clearFilters() {
    searchController.clear();
    FocusScope.of(context).unfocus();
    setState(() {
      searchText = '';
      selectedCategory = null;
    });
  }

  void scrollToAllProducts() {
    final ctx = allProductsKey.currentContext;

    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  void showCategoriesSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'All Categories',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 0.85,
                  children: homeCategories.map((item) {
                    return buildCategoryTile(
                      item,
                      onTap: () {
                        Navigator.pop(sheetContext);
                        selectCategory(item.name);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget cartIcon({double size = 26}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(Icons.shopping_cart_outlined, size: size),
        if (cartCount > 0)
          Positioned(
            right: -8,
            top: -8,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: appAccent,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text(
                '$cartCount',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: appBackground,
      drawer: buildDrawer(),
      bottomNavigationBar: buildBottomNav(),
      body: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          children: [
            buildHeader(),
            if (isFiltering)
              buildResults()
            else ...[
              buildBanner(),
              buildCategories(),
              buildFeatured(),
              buildAllProducts(),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [appPurpleDark, appPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 18),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Menu',
                    onPressed: () => scaffoldKey.currentState?.openDrawer(),
                    icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Smart',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Text(
                    'Biz',
                    style: TextStyle(
                      color: appAccent,
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Notifications',
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text('No new notifications'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                    },
                    icon: const Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Shopping Cart',
                    onPressed: openCart,
                    icon: IconTheme(
                      data: const IconThemeData(color: Colors.white),
                      child: cartIcon(size: 28),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() => searchText = value);
                  },
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search for products...',
                    hintStyle: const TextStyle(fontSize: 14),
                    prefixIcon: const Icon(Icons.search, color: appPurple),
                    suffixIcon: searchText.isNotEmpty
                        ? IconButton(
                      onPressed: () {
                        searchController.clear();
                        setState(() => searchText = '');
                      },
                      icon: const Icon(Icons.close),
                    )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 0),
      child: Column(
        children: [
          SizedBox(
            height: 165,
            child: PageView.builder(
              controller: bannerController,
              itemCount: homeBanners.length,
              onPageChanged: (index) => setState(() => bannerIndex = index),
              itemBuilder: (context, index) {
                final banner = homeBanners[index];

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.fromLTRB(18, 16, 10, 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      colors: banner.colors,
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              banner.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                height: 1.2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              banner.subtitle,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11.5,
                                height: 1.35,
                              ),
                            ),
                            const Spacer(),
                            SizedBox(
                              height: 32,
                              child: ElevatedButton(
                                onPressed: scrollToAllProducts,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: appAccent,
                                  foregroundColor: Colors.black87,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  banner.buttonText,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 5,
                        child: Image.asset(
                          banner.imageAsset,
                          fit: BoxFit.contain,
                          alignment: Alignment.centerRight,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Icon(
                                banner.icon,
                                size: 90,
                                color: Colors.white.withOpacity(0.85),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(homeBanners.length, (index) {
              final active = index == bannerIndex;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: active ? 18 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: active ? appPurple : Colors.black26,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget buildCategoryTile(CategoryItem item, {required VoidCallback onTap}) {
    final selected = selectedCategory == item.name;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: item.background,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? appPurple : Colors.transparent,
                width: 2,
              ),
            ),
            child: Icon(item.icon, color: item.color, size: 28),
          ),
          const SizedBox(height: 6),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: selected ? FontWeight.bold : FontWeight.w600,
              color: selected ? appPurple : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategories() {
    final tiles = <Widget>[
      ...homeCategories.map(
            (item) => buildCategoryTile(
          item,
          onTap: () => selectCategory(item.name),
        ),
      ),
      InkWell(
        onTap: showCategoriesSheet,
        borderRadius: BorderRadius.circular(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 29,
              backgroundColor: Color(0xFFE8E8F0),
              child: Icon(Icons.more_horiz, color: Colors.black87, size: 28),
            ),
            SizedBox(height: 6),
            Text(
              'More',
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 16, 10, 0),
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 0.85,
        children: tiles,
      ),
    );
  }

  Widget sectionTitle(String title, {String? actionText, VoidCallback? onAction}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          if (actionText != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                actionText,
                style: const TextStyle(
                  color: appPurple,
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildFeatured() {
    final items = featuredProducts;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        sectionTitle(
          'Featured Products',
          actionText: 'See All',
          onAction: scrollToAllProducts,
        ),
        SizedBox(
          height: 205,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];

              return FeaturedProductCard(
                product: product,
                onTap: () => openProductDetails(product),
                onAdd: () => addToCart(product),
                isWishlisted: wishlist.contains(product.id),
                onToggleWishlist: () => toggleWishlist(product),
              );
            },
          ),
        ),
      ],
    );
  }

  // FIX: childAspectRatio ki jagah mainAxisExtent (fixed card height)
  Widget productGrid(List<Product> products) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 350, // agar phir bhi overflow aaye to 370 kar do
      ),
      itemBuilder: (context, index) {
        final product = products[index];

        return ProductCard(
          product: product,
          onAddToCart: () => addToCart(product),
          onPlaceOrder: () => buyNow(product),
          onOpenDetails: () => openProductDetails(product),
          isWishlisted: wishlist.contains(product.id),
          onToggleWishlist: () => toggleWishlist(product),
        );
      },
    );
  }

  Widget buildAllProducts() {
    return Column(
      key: allProductsKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        sectionTitle('All Products'),
        productGrid(smartBizProducts),
      ],
    );
  }

  Widget buildResults() {
    final products = filteredProducts;
    final title = selectedCategory ?? 'Search Results';

    final categoryHasNoProducts = selectedCategory != null &&
        homeCategories.any(
              (c) => c.name == selectedCategory && c.productCategory == null,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${products.length} products',
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: clearFilters,
                icon: const Icon(Icons.close, size: 18),
                label: const Text('Clear'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (products.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
            child: Center(
              child: Column(
                children: [
                  Icon(
                    categoryHasNoProducts
                        ? Icons.hourglass_empty
                        : Icons.search_off,
                    size: 70,
                    color: appPurple,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    categoryHasNoProducts
                        ? 'No products in $selectedCategory yet'
                        : 'No products found',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    categoryHasNoProducts
                        ? 'New products are coming soon.'
                        : 'Try a different keyword.',
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          )
        else
          productGrid(products),
      ],
    );
  }

  Widget buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: appPurple,
      unselectedItemColor: Colors.black54,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      onTap: (index) {
        switch (index) {
          case 0:
            clearFilters();
            if (scrollController.hasClients) {
              scrollController.animateTo(
                0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
              );
            }
            break;
          case 1:
            showCategoriesSheet();
            break;
          case 2:
            openCart();
            break;
          case 3:
            openOrders();
            break;
          case 4:
            openProfile();
            break;
        }
      },
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_outlined),
          activeIcon: Icon(Icons.grid_view),
          label: 'Categories',
        ),
        BottomNavigationBarItem(
          icon: cartIcon(),
          label: 'Cart',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long_outlined),
          activeIcon: Icon(Icons.receipt_long),
          label: 'Orders',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget buildDrawer() {
    final user = FirebaseAuth.instance.currentUser;
    final email = user?.email ?? 'Guest';

    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 24,
              20,
              22,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [appPurpleDark, appPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 34, color: appPurple),
                ),
                const SizedBox(height: 12),
                Row(
                  children: const [
                    Text(
                      'Smart',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Biz',
                      style: TextStyle(
                        color: appAccent,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
              clearFilters();
            },
          ),
          ListTile(
            leading: const Icon(Icons.grid_view_outlined),
            title: const Text('Categories'),
            onTap: () {
              Navigator.pop(context);
              showCategoriesSheet();
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart_outlined),
            title: const Text('My Cart'),
            onTap: () {
              Navigator.pop(context);
              openCart();
            },
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text('My Orders'),
            onTap: () {
              Navigator.pop(context);
              openOrders();
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('My Profile'),
            onTap: () {
              Navigator.pop(context);
              openProfile();
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: const Text('My Wishlist'),
            onTap: () {
              Navigator.pop(context);
              openWishlist();
            },
          ),
          if (isAdminUser(user))
            ListTile(
              leading: const Icon(
                Icons.admin_panel_settings_outlined,
                color: appPurple,
              ),
              title: const Text('Admin Orders'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminOrdersScreen(),
                  ),
                );
              },
            ),
          const Spacer(),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              logout();
            },
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ],
      ),
    );
  }
}

// Small card used in the horizontal "Featured Products" row.
class FeaturedProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAdd;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;

  const FeaturedProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAdd,
    required this.isWishlisted,
    required this.onToggleWishlist,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12, bottom: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 112,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      product.imageAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: const Color(0xFFEDE7FA),
                          child: const Center(
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              size: 40,
                              color: appPurple,
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: WishlistHeart(
                        active: isWishlisted,
                        onTap: onToggleWishlist,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Rs. ${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: appPurple,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: onAdd,
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: appPurple,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.white,
                              size: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// FIX: image Expanded hai, neeche ka hissa apni zaroorat ke mutabiq height leta hai
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;
  final VoidCallback onPlaceOrder;
  final VoidCallback onOpenDetails;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
    required this.onPlaceOrder,
    required this.onOpenDetails,
    required this.isWishlisted,
    required this.onToggleWishlist,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        onTap: onOpenDetails,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image bachi hui saari jagah le legi
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    product.imageAsset,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFEDE7FA),
                        child: const Center(
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 55,
                            color: appPurple,
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: WishlistHeart(
                      active: isWishlisted,
                      onTap: onToggleWishlist,
                    ),
                  ),
                ],
              ),
            ),
            // Neeche ka hissa apni zaroorat ke mutabiq height lega
            Padding(
              padding: const EdgeInsets.fromLTRB(9, 7, 9, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2 lines ki jagah hamesha reserve, taake sab cards barabar rahein
                  SizedBox(
                    height: 36,
                    child: Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    product.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rs. ${product.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: appPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 31,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onAddToCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appPurple,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                      ),
                      child: const Text(
                        'Add to Cart',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    height: 31,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onPlaceOrder,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: appPurple,
                        side: const BorderSide(color: appPurple),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Text(
                        'Place Order',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatefulWidget {
  final List<Product> products;
  final Map<int, int> initialCart;
  final void Function(Product) onIncrease;
  final void Function(Product) onDecrease;
  final void Function(Product) onRemove;
  final VoidCallback onCheckout;

  const CartScreen({
    super.key,
    required this.products,
    required this.initialCart,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
    required this.onCheckout,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late Map<int, int> items;

  @override
  void initState() {
    super.initState();
    items = Map<int, int>.from(widget.initialCart);
  }

  double get total {
    double amount = 0;

    for (final entry in items.entries) {
      final product = widget.products.firstWhere((p) => p.id == entry.key);
      amount += product.price * entry.value;
    }

    return amount;
  }

  @override
  Widget build(BuildContext context) {
    final entries = items.entries.toList();

    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('My Shopping Cart'),
        backgroundColor: appPurple,
        foregroundColor: Colors.white,
      ),
      body: items.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.remove_shopping_cart,
              size: 75,
              color: appPurple,
            ),
            SizedBox(height: 12),
            Text(
              'Your cart is empty',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('Add products to see them here.'),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                final product =
                widget.products.firstWhere((p) => p.id == entry.key);

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(9),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(9),
                          child: Image.asset(
                            product.imageAsset,
                            width: 75,
                            height: 75,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 75,
                                height: 75,
                                color: Colors.deepPurple.shade50,
                                child: const Icon(
                                  Icons.shopping_bag,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Rs. ${product.price.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  color: appPurple,
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    onPressed: () {
                                      setState(() {
                                        if (entry.value <= 1) {
                                          items.remove(entry.key);
                                        } else {
                                          items[entry.key] =
                                              entry.value - 1;
                                        }
                                      });
                                      widget.onDecrease(product);
                                    },
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                  ),
                                  Text('${entry.value}'),
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    onPressed: () {
                                      setState(() {
                                        items[entry.key] =
                                            entry.value + 1;
                                      });
                                      widget.onIncrease(product);
                                    },
                                    icon: const Icon(
                                      Icons.add_circle_outline,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            IconButton(
                              tooltip: 'Remove from cart',
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                setState(() => items.remove(entry.key));
                                widget.onRemove(product);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                            ),
                            Text(
                              'Rs. ${(product.price * entry.value).toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Rs. ${total.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 18,
                        color: appPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: widget.onCheckout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Place Order'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Flat shipping charges (checkout screen mein use hote hain)
const double shippingFee = 150;

class CheckoutScreen extends StatefulWidget {
  final List<Product> products;
  final VoidCallback onOrderPlaced;

  const CheckoutScreen({
    super.key,
    required this.products,
    required this.onOrderPlaced,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String? _name;
  String? _phone;
  String? _city;
  String? _address;

  String _paymentMethod = 'Cash on Delivery';
  bool _placing = false;

  bool get hasAddress =>
      _name != null && _phone != null && _city != null && _address != null;

  double get itemsTotal =>
      widget.products.fold<double>(0, (sum, product) => sum + product.price);

  double get total => itemsTotal + shippingFee;

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _openAddressSheet() async {
    final result = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => _AddressSheet(
        name: _name ?? FirebaseAuth.instance.currentUser?.displayName ?? '',
        phone: _phone ?? '',
        city: _city ?? '',
        address: _address ?? '',
      ),
    );

    if (result == null) return;

    setState(() {
      _name = result['name'];
      _phone = result['phone'];
      _city = result['city'];
      _address = result['address'];
    });
  }

  void _selectPayment(String method, bool available) {
    if (!available) {
      _showMessage('$method is coming soon. Please use Cash on Delivery.');
      return;
    }

    setState(() => _paymentMethod = method);
  }

  Future<void> _placeOrder() async {
    if (!hasAddress) {
      _showMessage('Please add a delivery address first.');
      _openAddressSheet();
      return;
    }

    if (_placing) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _showMessage('Please login first.');
      return;
    }

    setState(() => _placing = true);

    try {
      final now = DateTime.now();
      final orderNumber =
          'SB${now.millisecondsSinceEpoch.toString().substring(6)}';

      await FirebaseFirestore.instance.collection('orders').doc().set({
        'userId': user.uid,
        'orderNumber': orderNumber,
        'customerName': _name,
        'phone': _phone,
        'city': _city,
        'address': _address,
        'productIds': widget.products.map((p) => p.id).toList(),
        'productNames': widget.products.map((p) => p.name).toList(),
        'itemsTotal': itemsTotal,
        'shipping': shippingFee,
        'total': total,
        'paymentMethod': _paymentMethod,
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 5));
    } on TimeoutException {
      // Order phone mein save ho chuka hai aur Firestore background mein
      // server par bhej dega. Server ke jawab ka intezar nahi karna.
    } catch (e) {
      if (!mounted) return;
      setState(() => _placing = false);
      _showMessage('Order place nahi hua: $e');
      return;
    }

    if (!mounted) return;

    widget.onOrderPlaced();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OrderConfirmationScreen(
          customerName: _name!,
          phone: _phone!,
          city: _city!,
          address: _address!,
          products: widget.products,
          total: total,
          paymentMethod: _paymentMethod,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: appPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
        children: [
          // ---------- 1. Delivery address ----------
          _sectionHeader(
            1,
            'Delivery Address',
            trailing: GestureDetector(
              onTap: _openAddressSheet,
              child: Text(
                hasAddress ? 'Change' : '+ Add New Address',
                style: const TextStyle(
                  color: appPurple,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ),
          ),
          _addressCard(),

          const SizedBox(height: 22),

          // ---------- 2. Payment method ----------
          _sectionHeader(2, 'Payment Method'),
          _paymentOption(
            title: 'Cash on Delivery',
            subtitle: 'Pay when you receive',
            available: true,
          ),

          const SizedBox(height: 14),

          // ---------- 3. Order summary ----------
          _sectionHeader(3, 'Order Summary'),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: _boxDecoration(),
            child: Column(
              children: [
                _summaryRow(
                  'Items (${widget.products.length})',
                  'Rs. ${itemsTotal.toStringAsFixed(0)}',
                ),
                const SizedBox(height: 8),
                _summaryRow(
                  'Shipping',
                  'Rs. ${shippingFee.toStringAsFixed(0)}',
                ),
                const Divider(height: 26),
                _summaryRow(
                  'Total',
                  'Rs. ${total.toStringAsFixed(0)}',
                  bold: true,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _placing ? null : _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: appPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _placing
                    ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
                    : const Text(
                  'Place Order',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------ widgets

  BoxDecoration _boxDecoration({Color? borderColor, double borderWidth = 1}) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: borderColor ?? const Color(0xFFE3E0F0),
        width: borderWidth,
      ),
    );
  }

  Widget _sectionHeader(int number, String title, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 11,
            backgroundColor: appPurpleDark,
            child: Text(
              '$number',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _addressCard() {
    return InkWell(
      onTap: _openAddressSheet,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: _boxDecoration(),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: appPurple.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.location_on, color: appPurple, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: hasAddress
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _name!,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '$_address, $_city',
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _phone!,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              )
                  : const Text(
                'Tap to add your delivery address',
                style: TextStyle(color: Colors.black54, fontSize: 14),
              ),
            ),
            const Icon(Icons.chevron_right, color: appPurple),
          ],
        ),
      ),
    );
  }

  Widget _paymentOption({
    required String title,
    required String subtitle,
    required bool available,
  }) {
    final selected = _paymentMethod == title;

    return InkWell(
      onTap: () => _selectPayment(title, available),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: _boxDecoration(
          borderColor: selected ? appPurple : null,
          borderWidth: selected ? 1.6 : 1,
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? appPurple : Colors.grey,
              size: 26,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: available ? Colors.black87 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    final style = TextStyle(
      fontSize: bold ? 19 : 14,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      color: bold ? Colors.black87 : Colors.black54,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(
          value,
          style: bold ? style.copyWith(color: appPurple) : style,
        ),
      ],
    );
  }
}

// Bottom sheet jisme customer apna delivery address likhta hai.
class _AddressSheet extends StatefulWidget {
  final String name;
  final String phone;
  final String city;
  final String address;

  const _AddressSheet({
    required this.name,
    required this.phone,
    required this.city,
    required this.address,
  });

  @override
  State<_AddressSheet> createState() => _AddressSheetState();
}

class _AddressSheetState extends State<_AddressSheet> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController cityController;
  late final TextEditingController addressController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    phoneController = TextEditingController(text: widget.phone);
    cityController = TextEditingController(text: widget.city);
    addressController = TextEditingController(text: widget.address);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    cityController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void save() {
    if (!formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'phone': phoneController.text.trim(),
      'city': cityController.text.trim(),
      'address': addressController.text.trim(),
    });
  }

  Widget field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        alignLabelWithHint: maxLines > 1,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        18,
        18,
        MediaQuery.of(context).viewInsets.bottom + 18,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Delivery Address',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              field(
                controller: nameController,
                label: 'Full Name',
                icon: Icons.person,
                validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter your name' : null,
              ),
              const SizedBox(height: 12),
              field(
                controller: phoneController,
                label: 'Phone Number',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Enter phone number';
                  }
                  if (v.trim().length < 10) {
                    return 'Enter a valid phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              field(
                controller: cityController,
                label: 'City',
                icon: Icons.location_city,
                validator: (v) =>
                v == null || v.trim().isEmpty ? 'Enter your city' : null,
              ),
              const SizedBox(height: 12),
              field(
                controller: addressController,
                label: 'Complete Address',
                icon: Icons.home,
                maxLines: 3,
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Enter your complete address'
                    : null,
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Address',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderConfirmationScreen extends StatelessWidget {
  final String customerName;
  final String phone;
  final String city;
  final String address;
  final List<Product> products;
  final double total;
  final String paymentMethod;

  const OrderConfirmationScreen({
    super.key,
    required this.customerName,
    required this.phone,
    required this.city,
    required this.address,
    required this.products,
    required this.total,
    this.paymentMethod = 'Cash on Delivery',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Order Confirmation'),
        automaticallyImplyLeading: false,
        backgroundColor: appPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 85,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Order Placed Successfully!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Thank you for shopping with SmartBiz.',
                    textAlign: TextAlign.center,
                  ),
                  const Divider(height: 30),
                  _detail('Customer', customerName),
                  _detail('Phone', phone),
                  _detail('City', city),
                  _detail('Address', address),
                  _detail('Products', '${products.length} item(s)'),
                  _detail('Payment', paymentMethod),
                  _detail(
                    'Total Amount',
                    'Rs. ${total.toStringAsFixed(0)}',
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeScreen(),
                          ),
                              (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appPurple,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Continue Shopping'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _detail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const Text(': '),
          Expanded(flex: 3, child: Text(value)),
        ],
      ),
    );
  }
}