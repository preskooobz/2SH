import 'package:flutter/material.dart';
import 'responsive.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNav = 0;
  bool _menuOpen = false;
  final PageController _promoController = PageController(viewportFraction: 0.9);
  int _promoIndex = 0;
  late Future<void> _autoPlayFuture;

  static const List<_PromoItem> _promoItems = [
    _PromoItem(
      title: 'Accessoires',
      subtitle: 'Complétez vos appareils',
      imageAsset: 'assets/images/accessoires01.jpg',
    ),
    _PromoItem(
      title: 'Ordinateur de Bureau',
      subtitle: 'Puissance et performance',
      imageAsset: 'assets/images/ordinateurbureau01.jpg',
    ),
    _PromoItem(
      title: 'Ordinateurs Portable',
      subtitle: 'Mobilité et productivité',
      imageAsset: 'assets/images/ordinateur01.jpg',
    ),
    _PromoItem(
      title: 'Tablettes',
      subtitle: 'Confort de lecture optimal',
      imageAsset: 'assets/images/tablette01.jpg',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _autoPlayFuture = Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        _promoController.nextPage(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
      return mounted;
    });
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = Responsive.screenWidth(context) < 380;
    final screenWidth = Responsive.screenWidth(context);
    final horizontalPadding = screenWidth < 400 ? 16.0 : 20.0;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // HEADER FIXE
                Container(
                  color: const Color(0xFFF7F8FA),
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 14, horizontalPadding - 4, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(24),
                            onTap: () {
                              setState(() {
                                _menuOpen = !_menuOpen;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Icon(Icons.menu, size: isSmallScreen ? 26 : 30, color: const Color(0xFF24262D)),
                            ),
                          ),
                          SizedBox(width: isSmallScreen ? 8 : 10),
                          Image.asset(
                            'assets/images/logo.png',
                            width: isSmallScreen ? 85 : 110,
                            fit: BoxFit.contain,
                          ),
                          const Spacer(),
                          _RoundIcon(icon: Icons.support_agent, size: isSmallScreen ? 32 : 40),
                          SizedBox(width: isSmallScreen ? 4 : 6),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SettingsScreen(),
                                ),
                              );
                            },
                            child: _RoundIcon(icon: Icons.settings, size: isSmallScreen ? 32 : 40),
                          ),
                          SizedBox(width: isSmallScreen ? 4 : 6),
                          _RoundIcon(icon: Icons.shopping_cart_outlined, size: isSmallScreen ? 32 : 40),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: isSmallScreen ? 48 : 56,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: const Color(0xFFD7D9DD)),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search, size: isSmallScreen ? 22 : 28, color: const Color(0xFF9B9EA5)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Recherche ici...',
                                style: TextStyle(
                                  color: const Color(0xFF6D7078),
                                  fontSize: isSmallScreen ? 12 : 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Icon(Icons.tune, size: isSmallScreen ? 22 : 28, color: const Color(0xFF8A8D94)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
                // CONTENU SCROLLABLE
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(horizontalPadding, 0, horizontalPadding, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: isSmallScreen ? 70 : 110,
                          child: PageView.builder(
                            controller: _promoController,
                            itemCount: _promoItems.length,
                            onPageChanged: (value) {
                              setState(() {
                                _promoIndex = value;
                              });
                            },
                            pageSnapping: true,
                            itemBuilder: (context, index) {
                              final item = _promoItems[index];
                              return _PromoCard(
                                title: item.title,
                                subtitle: item.subtitle,
                                imageAsset: item.imageAsset,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(_promoItems.length, (index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3),
                                child: _Dot(
                                  color: _promoIndex == index
                                      ? const Color(0xFFFF463C)
                                      : const Color(0xFFD0D3D8),
                                  size: 8,
                                ),
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Categories',
                          style: TextStyle(
                            color: const Color(0xFF1B1D22),
                            fontSize: isSmallScreen ? 16 : 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _CategoryChip(label: 'Accessoires'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Electronique Islamique'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Machine Detecteur'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Ordinateur de Bureau'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Ordinateurs Portable'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Tablettes'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Telephones'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Uncategorized'),
                              const SizedBox(width: 12),
                              _CategoryChip(label: 'Vente par Lot'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF1F7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Text(
                                'Offre Special',
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 14 : 20,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF181B22),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Voir plus->',
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 11 : 14,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF42A5F5),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Row(
                          children: [
                            Expanded(child: _ProductCard(
                              label: 'Lenovo T440 Core i5 4th génération',
                              imageAsset: 'assets/images/ordinateur01.jpg',
                              price: '2.500 FCFA',
                              oldPrice: '3.200 FCFA',
                            )),
                            SizedBox(width: 12),
                            Expanded(child: _ProductCard(
                              label: 'HP 840 G6 CORE i5',
                              imageAsset: 'assets/images/ordinateur02.jpg',
                              price: '2.800 FCFA',
                              oldPrice: '3.500 FCFA',
                            )),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Row(
                          children: [
                            Expanded(child: _ProductCard(
                              label: 'Hp Elitebook 1040 G4',
                              imageAsset: 'assets/images/ordinateur03.jpg',
                              price: '3.000 FCFA',
                              oldPrice: '3.800 FCFA',
                            )),
                            SizedBox(width: 12),
                            Expanded(child: _ProductCard(
                              label: 'Hp Elitebook 845 G7',
                              imageAsset: 'assets/images/ordinateurbureau01.jpg',
                              price: '3.200 FCFA',
                              oldPrice: '4.000 FCFA',
                            )),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Section Nouveauté
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [Color(0xFFFFCDD2), Color(0xFFBBDEFB)],
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              const Text(
                                'Nouveauté',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              const Text(
                                '✨',
                                style: TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _NewProductCard(
                          label: 'Lenovo T440 Core i5 4th génération',
                          brand: 'Marque Lenovo Nom de modèle THI...',
                          price: '130 000 FCFA',
                          oldPrice: '130 000 FCFA',
                          imageAsset: 'assets/images/ordinateur01.jpg',
                        ),
                        const SizedBox(height: 12),
                        _NewProductCard(
                          label: 'HP 840 G6 CORE i5',
                          brand: 'Processeur Intel Core i5-8265U (Qua...',
                          price: '180 000 FCFA',
                          oldPrice: '180 000 FCFA',
                          imageAsset: 'assets/images/ordinateur02.jpg',
                        ),
                        const SizedBox(height: 12),
                        _NewProductCard(
                          label: 'Hp Elitebook 1040 G4 Notebook PC Core i5 7th génération',
                          brand: 'Marque HP Nom du modèle HP Elite...',
                          price: '160 000 FCFA',
                          oldPrice: '160 000 FCFA',
                          imageAsset: 'assets/images/ordinateur03.jpg',
                        ),
                        const SizedBox(height: 12),
                        _NewProductCard(
                          label: 'Hp Elitebook 845 G7 AMD Ryzen 3 PRO 4450U',
                          brand: 'Marque HP Nom de modèle EliteBoo...',
                          price: '210 000 FCFA',
                          oldPrice: '210 000 FCFA',
                          imageAsset: 'assets/images/ordinateurbureau01.jpg',
                        ),
                        const SizedBox(height: 24),
                        // Section Nos avantages
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [Color(0xFF546E7A), Color(0xFF90CAF9)],
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Row(
                            children: [
                              Text(
                                'Nos avantages',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              Spacer(),
                              Text(
                                '🚀',
                                style: TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF455A64),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      '💰',
                                      style: TextStyle(fontSize: 28),
                                    ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'Tarifs Avantageux',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Des prix qui défient la concurrence',
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.8),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF512DA8),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      '🎧',
                                      style: TextStyle(fontSize: 28),
                                    ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'Assistance Dédiée',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Nos experts vous accompagnent 24/7',
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.8),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Section En stock
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Text(
                                'En stock',
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 14 : 20,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF181B22),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Voir plus->',
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 11 : 14,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF42A5F5),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Row(
                          children: [
                            Expanded(child: _ProductCard(
                              label: 'Lenovo T440 Core i5 4th génération',
                              imageAsset: 'assets/images/ordinateur01.jpg',
                              price: '290000 FCFA',
                              oldPrice: '300500 FCFA',
                            )),
                            SizedBox(width: 12),
                            Expanded(child: _ProductCard(
                              label: 'HP 840 G6 CORE i5',
                              imageAsset: 'assets/images/ordinateur02.jpg',
                              price: '300100 FCFA',
                              oldPrice: '300800 FCFA',
                            )),
                          ],
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_menuOpen)
              GestureDetector(
                onTap: _closeMenu,
                child: Container(
                  color: Colors.black.withValues(alpha: 0.5),
                ),
              ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              top: _menuOpen ? 0 : -900,
              left: 0,
              right: 0,
              bottom: _menuOpen ? 88 : null,
              child: IgnorePointer(
                ignoring: !_menuOpen,
                child: Material(
                  color: const Color(0xFFF6F6F7),
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                          child: Row(
                            children: [
                              const Spacer(),
                              InkWell(
                                borderRadius: BorderRadius.circular(24),
                                onTap: _closeMenu,
                                child: const Padding(
                                  padding: EdgeInsets.all(6),
                                  child: Icon(Icons.close, size: 30, color: Color(0xFF5C5C60)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(22, 0, 22, 18),
                            child: Column(
                              children: [
                                const SizedBox(height: 10),
                                Image.asset(
                                  'assets/images/logo.png',
                                  width: MediaQuery.of(context).size.width < 400 ? 160 : 238,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(height: 28),
                                ..._menuEntries.map(
                                  (entry) => Padding(
                                    padding: const EdgeInsets.only(bottom: 18),
                                    child: _MenuTile(
                                      icon: entry.icon,
                                      label: entry.label,
                                      onTap: _closeMenu,
                                    ),
                                  ),
                                ),
                                _StoreCard(onAction: _closeMenu),
                                const SizedBox(height: 12),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _closeMenu() {
    if (!_menuOpen) {
      return;
    }

    setState(() {
      _menuOpen = false;
    });
  }
}

class _MenuEntry {
  const _MenuEntry({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

const List<_MenuEntry> _menuEntries = [
  _MenuEntry(icon: Icons.shopping_cart_outlined, label: 'Mon panier'),
  _MenuEntry(icon: Icons.person_outline, label: 'Mot du directeur'),
  _MenuEntry(icon: Icons.inventory_2_outlined, label: 'Mes commandes'),
  _MenuEntry(icon: Icons.verified_user_outlined, label: 'Confidentialités'),
  _MenuEntry(icon: Icons.info_outline, label: 'A propos'),
  _MenuEntry(icon: Icons.my_location_outlined, label: 'Nous-localiser'),
  _MenuEntry(icon: Icons.share_outlined, label: 'Partager'),
  _MenuEntry(icon: Icons.chat_bubble_outline, label: 'Contacter les développeurs'),
];

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 400;
    final tileHeight = isSmall ? 52.0 : 64.0;
    final fontSize = isSmall ? 13.0 : 16.0;
    final iconSize = isSmall ? 22.0 : 28.0;
    
    return Material(
      color: Colors.white,
      elevation: 0,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          height: tileHeight,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0E000000),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: iconSize, color: const Color(0xFF735C9B)),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: const Color(0xFF24262D),
                    fontSize: fontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Icon(Icons.chevron_right, size: iconSize, color: const Color(0xFFB8BBC2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoreCard extends StatelessWidget {
  const _StoreCard({required this.onAction});

  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 400;
    final titleFontSize = isSmall ? 14.0 : 20.0;
    final infoFontSize = isSmall ? 11.0 : 14.0;
    final iconSize = isSmall ? 16.0 : 20.0;
    final spacing = isSmall ? 8.0 : 12.0;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16, 14, 16, isSmall ? 12 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD8DAE0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.storefront_outlined, size: isSmall ? 18 : 22, color: const Color(0xFF735C9B)),
              SizedBox(width: isSmall ? 8 : 10),
              Expanded(
                child: Text(
                  'Notre Boutique',
                  style: TextStyle(
                    color: const Color(0xFF2E9AE6),
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: spacing),
          const Divider(height: 1, color: Color(0xFFD8DAE0)),
          SizedBox(height: spacing),
          _StoreInfoRow(
            icon: Icons.location_on_outlined,
            text: 'Médina cote de la sénéléc de médina',
            fontSize: infoFontSize,
            iconSize: iconSize,
          ),
          SizedBox(height: spacing),
          _StoreInfoRow(
            icon: Icons.call_outlined,
            text: '+221 77 439 28 61',
            fontSize: infoFontSize,
            iconSize: iconSize,
          ),
          SizedBox(height: spacing),
          _StoreInfoRow(
            icon: Icons.mail_outline,
            text: 'contact@2sh.sn',
            fontSize: infoFontSize,
            iconSize: iconSize,
          ),
          SizedBox(height: spacing),
          _StoreInfoRow(
            icon: Icons.language,
            text: 'www.2sh.sn',
            fontSize: infoFontSize,
            iconSize: iconSize,
          ),
          SizedBox(height: isSmall ? 12 : 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _SocialButton(icon: Icons.facebook, onTap: onAction, size: isSmall ? 36 : 42),
              _SocialButton(icon: Icons.camera_alt_outlined, onTap: onAction, size: isSmall ? 36 : 42),
              _SocialButton(icon: Icons.chat_bubble_outline, onTap: onAction, size: isSmall ? 36 : 42),
              _SocialButton(icon: Icons.music_note, onTap: onAction, size: isSmall ? 36 : 42),
            ],
          ),
        ],
      ),
    );
  }
}

class _StoreInfoRow extends StatelessWidget {
  const _StoreInfoRow({
    required this.icon,
    required this.text,
    this.fontSize = 16,
    this.iconSize = 20,
  });

  final IconData icon;
  final String text;
  final double fontSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: iconSize, color: const Color(0xFF9B89B8)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: const Color(0xFF5E5F66),
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.onTap,
    this.size = 42,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final iconSize = size * 0.52;
    return InkWell(
      borderRadius: BorderRadius.circular(size / 2),
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFFF3EEF7),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: iconSize, color: const Color(0xFF735C9B)),
      ),
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, this.size = 44});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scaleFactor = size / 44;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA),
        border: Border.all(color: const Color(0xFFE1E3E6)),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 30 * scaleFactor, color: const Color(0xFF24262D)),
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(
            image: AssetImage(imageAsset),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                Colors.black.withValues(alpha: 0.55),
                Colors.transparent,
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.95),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NewProductCard extends StatelessWidget {
  const _NewProductCard({
    required this.label,
    required this.brand,
    required this.price,
    required this.oldPrice,
    this.imageAsset = 'assets/images/ordinateur01.jpg',
  });

  final String label;
  final String brand;
  final String price;
  final String oldPrice;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
      child: Row(
        children: [
          // Image avec badge
          Stack(
            children: [
              Container(
                width: 80,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(imageAsset),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5252),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'New',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          // Contenu
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B1D22),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  brand,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9B9EA5),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF42A5F5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Flèche
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward,
              size: 20,
              color: Color(0xFF42A5F5),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoItem {
  const _PromoItem({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String imageAsset;
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, this.size = 12});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD4D6DA)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF2B2F38),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  const _ProductCard({
    required this.label,
    this.imageAsset = 'assets/images/ordinateur01.jpg',
    this.price,
    this.oldPrice,
  });

  final String label;
  final String imageAsset;
  final String? price;
  final String? oldPrice;

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(widget.imageAsset),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _isFavorite = !_isFavorite;
                    });
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: _isFavorite ? const Color(0xFFFF463C) : const Color(0xFF9B9EA5),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF1E2128),
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (widget.price != null) ...[
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.price!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF42A5F5),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                if (widget.oldPrice != null)
                  Flexible(
                    child: Text(
                      widget.oldPrice!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF9B9EA5),
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.lineThrough,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
