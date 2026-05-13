import 'package:flutter/material.dart';
import 'responsive.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  bool _hidePassword = true;
  int _selectedNav = 3;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = Responsive.screenWidth(context) < 380;
    final screenWidth = Responsive.screenWidth(context);
    final horizontalPadding = screenWidth < 400 ? 16.0 : 20.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // Logo
              Image.asset(
                'assets/images/logo.png',
                width: isSmallScreen ? 120 : 150,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              // Titre
              Text(
                _isLogin ? 'Connexion' : 'Inscription',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B1D22),
                ),
              ),
              const SizedBox(height: 32),
              // Champs de formulaire
              if (!_isLogin)
                _AuthField(
                  icon: Icons.person_outline,
                  label: 'Nom complet',
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                ),
              if (!_isLogin) const SizedBox(height: 16),
              _AuthField(
                icon: Icons.mail_outline,
                label: _isLogin ? 'Email ou nom d\'utilisateur' : 'Email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              _PasswordField(
                label: 'Mot de passe',
                controller: _passwordController,
                hidePassword: _hidePassword,
                onToggle: () {
                  setState(() {
                    _hidePassword = !_hidePassword;
                  });
                },
              ),
              const SizedBox(height: 28),
              // Bouton principal
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Action du bouton
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF42A5F5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _isLogin ? 'Se connecter' : 'S\'inscrire',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Lien de basculement
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isLogin = !_isLogin;
                    _nameController.clear();
                    _emailController.clear();
                    _passwordController.clear();
                  });
                },
                child: Text(
                  _isLogin
                      ? 'Pas encore de compte ? S\'inscrire'
                      : 'Déjà un compte ? Se connecter',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF42A5F5),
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

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.icon,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  final IconData icon;
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD7D9DD)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, size: 24, color: const Color(0xFF9B9EA5)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: label,
                hintStyle: const TextStyle(
                  color: Color(0xFF9B9EA5),
                  fontSize: 16,
                ),
              ),
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF24262D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.label,
    required this.controller,
    required this.hidePassword,
    required this.onToggle,
  });

  final String label;
  final TextEditingController controller;
  final bool hidePassword;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD7D9DD)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_outline, size: 24, color: Color(0xFF9B9EA5)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: hidePassword,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: label,
                hintStyle: const TextStyle(
                  color: Color(0xFF9B9EA5),
                  fontSize: 16,
                ),
              ),
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF24262D),
              ),
            ),
          ),
          GestureDetector(
            onTap: onToggle,
            child: Icon(
              hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              size: 24,
              color: const Color(0xFF9B9EA5),
            ),
          ),
        ],
      ),
    );
  }
}
