import 'package:flutter/material.dart';
import 'package:mvp/screens/main.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = const [
    OnboardingStep(
      title: 'Bienvenue',
      description: 'Découvrez notre super application !',
      icon: Icons.star,
    ),
    OnboardingStep(
      title: 'Fonctionnalités',
      description: 'Profitez de fonctionnalités incroyables.',
      icon: Icons.flash_on,
    ),
    OnboardingStep(
      title: 'Commencez',
      description: 'Connectez-vous ou créez un compte pour commencer.',
      icon: Icons.login,
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // Ici, tu peux naviguer vers la page de login ou home
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => MainNavigation()),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildButton() {
    final isLastPage = _currentPage == _pages.length - 1;
    return ElevatedButton(
      onPressed: _nextPage,
      child: Text(isLastPage ? 'Start / Login' : 'Next'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (_, index) => _pages[index],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildButton(),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingStep extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingStep({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 120, color: Colors.blue),
          const SizedBox(height: 40),
          Text(title,
              style:
                  const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text(description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
