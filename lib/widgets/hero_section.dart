import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dynamic_background.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _floatController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DynamicBackground(
      style: BackgroundStyle.hero,
      child: Container(
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
          
          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Subtitle
                Text(
                  'Une nouvelle ère commence',
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color(0xFF00D4FF),
                    fontWeight: FontWeight.w300,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
                
                const SizedBox(height: 20),
                
                // Main title with animation
                AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    return ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [
                          const Color(0xFF00D4FF),
                          const Color(0xFF00B4D8),
                          const Color(0xFF00D4FF),
                        ],
                        stops: [
                          0.0,
                          0.5 + (_glowController.value * 0.3),
                          1.0,
                        ],
                      ).createShader(bounds),
                      child: Text(
                        'l\'ère du Graph RAG',
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    );
                  },
                ).animate().fadeIn(delay: 300.ms, duration: 1000.ms).slideY(begin: 0.3),
                
                const SizedBox(height: 30),
                
                // Quote
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(
                        color: const Color(0xFF00D4FF),
                        width: 4,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '"Le RAG avait ses limites. Le Graph RAG les dépasse."',
                        style: TextStyle(
                          fontSize: 20,
                          fontStyle: FontStyle.italic,
                          color: Colors.white70,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Theo Maad - CEO Holograph',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color(0xFF00D4FF),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 600.ms, duration: 800.ms).slideY(begin: 0.3),
                
                const SizedBox(height: 50),
                
                // CTA Button
                _GlowingButton(
                  onPressed: () {},
                  child: Text(
                    'Découvrir Holograph',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ).animate().fadeIn(delay: 900.ms, duration: 800.ms).scale(begin: const Offset(0.8, 0.8)),
              ],
            ),
          ),
          
          // Scroll indicator
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Column(
                children: [
                  Text(
                    'Scroll',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 2,
                    height: 30,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF00D4FF),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ).animate(onPlay: (controller) => controller.repeat())
                      .moveY(begin: 0, end: 10, duration: 1500.ms, curve: Curves.easeInOut),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingElement extends StatelessWidget {
  final AnimationController controller;
  final Widget child;

  const _FloatingElement({
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 20 * controller.value),
          child: Transform.rotate(
            angle: 0.1 * controller.value,
            child: this.child,
          ),
        );
      },
    );
  }
}

class _GlowingButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;

  const _GlowingButton({
    required this.child,
    required this.onPressed,
  });

  @override
  State<_GlowingButton> createState() => _GlowingButtonState();
}

class _GlowingButtonState extends State<_GlowingButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF00D4FF),
                    const Color(0xFF00B4D8),
                  ],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.3 + (_controller.value * 0.2)),
                    blurRadius: 20 + (_controller.value * 10),
                    spreadRadius: 2 + (_controller.value * 3),
                  ),
                ],
              ),
              child: widget.child,
            );
          },
        ),
      ),
    );
  }
}
