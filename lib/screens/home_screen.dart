import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import '../widgets/hero_section.dart';
import '../widgets/why_holograph_section.dart';
import '../widgets/how_it_works_section.dart';
import '../widgets/poc_section.dart';
import '../widgets/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late AutoScrollController _scrollController;
  int _currentSection = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = AutoScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int index) {
    _scrollController.scrollToIndex(
      index,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          
          // Main content
          ListView(
            controller: _scrollController,
            children: [
              AutoScrollTag(
                key: const ValueKey(0),
                controller: _scrollController,
                index: 0,
                child: const HeroSection(),
              ),
              AutoScrollTag(
                key: const ValueKey(1),
                controller: _scrollController,
                index: 1,
                child: const WhyHolographSection(),
              ),
              AutoScrollTag(
                key: const ValueKey(2),
                controller: _scrollController,
                index: 2,
                child: const HowItWorksSection(),
              ),
              AutoScrollTag(
                key: const ValueKey(3),
                controller: _scrollController,
                index: 3,
                child: const POCSection(),
              ),
              AutoScrollTag(
                key: const ValueKey(4),
                controller: _scrollController,
                index: 4,
                child: const FooterSection(),
              ),
            ],
          ),
          
          // Navigation
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Holograph',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  Row(
                    children: [
                      _NavButton(
                        label: 'Accueil',
                        onTap: () => _scrollToSection(0),
                        isActive: _currentSection == 0,
                      ),
                      const SizedBox(width: 24),
                      _NavButton(
                        label: 'Pourquoi',
                        onTap: () => _scrollToSection(1),
                        isActive: _currentSection == 1,
                      ),
                      const SizedBox(width: 24),
                      _NavButton(
                        label: 'Comment',
                        onTap: () => _scrollToSection(2),
                        isActive: _currentSection == 2,
                      ),
                      const SizedBox(width: 24),
                      _NavButton(
                        label: 'POC',
                        onTap: () => _scrollToSection(3),
                        isActive: _currentSection == 3,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isActive;

  const _NavButton({
    required this.label,
    required this.onTap,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF00D4FF).withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? const Color(0xFF00D4FF) : Colors.transparent,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? const Color(0xFF00D4FF) : Colors.white70,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
