import 'package:flutter/material.dart';
import 'responsive.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int _selectedNav = 1;
  int _selectedCategory = 1;
  final _searchController = TextEditingController();

  static const List<String> _categories = [
    'Machine Détecteur',
    'Ordinateurs Bureau',
    'Ordinateurs Portable',
    'Tablettes',
    'Telephones',
  ];

  static const List<_ProductItem> _products = [
    _ProductItem(
      name: 'Unité Central Le...',
      oldPrice: '100 000 FCFA',
      price: '100 000 FCFA',
      imageAsset: 'assets/images/ordinateurbureau01.jpg',
      category: 1, // Ordinateurs Bureau
    ),
    _ProductItem(
      name: 'Dell Optiplex 30...',
      oldPrice: '100 000 FCFA',
      price: '100 000 FCFA',
      imageAsset: 'assets/images/ordinateur01.jpg',
      category: 1, // Ordinateurs Bureau
    ),
    _ProductItem(
      name: 'Unité centrale F...',
      oldPrice: '45 000 FCFA',
      price: '45 000 FCFA',
      imageAsset: 'assets/images/ordinateur02.jpg',
      category: 2, // Ordinateurs Portable
    ),
    _ProductItem(
      name: 'GETEWAY UNITE ...',
      oldPrice: '40 000 FCFA',
      price: '40 000 FCFA',
      imageAsset: 'assets/images/ordinateur03.jpg',
      category: 2, // Ordinateurs Portable
    ),
    _ProductItem(
      name: 'Unité Central Le...',
      oldPrice: '100 000 FCFA',
      price: '100 000 FCFA',
      imageAsset: 'assets/images/ordinateurbureau01.jpg',
      category: 3, // Tablettes
    ),
    _ProductItem(
      name: 'Dell Optiplex 30...',
      oldPrice: '100 000 FCFA',
      price: '100 000 FCFA',
      imageAsset: 'assets/images/ordinateur01.jpg',
      category: 3, // Tablettes
    ),
  ];

  List<_ProductItem> _getProductsByCategory(int categoryIndex) {
    return _products.where((product) => product.category == categoryIndex).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = Responsive.screenWidth(context) < 380;
    final screenWidth = Responsive.screenWidth(context);
    final horizontalPadding = screenWidth < 400 ? 16.0 : 20.0;
    final filteredProducts = _getProductsByCategory(_selectedCategory);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Column(
          children: [
            // Barre de recherche - FIXE
            Container(
              color: const Color(0xFFE3F2FD),
              padding: EdgeInsets.fromLTRB(horizontalPadding, 14, horizontalPadding, 14),
              child: Container(
                height: isSmallScreen ? 48 : 56,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFD7D9DD)),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, size: isSmallScreen ? 22 : 28, color: const Color(0xFF42A5F5)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Rechercher un produit...',
                          hintStyle: TextStyle(
                            color: const Color(0xFFC0C2C8),
                            fontSize: isSmallScreen ? 14 : 16,
                          ),
                        ),
                        style: TextStyle(
                          fontSize: isSmallScreen ? 14 : 16,
                          color: const Color(0xFF24262D),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Onglets de catégories - FIXE
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_categories.length, (index) {
                    final isSelected = _selectedCategory == index;
                    return Padding(
                      padding: EdgeInsets.only(right: index == _categories.length - 1 ? 0 : 16, top: 12, bottom: 12),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = index;
                          });
                        },
                        child: Column(
                          children: [
                            Text(
                              _categories[index],
                              style: TextStyle(
                                fontSize: isSmallScreen ? 13 : 15,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? const Color(0xFF42A5F5) : const Color(0xFF9B9EA5),
                              ),
                            ),
                            if (isSelected)
                              Container(
                                margin: const EdgeInsets.only(top: 8),
                                height: 3,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF42A5F5),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            // Grille de produits - SCROLL
            Expanded(
              child: filteredProducts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: isSmallScreen ? 64 : 80,
                            color: const Color(0xFFC0C2C8),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Aucun produit disponible',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 16 : 18,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF9B9EA5),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'dans cette catégorie',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14 : 16,
                              color: const Color(0xFFC0C2C8),
                            ),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: EdgeInsets.all(horizontalPadding),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.85,
                      ),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return _ProductGridCard(
                          name: product.name,
                          oldPrice: product.oldPrice,
                          price: product.price,
                          imageAsset: product.imageAsset,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductGridCard extends StatelessWidget {
  const _ProductGridCard({
    required this.name,
    required this.oldPrice,
    required this.price,
    required this.imageAsset,
  });

  final String name;
  final String oldPrice;
  final String price;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                image: DecorationImage(
                  image: AssetImage(imageAsset),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Contenu
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B1D22),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      oldPrice,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFB0BEC5),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        price,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF42A5F5),
                        ),
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        size: 18,
                        color: Color(0xFF9B9EA5),
                      ),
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
}

class _ProductItem {
  const _ProductItem({
    required this.name,
    required this.oldPrice,
    required this.price,
    required this.imageAsset,
    required this.category,
  });

  final String name;
  final String oldPrice;
  final String price;
  final String imageAsset;
  final int category;
}
