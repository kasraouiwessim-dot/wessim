import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'dynamic_background.dart';

class WhyHolographSection extends StatefulWidget {
  const WhyHolographSection({super.key});

  @override
  State<WhyHolographSection> createState() => _WhyHolographSectionState();
}

class _WhyHolographSectionState extends State<WhyHolographSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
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
      style: BackgroundStyle.why,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 24),
        child: Column(
        children: [
          // Section title
          Text(
            'Pourquoi Holograph ?',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 20),
          
          Text(
            'Visuel comparatif',
            style: TextStyle(
              fontSize: 18,
              color: const Color(0xFF00D4FF),
              fontWeight: FontWeight.w300,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 80),
          
          // Comparison cards
          VisibilityDetector(
            key: const Key('comparison_cards'),
            onVisibilityChanged: (visibilityInfo) {
              if (visibilityInfo.visibleFraction > 0.3) {
                _startAnimation();
              }
            },
            child: Column(
              children: [
                _ComparisonCard(
                  title: 'Fidélité (Faithfulness)',
                  description: 'Moins d\'hallucinations, réponses plus fiables',
                  ragValue: 0.55,
                  graphRagValue: 0.92,
                  animationController: _animationController,
                  delay: 0,
                ),
                const SizedBox(height: 40),
                _ComparisonCard(
                  title: 'Traçabilité (Explainability)',
                  description: 'Chaque réponse est vérifiable et auditable',
                  ragValue: 0.30,
                  graphRagValue: 0.95,
                  animationController: _animationController,
                  delay: 200,
                ),
                const SizedBox(height: 40),
                _ComparisonCard(
                  title: 'Contexte récupéré (Recall)',
                  description: 'Meilleure récupération des données pertinentes',
                  ragValue: 0.68,
                  graphRagValue: 0.90,
                  animationController: _animationController,
                  delay: 400,
                ),
                const SizedBox(height: 40),
                _ComparisonCard(
                  title: 'Complexité de requête',
                  description: 'Capable de gérer des questions complexes multi-entités',
                  ragValue: 0.40,
                  graphRagValue: 0.85,
                  animationController: _animationController,
                  delay: 600,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 80),
          
          // Final message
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
                Text(
                  'Holograph met fin aux limites du RAG classique.',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Place à une nouvelle génération d\'IA explicables et fiables.',
                  style: TextStyle(
                    fontSize: 20,
                    color: const Color(0xFF00D4FF),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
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
                ),
              ],
            ),
          ).animate().fadeIn(delay: 1000.ms, duration: 800.ms).slideY(begin: 0.3),
        ],
      ),
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  final String title;
  final String description;
  final double ragValue;
  final double graphRagValue;
  final AnimationController animationController;
  final int delay;

  const _ComparisonCard({
    required this.title,
    required this.description,
    required this.ragValue,
    required this.graphRagValue,
    required this.animationController,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F3A).withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF00D4FF).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 30),
          
          // Comparison bars
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RAG Classique',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white60,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _AnimatedBar(
                      value: ragValue,
                      color: Colors.grey,
                      animationController: animationController,
                      delay: delay,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(ragValue * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Graph RAG',
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color(0xFF00D4FF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _AnimatedBar(
                      value: graphRagValue,
                      color: const Color(0xFF00D4FF),
                      animationController: animationController,
                      delay: delay + 300,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(graphRagValue * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color(0xFF00D4FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  final double value;
  final Color color;
  final AnimationController animationController;
  final int delay;

  const _AnimatedBar({
    required this.value,
    required this.color,
    required this.animationController,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final progress = Curves.easeOutCubic.transform(
          (animationController.value - (delay / 2000.0)).clamp(0.0, 1.0),
        );
        
        return Container(
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.white.withOpacity(0.1),
          ),
          child: Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.3 * value * progress,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: LinearGradient(
                    colors: [
                      color,
                      color.withOpacity(0.8),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ],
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
