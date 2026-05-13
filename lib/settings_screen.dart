import 'package:flutter/material.dart';
import 'responsive.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'Français';
  String _selectedTheme = 'Clair';
  String _selectedNotifications = 'Activé';
  bool _expandLanguage = false;
  bool _expandTheme = false;
  bool _expandNotifications = false;

  final List<String> _languages = ['Français', 'English', 'Wolof', 'Arabe'];
  final List<String> _themes = ['Clair', 'Sombre', 'Auto'];
  final List<String> _notifications = ['Activé', 'Désactivé', 'Personnalisé'];

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = Responsive.screenWidth(context) < 380;
    final screenWidth = Responsive.screenWidth(context);
    final horizontalPadding = screenWidth < 400 ? 16.0 : 20.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF24262D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Paramètres',
          style: TextStyle(
            color: const Color(0xFF24262D),
            fontSize: isSmallScreen ? 16 : 22,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Langue
              _SettingSection(
                title: 'Langue',
                isSmall: isSmallScreen,
                child: _DropdownSetting(
                  label: 'Sélectionner la langue',
                  selectedValue: _selectedLanguage,
                  items: _languages,
                  isExpanded: _expandLanguage,
                  onTap: () {
                    setState(() {
                      _expandLanguage = !_expandLanguage;
                      _expandTheme = false;
                      _expandNotifications = false;
                    });
                  },
                  onChanged: (value) {
                    setState(() {
                      _selectedLanguage = value;
                      _expandLanguage = false;
                    });
                  },
                  isSmall: isSmallScreen,
                ),
              ),
              SizedBox(height: isSmallScreen ? 12 : 20),

              // Thème
              _SettingSection(
                title: 'Apparence',
                isSmall: isSmallScreen,
                child: _DropdownSetting(
                  label: 'Mode d\'affichage',
                  selectedValue: _selectedTheme,
                  items: _themes,
                  isExpanded: _expandTheme,
                  onTap: () {
                    setState(() {
                      _expandTheme = !_expandTheme;
                      _expandLanguage = false;
                      _expandNotifications = false;
                    });
                  },
                  onChanged: (value) {
                    setState(() {
                      _selectedTheme = value;
                      _expandTheme = false;
                    });
                  },
                  isSmall: isSmallScreen,
                ),
              ),
              SizedBox(height: isSmallScreen ? 12 : 20),

              // Notifications
              _SettingSection(
                title: 'Notifications',
                isSmall: isSmallScreen,
                child: _DropdownSetting(
                  label: 'Préférences de notifications',
                  selectedValue: _selectedNotifications,
                  items: _notifications,
                  isExpanded: _expandNotifications,
                  onTap: () {
                    setState(() {
                      _expandNotifications = !_expandNotifications;
                      _expandLanguage = false;
                      _expandTheme = false;
                    });
                  },
                  onChanged: (value) {
                    setState(() {
                      _selectedNotifications = value;
                      _expandNotifications = false;
                    });
                  },
                  isSmall: isSmallScreen,
                ),
              ),
              SizedBox(height: isSmallScreen ? 12 : 20),

              // Section Compte
              _SettingSection(
                title: 'Compte',
                isSmall: isSmallScreen,
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.security,
                      label: 'Sécurité',
                      isSmall: isSmallScreen,
                    ),
                    SizedBox(height: isSmallScreen ? 8 : 12),
                    _SettingsTile(
                      icon: Icons.privacy_tip_outlined,
                      label: 'Confidentialité',
                      isSmall: isSmallScreen,
                    ),
                    SizedBox(height: isSmallScreen ? 8 : 12),
                    _SettingsTile(
                      icon: Icons.logout,
                      label: 'Se déconnecter',
                      isSmall: isSmallScreen,
                      textColor: const Color(0xFFFF463C),
                    ),
                  ],
                ),
              ),
              SizedBox(height: isSmallScreen ? 12 : 20),

              // Section À propos
              _SettingSection(
                title: 'À propos',
                isSmall: isSmallScreen,
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.info_outline,
                      label: 'Version 1.0.0',
                      isSmall: isSmallScreen,
                    ),
                    SizedBox(height: isSmallScreen ? 8 : 12),
                    _SettingsTile(
                      icon: Icons.help_outline,
                      label: 'Centre d\'aide',
                      isSmall: isSmallScreen,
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

class _SettingSection extends StatelessWidget {
  const _SettingSection({
    required this.title,
    required this.child,
    required this.isSmall,
  });

  final String title;
  final Widget child;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: const Color(0xFF1B1D22),
            fontSize: isSmall ? 14 : 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: isSmall ? 8 : 12),
        Container(
          padding: EdgeInsets.all(isSmall ? 12 : 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0E000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: child,
        ),
      ],
    );
  }
}

class _DropdownSetting extends StatelessWidget {
  const _DropdownSetting({
    required this.label,
    required this.selectedValue,
    required this.items,
    required this.isExpanded,
    required this.onTap,
    required this.onChanged,
    required this.isSmall,
  });

  final String label;
  final String selectedValue;
  final List<String> items;
  final bool isExpanded;
  final VoidCallback onTap;
  final Function(String) onChanged;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: isSmall ? 12 : 14,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE1E3E6)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: const Color(0xFF9B9EA5),
                        fontSize: isSmall ? 12 : 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: isSmall ? 4 : 6),
                    Text(
                      selectedValue,
                      style: TextStyle(
                        color: const Color(0xFF24262D),
                        fontSize: isSmall ? 14 : 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: const Color(0xFF4A67E8),
                  size: isSmall ? 20 : 24,
                ),
              ],
            ),
          ),
        ),
        if (isExpanded) ...[
          SizedBox(height: isSmall ? 6 : 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE1E3E6)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0F000000),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = item == selectedValue;

                return GestureDetector(
                  onTap: () => onChanged(item),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: isSmall ? 10 : 12,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF4A67E8).withValues(alpha: 0.08)
                          : Colors.white,
                      border: index < items.length - 1
                          ? const Border(
                              bottom: BorderSide(
                                color: Color(0xFFE1E3E6),
                                width: 0.5,
                              ),
                            )
                          : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item,
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFF4A67E8)
                                : const Color(0xFF24262D),
                            fontSize: isSmall ? 14 : 16,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check,
                            color: Color(0xFF4A67E8),
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.isSmall,
    this.textColor = const Color(0xFF24262D),
  });

  final IconData icon;
  final String label;
  final bool isSmall;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 14,
          vertical: isSmall ? 10 : 12,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F8FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE1E3E6)),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: isSmall ? 20 : 24,
              color: textColor,
            ),
            SizedBox(width: isSmall ? 12 : 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: textColor,
                  fontSize: isSmall ? 14 : 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: isSmall ? 14 : 16,
              color: const Color(0xFFB8BBC2),
            ),
          ],
        ),
      ),
    );
  }
}
