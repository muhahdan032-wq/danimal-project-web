import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color ink = Color(0xFF202A24);
const Color forest = Color(0xFF285A43);
const Color cream = Color(0xFFF8F7F1);
const Color orange = Color(0xFFFF9C58);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Danimal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: forest,
          primary: forest,
          surface: cream,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const DanimalShell(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({required this.onLogin, super.key});

  final ValueChanged<String> onLogin;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onLogin(_emailController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(26),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: forest,
                        borderRadius: BorderRadius.circular(23),
                      ),
                      child: const Icon(
                        Icons.pets_rounded,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'danimal',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: ink,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Sahabat terbaik anabulmu',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF788078), fontSize: 13),
                  ),
                  const SizedBox(height: 38),
                  const Text(
                    'Selamat datang!',
                    style: TextStyle(
                      color: ink,
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Masuk untuk mengurus kebutuhan anabulmu.',
                    style: TextStyle(color: Color(0xFF788078), fontSize: 12),
                  ),
                  const SizedBox(height: 22),
                  TextFormField(
                    key: const ValueKey('login-email'),
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'nama@email.com',
                      prefixIcon: const Icon(Icons.email_outlined),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      final email = value?.trim() ?? '';
                      if (!RegExp(
                        r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                      ).hasMatch(email)) {
                        return 'Masukkan alamat email yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 13),
                  TextFormField(
                    key: const ValueKey('login-password'),
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: 'Kata sandi',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if ((value ?? '').length < 6) {
                        return 'Kata sandi minimal 6 karakter';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: forest,
                      minimumSize: const Size(0, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Masuk',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Mode demo: gunakan email valid dan kata sandi minimal 6 karakter. '
                    'Autentikasi belum terhubung ke server.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF858B84),
                      fontSize: 10,
                      height: 1.4,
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
}

class PetProduct {
  const PetProduct({
    required this.name,
    required this.description,
    required this.detailDescription,
    required this.price,
    required this.stock,
    required this.image,
    required this.category,
  });

  final String name;
  final String description;
  final String detailDescription;
  final int price;
  final int stock;
  final String image;
  final String category;
}

const List<PetProduct> products = [
  PetProduct(
    name: 'Pawfect Adult',
    description: 'Makanan kucing · 1 kg',
    detailDescription:
        'Makanan kering bernutrisi untuk kucing dewasa. Dikemas dalam ukuran 1 kg dan cocok untuk menemani kebutuhan makan harian anabul.',
    price: 89000,
    stock: 24,
    image:
        'https://images.unsplash.com/photo-1589924691995-400dc9ecc119?w=600&auto=format&fit=crop&q=80',
    category: 'Makanan',
  ),
  PetProduct(
    name: 'Kalung Piko',
    description: 'Aman & nyaman · S',
    detailDescription:
        'Kalung ringan dengan ukuran S untuk pemakaian harian. Pastikan ukuran leher anabul sesuai sebelum membeli.',
    price: 45000,
    stock: 18,
    image:
        'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=600&auto=format&fit=crop&q=80',
    category: 'Aksesori',
  ),
  PetProduct(
    name: 'Sampo Fur Baby',
    description: 'Lembut untuk kulit sensitif',
    detailDescription:
        'Sampo lembut untuk membantu membersihkan bulu dan kulit sensitif anabul. Gunakan sesuai petunjuk pemakaian pada kemasan.',
    price: 62000,
    stock: 12,
    image:
        'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=600&auto=format&fit=crop&q=80',
    category: 'Perawatan',
  ),
  PetProduct(
    name: 'Mainan Bola',
    description: 'Bola interaktif untuk anjing',
    detailDescription:
        'Bola interaktif untuk menemani waktu bermain anjing di rumah maupun di luar. Pilih ukuran mainan yang sesuai dengan anabul.',
    price: 32000,
    stock: 30,
    image:
        'https://images.unsplash.com/photo-1535294435445-d7249524ef2e?w=600&auto=format&fit=crop&q=80',
    category: 'Aksesori',
  ),
];

class DanimalShell extends StatefulWidget {
  const DanimalShell({super.key});

  @override
  State<DanimalShell> createState() => _DanimalShellState();
}

class _DanimalShellState extends State<DanimalShell> {
  int _selectedIndex = 0;
  final Map<String, int> _cartItems = {};
  String _query = '';
  String _category = 'Semua';
  bool _isLoggedIn = false;
  String _userEmail = '';
  final Set<String> _favorites = {};
  final TextEditingController _searchController = TextEditingController();

  int get _cartCount =>
      _cartItems.values.fold(0, (total, count) => total + count);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PetProduct> get _filteredProducts {
    return products.where((product) {
      final matchesQuery =
          '${product.name} ${product.description} ${product.category}'
              .toLowerCase()
              .contains(_query.toLowerCase());
      final matchesCategory =
          _category == 'Semua' || product.category == _category;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  void _addToCart(PetProduct product, {int quantity = 1}) {
    final currentQuantity = _cartItems[product.name] ?? 0;
    if (currentQuantity + quantity > product.stock) {
      _showMessage(
        'Stok ${product.name} hanya tersisa ${product.stock - currentQuantity}',
      );
      return;
    }

    setState(() {
      _cartItems[product.name] = currentQuantity + quantity;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$quantity ${product.name} ditambahkan ke keranjang'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _showProductDetails(PetProduct product) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (context) => FractionallySizedBox(
        heightFactor: 0.9,
        child: ProductDetailSheet(
          product: product,
          onAdd: (quantity) {
            Navigator.pop(context);
            _addToCart(product, quantity: quantity);
          },
        ),
      ),
    );
  }

  void _toggleFavorite(PetProduct product) {
    setState(() {
      if (!_favorites.add(product.name)) {
        _favorites.remove(product.name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoggedIn) {
      return LoginPage(onLogin: _login);
    }

    final pages = [
      _buildHome(),
      _buildShop(),
      const ServicesPage(),
      ProfilePage(
        favoritesCount: _favorites.length,
        email: _userEmail,
        onLogout: _logout,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE6F0E8),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: _CartIcon(count: _cartCount),
            selectedIcon: _CartIcon(count: _cartCount, selected: true),
            label: 'Belanja',
          ),
          const NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            selectedIcon: Icon(Icons.pets_rounded),
            label: 'Layanan',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  void _login(String email) {
    setState(() {
      _userEmail = email;
      _isLoggedIn = true;
      _selectedIndex = 0;
    });
  }

  void _logout() {
    setState(() {
      _isLoggedIn = false;
      _userEmail = '';
      _selectedIndex = 0;
    });
  }

  Widget _buildHome() {
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 22),
                _buildSearchField(),
                const SizedBox(height: 22),
                _buildHeroBanner(),
                const SizedBox(height: 28),
                _sectionHeading('Cari berdasarkan', 'Lihat semua', () {
                  setState(() => _selectedIndex = 1);
                }),
                const SizedBox(height: 15),
                _buildCategories(),
                const SizedBox(height: 28),
                _sectionHeading('Layanan untuk anabul', 'Semua layanan', () {
                  setState(() => _selectedIndex = 2);
                }),
                const SizedBox(height: 14),
                _buildServices(),
                const SizedBox(height: 28),
                _sectionHeading(
                  'Pilihan untuk si kesayangan',
                  'Lihat semua',
                  () {
                    setState(() => _selectedIndex = 1);
                  },
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 264,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  isFavorite: _favorites.contains(product.name),
                  onFavorite: () => _toggleFavorite(product),
                  onAdd: () => _addToCart(product),
                  onTap: () => _showProductDetails(product),
                  compact: true,
                );
              },
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 28)),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: forest,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.pets_rounded, color: Colors.white, size: 25),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'danimal',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: ink,
                  letterSpacing: -1,
                ),
              ),
              Text(
                'Sahabat terbaik anabulmu',
                style: TextStyle(fontSize: 11, color: Color(0xFF788078)),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => _showMessage('Notifikasi kamu akan muncul di sini'),
          style: IconButton.styleFrom(backgroundColor: Colors.white),
          icon: const Icon(Icons.notifications_none_rounded, color: ink),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (value) => setState(() => _query = value),
      onSubmitted: (_) => setState(() => _selectedIndex = 1),
      decoration: InputDecoration(
        hintText: 'Cari makanan, mainan, layanan...',
        hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF969C96)),
        prefixIcon: const Icon(Icons.search_rounded, color: forest),
        suffixIcon: IconButton(
          onPressed: () => _showMessage('Filter produk segera hadir'),
          icon: const Icon(Icons.tune_rounded, color: ink),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      height: 190,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: forest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1551717743-49959800b1f6?w=1000&auto=format&fit=crop&q=85',
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            errorBuilder: (_, _, _) => const ColoredBox(color: forest),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xE621382B),
                  Color(0x9921382B),
                  Colors.transparent,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: [0, 0.58, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 110, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x44FFFFFF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'TEMAN SETIA ANABUL',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Rawat penuh cinta,\nsetiap hari.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => setState(() => _selectedIndex = 2),
                  style: FilledButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: ink,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    minimumSize: const Size(0, 36),
                    textStyle: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('Jelajahi layanan'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    const categories = [
      (Icons.restaurant_rounded, 'Makanan', Color(0xFFFFE8D8)),
      (Icons.spa_rounded, 'Perawatan', Color(0xFFE3F0E6)),
      (Icons.toys_rounded, 'Aksesori', Color(0xFFFFF0C9)),
      (Icons.medical_services_rounded, 'Kesehatan', Color(0xFFE6E9FA)),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((item) {
        return GestureDetector(
          onTap: () {
            setState(() {
              _category = item.$2;
              _selectedIndex = 1;
            });
          },
          child: SizedBox(
            width: 72,
            child: Column(
              children: [
                Container(
                  width: 57,
                  height: 57,
                  decoration: BoxDecoration(
                    color: item.$3,
                    borderRadius: BorderRadius.circular(19),
                  ),
                  child: Icon(item.$1, color: ink, size: 25),
                ),
                const SizedBox(height: 8),
                Text(
                  item.$2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildServices() {
    return Row(
      children: [
        Expanded(
          child: ServiceTile(
            icon: Icons.night_shelter_rounded,
            title: 'Penitipan',
            subtitle: 'Aman & nyaman',
            color: const Color(0xFFE6F0E8),
            onTap: () => _openBooking('Penitipan'),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: ServiceTile(
            icon: Icons.shower_rounded,
            title: 'Grooming',
            subtitle: 'Manja maksimal',
            color: const Color(0xFFFFE9D9),
            onTap: () => _openBooking('Grooming'),
          ),
        ),
      ],
    );
  }

  Widget _sectionHeading(String title, String action, VoidCallback onTap) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: ink,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: forest,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            textStyle: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          child: Text(action),
        ),
      ],
    );
  }

  Widget _buildShop() {
    final visibleProducts = _filteredProducts;
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Petshop',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: ink,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Semua yang terbaik untuk sahabatmu.',
                  style: TextStyle(color: Color(0xFF788078), fontSize: 13),
                ),
                const SizedBox(height: 17),
                _buildSearchField(),
                const SizedBox(height: 14),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Semua', 'Makanan', 'Perawatan', 'Aksesori'].map(
                      (category) {
                        final selected = _category == category;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            onSelected: (_) {
                              setState(() => _category = category);
                            },
                            selectedColor: const Color(0xFFE1EEE4),
                            backgroundColor: Colors.white,
                            side: BorderSide(
                              color: selected
                                  ? const Color(0xFFE1EEE4)
                                  : const Color(0xFFECEDE8),
                            ),
                            labelStyle: TextStyle(
                              color: selected ? forest : ink,
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                            ),
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  '${visibleProducts.length} produk ditemukan',
                  style: const TextStyle(
                    color: Color(0xFF788078),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (visibleProducts.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'Produk tidak ditemukan',
                style: TextStyle(color: Color(0xFF788078)),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(22, 5, 22, 24),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final product = visibleProducts[index];
                return ProductCard(
                  product: product,
                  isFavorite: _favorites.contains(product.name),
                  onFavorite: () => _toggleFavorite(product),
                  onAdd: () => _addToCart(product),
                  onTap: () => _showProductDetails(product),
                );
              }, childCount: visibleProducts.length),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 13,
                crossAxisSpacing: 13,
                childAspectRatio: 0.67,
              ),
            ),
          ),
      ],
    );
  }

  void _openBooking(String service) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (context) => BookingSheet(
        service: service,
        onConfirm: () {
          Navigator.pop(context);
          _showMessage('Permintaan $service berhasil dikirim!');
        },
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }
}

class _CartIcon extends StatelessWidget {
  const _CartIcon({required this.count, this.selected = false});

  final int count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: Icon(
        selected ? Icons.shopping_bag_rounded : Icons.shopping_bag_outlined,
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  const ServiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(19),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: forest, size: 21),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: ink,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF788078),
                      fontSize: 9,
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

class ProductCard extends StatelessWidget {
  const ProductCard({
    required this.product,
    required this.isFavorite,
    required this.onFavorite,
    required this.onAdd,
    required this.onTap,
    this.compact = false,
    super.key,
  });

  final PetProduct product;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onAdd;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final imageHeight = compact ? 130.0 : 132.0;
    return SizedBox(
      width: compact ? 172 : null,
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(19),
          side: const BorderSide(color: Color(0xFFF0F0EA)),
        ),
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: imageHeight,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                      child: Image.network(
                        product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: const Color(0xFFE8EFE8),
                          child: const Icon(
                            Icons.pets_rounded,
                            color: forest,
                            size: 35,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Material(
                        color: Colors.white.withValues(alpha: 0.92),
                        shape: const CircleBorder(),
                        child: InkWell(
                          onTap: onFavorite,
                          customBorder: const CircleBorder(),
                          child: Padding(
                            padding: const EdgeInsets.all(7),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 17,
                              color: isFavorite ? Colors.redAccent : ink,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 8, 7),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: ink,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        product.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF858B84),
                          fontSize: 9,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Stok: ${product.stock}',
                        style: const TextStyle(
                          color: Color(0xFF788078),
                          fontSize: 9,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _rupiah(product.price),
                              maxLines: 1,
                              style: const TextStyle(
                                color: forest,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 29,
                            height: 29,
                            child: IconButton.filled(
                              onPressed: onAdd,
                              padding: EdgeInsets.zero,
                              iconSize: 17,
                              style: IconButton.styleFrom(
                                backgroundColor: forest,
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.add_rounded),
                            ),
                          ),
                        ],
                      ),
                    ],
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

class ProductDetailSheet extends StatefulWidget {
  const ProductDetailSheet({
    required this.product,
    required this.onAdd,
    super.key,
  });

  final PetProduct product;
  final ValueChanged<int> onAdd;

  @override
  State<ProductDetailSheet> createState() => _ProductDetailSheetState();
}

class _ProductDetailSheetState extends State<ProductDetailSheet> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final isInStock = product.stock > 0;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 8),
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD9DDD7),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SizedBox(
                      height: 220,
                      width: double.infinity,
                      child: Image.network(
                        product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: const Color(0xFFE8EFE8),
                          child: const Icon(
                            Icons.pets_rounded,
                            color: forest,
                            size: 48,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F0E8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      product.category,
                      style: const TextStyle(
                        color: forest,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    product.name,
                    style: const TextStyle(
                      color: ink,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _rupiah(product.price),
                    style: const TextStyle(
                      color: forest,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      Icon(
                        isInStock
                            ? Icons.inventory_2_outlined
                            : Icons.inventory_2_rounded,
                        size: 18,
                        color: isInStock ? forest : Colors.redAccent,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        isInStock
                            ? 'Stok tersedia: ${product.stock}'
                            : 'Stok habis',
                        style: TextStyle(
                          color: isInStock ? forest : Colors.redAccent,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Deskripsi produk',
                    style: TextStyle(
                      color: ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    product.detailDescription,
                    style: const TextStyle(
                      color: Color(0xFF6F776F),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 22),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFF0F0EA))),
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE3E7E1)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: _quantity > 1
                            ? () => setState(() => _quantity--)
                            : null,
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(Icons.remove_rounded),
                      ),
                      Text(
                        '$_quantity',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: ink,
                        ),
                      ),
                      IconButton(
                        onPressed: isInStock && _quantity < product.stock
                            ? () => setState(() => _quantity++)
                            : null,
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: isInStock ? () => widget.onAdd(_quantity) : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: forest,
                      minimumSize: const Size(0, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text('Tambah ke keranjang'),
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

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      (
        Icons.night_shelter_rounded,
        'Penitipan anabul',
        'Tempat nyaman dengan pengawasan penuh selama kamu bepergian.',
        'Mulai Rp75.000 / hari',
        const Color(0xFFE6F0E8),
      ),
      (
        Icons.shower_rounded,
        'Grooming',
        'Mandi, potong kuku, dan perawatan bulu oleh groomer profesional.',
        'Mulai Rp60.000',
        const Color(0xFFFFE9D9),
      ),
      (
        Icons.health_and_safety_rounded,
        'Konsultasi kesehatan',
        'Diskusikan gejala, riwayat kesehatan, dan langkah pemeriksaan bersama dokter hewan.',
        'Jadwalkan konsultasi',
        const Color(0xFFE6E9FA),
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
      children: [
        const Text(
          'Layanan Danimal',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: ink,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Perawatan penuh kasih untuk sahabatmu.',
          style: TextStyle(color: Color(0xFF788078), fontSize: 13),
        ),
        const SizedBox(height: 22),
        ...services.map(
          (service) => Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: ServiceDetailCard(
              icon: service.$1,
              title: service.$2,
              description: service.$3,
              price: service.$4,
              color: service.$5,
              onBook: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
                ),
                builder: (context) => BookingSheet(
                  service: service.$2,
                  onConfirm: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Permintaan ${service.$2} berhasil dikirim!',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const ConsultationExampleCard(),
      ],
    );
  }
}

class ConsultationExampleCard extends StatelessWidget {
  const ConsultationExampleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE4E9E2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Contoh konsultasi selesai',
                  style: TextStyle(
                    color: ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F0E6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'SELESAI',
                  style: TextStyle(
                    color: forest,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Contoh data simulasi · 8 Desember 2026',
            style: TextStyle(color: Color(0xFF858B84), fontSize: 10),
          ),
          const Divider(height: 22),
          const _ConsultationDetailRow(
            label: 'Pasien',
            value: 'Milo · Kucing, 2 tahun',
          ),
          const SizedBox(height: 9),
          const _ConsultationDetailRow(
            label: 'Dokter hewan',
            value: 'drh. Nadia Putri',
          ),
          const SizedBox(height: 9),
          const _ConsultationDetailRow(
            label: 'Keluhan',
            value: 'Sering menggaruk telinga dan tampak kemerahan',
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7F2),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Text(
              'Ringkasan: dokter menyarankan pemeriksaan langsung untuk memastikan penyebab iritasi. Hindari memberikan obat manusia; jadwalkan kontrol bila keluhan berlanjut.',
              style: TextStyle(color: ink, fontSize: 11, height: 1.5),
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Ini hanya contoh tampilan riwayat, bukan rekam medis atau diagnosis nyata.',
            style: TextStyle(
              color: Color(0xFF858B84),
              fontSize: 10,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConsultationDetailRow extends StatelessWidget {
  const _ConsultationDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 92,
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFF858B84), fontSize: 10),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: ink,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class ServiceDetailCard extends StatelessWidget {
  const ServiceDetailCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.price,
    required this.color,
    required this.onBook,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final String price;
  final Color color;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0F0EA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: forest),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: ink),
            ],
          ),
          const SizedBox(height: 13),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF788078),
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: Text(
                  price,
                  style: const TextStyle(
                    color: forest,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              FilledButton(
                onPressed: onBook,
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                ),
                child: const Text('Booking', style: TextStyle(fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BookingSheet extends StatefulWidget {
  const BookingSheet({
    required this.service,
    required this.onConfirm,
    super.key,
  });

  final String service;
  final VoidCallback onConfirm;

  @override
  State<BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<BookingSheet> {
  final TextEditingController _petController = TextEditingController();
  DateTime _date = DateTime.now().add(const Duration(days: 1));

  @override
  void dispose() {
    _petController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(22, 12, 22, 24 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD8DCD5),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Booking ${widget.service}',
              style: const TextStyle(
                color: ink,
                fontSize: 21,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Isi detail sederhana, tim kami akan menghubungimu.',
              style: TextStyle(color: Color(0xFF788078), fontSize: 12),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _petController,
              textCapitalization: TextCapitalization.words,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: 'Nama anabul',
                prefixIcon: const Icon(Icons.pets_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final selected = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (selected != null) {
                  setState(() => _date = selected);
                }
              },
              icon: const Icon(Icons.calendar_month_rounded),
              label: Text('Tanggal: ${_date.day}/${_date.month}/${_date.year}'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                alignment: Alignment.centerLeft,
                foregroundColor: ink,
                side: const BorderSide(color: Color(0xFFE1E5DE)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _petController.text.trim().isEmpty
                    ? null
                    : widget.onConfirm,
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                  minimumSize: const Size(0, 50),
                ),
                child: const Text('Kirim permintaan booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    required this.favoritesCount,
    required this.email,
    required this.onLogout,
    super.key,
  });

  final int favoritesCount;
  final String email;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
      children: [
        const Text(
          'Profil',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: ink,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: forest,
            borderRadius: BorderRadius.circular(21),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Color(0x55FFFFFF),
                child: Icon(
                  Icons.person_rounded,
                  color: Colors.white,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Halo, Pet Lover!',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      email,
                      style: const TextStyle(
                        color: Color(0xFFDCE8DD),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _ProfileMenuTile(
          icon: Icons.pets_outlined,
          title: 'Anabul saya',
          subtitle: 'Simpan profil dan kebiasaan anabul',
          onTap: () =>
              _showProfileMessage(context, 'Fitur profil anabul segera hadir'),
        ),
        _ProfileMenuTile(
          icon: Icons.favorite_border_rounded,
          title: 'Produk favorit',
          subtitle: '$favoritesCount produk tersimpan',
          onTap: () => _showProfileMessage(
            context,
            favoritesCount == 0
                ? 'Belum ada produk favorit'
                : '$favoritesCount produk tersimpan di favorit',
          ),
        ),
        _ProfileMenuTile(
          icon: Icons.receipt_long_outlined,
          title: 'Pesanan & booking',
          subtitle: 'Lihat status pesanan kamu',
          onTap: () => _showProfileMessage(context, 'Belum ada pesanan aktif'),
        ),
        _ProfileMenuTile(
          icon: Icons.support_agent_rounded,
          title: 'Bantuan',
          subtitle: 'Kami siap membantu kamu',
          onTap: () =>
              _showProfileMessage(context, 'Hubungi kami di halo@danimal.id'),
        ),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: onLogout,
          icon: const Icon(Icons.logout_rounded),
          label: const Text('Keluar akun'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFB5473B),
            minimumSize: const Size(0, 48),
            side: const BorderSide(color: Color(0xFFE7D8D5)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'Danimal · Sahabat terbaik anabulmu',
            style: TextStyle(color: Color(0xFF929890), fontSize: 11),
          ),
        ),
      ],
    );
  }

  static void _showProfileMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 3),
      leading: Container(
        width: 43,
        height: 43,
        decoration: BoxDecoration(
          color: const Color(0xFFE8F0E8),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: forest, size: 21),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: ink,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Color(0xFF858B84), fontSize: 10),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: Color(0xFF929890),
      ),
    );
  }
}

String _rupiah(int amount) {
  final digits = amount.toString();
  final formatted = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return 'Rp$formatted';
}
