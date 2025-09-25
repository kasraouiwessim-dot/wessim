import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'dynamic_background.dart';

class POCSection extends StatefulWidget {
  const POCSection({super.key});

  @override
  State<POCSection> createState() => _POCSectionState();
}

class _POCSectionState extends State<POCSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startAnimation() {
    if (!_isVisible) {
      setState(() => _isVisible = true);
      _animationController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DynamicBackground(
      style: BackgroundStyle.poc,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 24),
        child: Column(
        children: [
          // Section title
          Text(
            'Preuve de Concept',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 20),
          
          Text(
            'Découvrez les performances de Holograph',
            style: TextStyle(
              fontSize: 18,
              color: const Color(0xFF00D4FF),
              fontWeight: FontWeight.w300,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 80),
          
          // POC Metrics
          VisibilityDetector(
            key: const Key('poc_metrics'),
            onVisibilityChanged: (visibilityInfo) {
              if (visibilityInfo.visibleFraction > 0.3) {
                _startAnimation();
              }
            },
            child: Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF1A1F3A).withOpacity(0.8),
                    const Color(0xFF0F1419).withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF00D4FF).withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Métriques de Performance',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Performance bars
                  _PerformanceBar(
                    title: 'Précision des Réponses',
                    value: 0.94,
                    animationController: _animationController,
                    delay: 0,
                    color: const Color(0xFF00D4FF),
                  ),
                  const SizedBox(height: 30),
                  _PerformanceBar(
                    title: 'Temps de Réponse',
                    value: 0.87,
                    animationController: _animationController,
                    delay: 200,
                    color: const Color(0xFF00B4D8),
                  ),
                  const SizedBox(height: 30),
                  _PerformanceBar(
                    title: 'Taux de Satisfaction',
                    value: 0.91,
                    animationController: _animationController,
                    delay: 400,
                    color: const Color(0xFF00D4FF),
                  ),
                  const SizedBox(height: 30),
                  _PerformanceBar(
                    title: 'Fiabilité du Système',
                    value: 0.96,
                    animationController: _animationController,
                    delay: 600,
                    color: const Color(0xFF00B4D8),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 80),
          
          // Demo section
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF00D4FF).withOpacity(0.1),
                  const Color(0xFF00B4D8).withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF00D4FF).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.play_circle_filled,
                  size: 80,
                  color: const Color(0xFF00D4FF),
                ),
                const SizedBox(height: 20),
                Text(
                  'Démonstration Interactive',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Testez Holograph en temps réel avec vos propres documents',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _DemoButton(
                      icon: Icons.upload,
                      label: 'Uploader un Document',
                      onPressed: () {},
                    ),
                    const SizedBox(width: 20),
                    _DemoButton(
                      icon: Icons.chat,
                      label: 'Tester le Chat',
                      onPressed: () {},
                      isPrimary: true,
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(delay: 1000.ms, duration: 800.ms).slideY(begin: 0.3),
        ],
      ),
    );
  }
}

class _PerformanceBar extends StatelessWidget {
  final String title;
  final double value;
  final AnimationController animationController;
  final int delay;
  final Color color;

  const _PerformanceBar({
    required this.title,
    required this.value,
    required this.animationController,
    required this.delay,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final progress = Curves.easeOutCubic.transform(
          (animationController.value - (delay / 2000.0)).clamp(0.0, 1.0),
        );
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '${(value * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.white.withOpacity(0.1),
              ),
              child: Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width * 0.6 * value * progress,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      gradient: LinearGradient(
                        colors: [
                          color,
                          color.withOpacity(0.8),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DemoButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isPrimary;

  const _DemoButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isPrimary = false,
  });

  @override
  State<_DemoButton> createState() => _DemoButtonState();
}

class _DemoButtonState extends State<_DemoButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    if (widget.isPrimary) {
      _controller.repeat();
    }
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
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                gradient: widget.isPrimary
                    ? LinearGradient(
                        colors: [
                          const Color(0xFF00D4FF),
                          const Color(0xFF00B4D8),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                        ],
                      ),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: widget.isPrimary 
                      ? Colors.transparent 
                      : const Color(0xFF00D4FF),
                  width: 2,
                ),
                boxShadow: widget.isPrimary ? [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.3 + (_controller.value * 0.2)),
                    blurRadius: 20 + (_controller.value * 10),
                    spreadRadius: 2 + (_controller.value * 3),
                  ),
                ] : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.icon,
                    color: widget.isPrimary ? Colors.white : const Color(0xFF00D4FF),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: widget.isPrimary ? Colors.white : const Color(0xFF00D4FF),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
