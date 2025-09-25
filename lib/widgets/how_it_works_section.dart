import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'dynamic_background.dart';

class HowItWorksSection extends StatefulWidget {
  const HowItWorksSection({super.key});

  @override
  State<HowItWorksSection> createState() => _HowItWorksSectionState();
}

class _HowItWorksSectionState extends State<HowItWorksSection>
    with TickerProviderStateMixin {
  late AnimationController _pipelineController;
  late AnimationController _stepController;
  bool _isVisible = false;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _pipelineController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    _stepController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pipelineController.dispose();
    _stepController.dispose();
    super.dispose();
  }

  void _startAnimation() {
    if (!_isVisible) {
      setState(() => _isVisible = true);
      _pipelineController.forward();
      _stepController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DynamicBackground(
      style: BackgroundStyle.how,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 24),
        child: Column(
        children: [
          // Section title
          Text(
            'Comment ça marche ?',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 20),
          
          Text(
            'Un pipeline animé en 3 étapes',
            style: TextStyle(
              fontSize: 18,
              color: const Color(0xFF00D4FF),
              fontWeight: FontWeight.w300,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 80),
          
          // Pipeline visualization
          VisibilityDetector(
            key: const Key('pipeline'),
            onVisibilityChanged: (visibilityInfo) {
              if (visibilityInfo.visibleFraction > 0.3) {
                _startAnimation();
              }
            },
            child: Container(
              height: 400,
              child: Stack(
                children: [
                  // Pipeline flow
                  _PipelineFlow(
                    controller: _pipelineController,
                  ),
                  
                  // Steps
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _PipelineStep(
                        step: 1,
                        title: 'Documents',
                        description: 'Ingestion et traitement\ndes documents sources',
                        icon: Icons.description,
                        controller: _stepController,
                        delay: 0,
                      ),
                      _PipelineStep(
                        step: 2,
                        title: 'Graphe',
                        description: 'Construction du graphe\nde connaissances',
                        icon: Icons.account_tree,
                        controller: _stepController,
                        delay: 500,
                      ),
                      _PipelineStep(
                        step: 3,
                        title: 'Chatbot',
                        description: 'Interface conversationnelle\nintelligente',
                        icon: Icons.chat,
                        controller: _stepController,
                        delay: 1000,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 80),
          
          // Detailed explanation
          Container(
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
                  'Un processus révolutionnaire',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Holograph transforme vos documents en un système d\'intelligence artificielle conversationnelle grâce à une approche de Graph RAG qui dépasse les limitations traditionnelles.',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _FeatureItem(
                      icon: Icons.speed,
                      title: 'Rapide',
                      description: 'Traitement en temps réel',
                    ),
                    _FeatureItem(
                      icon: Icons.verified,
                      title: 'Fiable',
                      description: 'Réponses vérifiables',
                    ),
                    _FeatureItem(
                      icon: Icons.insights,
                      title: 'Intelligent',
                      description: 'Compréhension contextuelle',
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

class _PipelineFlow extends StatelessWidget {
  final AnimationController controller;

  const _PipelineFlow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size(MediaQuery.of(context).size.width, 400),
          painter: _PipelinePainter(controller.value),
        );
      },
    );
  }
}

class _PipelinePainter extends CustomPainter {
  final double progress;

  _PipelinePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D4FF)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final glowPaint = Paint()
      ..color = const Color(0xFF00D4FF).withOpacity(0.3)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    final path = Path();
    final glowPath = Path();

    // Starting point
    final startX = size.width * 0.15;
    final startY = size.height * 0.5;
    
    // First curve to second step
    final midX1 = size.width * 0.35;
    final midY1 = size.height * 0.3;
    final endX1 = size.width * 0.5;
    final endY1 = size.height * 0.5;

    // Second curve to third step
    final midX2 = size.width * 0.65;
    final midY2 = size.height * 0.3;
    final endX2 = size.width * 0.85;
    final endY2 = size.height * 0.5;

    // Draw the pipeline path
    path.moveTo(startX, startY);
    path.quadraticBezierTo(midX1, midY1, endX1, endY1);
    path.quadraticBezierTo(midX2, midY2, endX2, endY2);

    glowPath.addPath(path, Offset.zero);

    // Draw glow effect
    canvas.drawPath(glowPath, glowPaint);
    
    // Draw animated progress
    if (progress > 0) {
      final animatedPath = Path();
      final pathMetrics = path.computeMetrics();
      
      for (final pathMetric in pathMetrics) {
        final length = pathMetric.length;
        final animatedLength = length * progress;
        final animatedPathSegment = pathMetric.extractPath(0, animatedLength);
        animatedPath.addPath(animatedPathSegment, Offset.zero);
      }
      
      canvas.drawPath(animatedPath, paint);
    }

    // Draw connection points
    _drawConnectionPoint(canvas, startX, startY, progress > 0);
    _drawConnectionPoint(canvas, endX1, endY1, progress > 0.5);
    _drawConnectionPoint(canvas, endX2, endY2, progress > 0.8);
  }

  void _drawConnectionPoint(Canvas canvas, double x, double y, bool isActive) {
    final paint = Paint()
      ..color = isActive ? const Color(0xFF00D4FF) : Colors.grey
      ..style = PaintingStyle.fill;

    final glowPaint = Paint()
      ..color = const Color(0xFF00D4FF).withOpacity(0.3)
      ..style = PaintingStyle.fill;

    if (isActive) {
      canvas.drawCircle(Offset(x, y), 12, glowPaint);
    }
    canvas.drawCircle(Offset(x, y), 8, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _PipelineStep extends StatelessWidget {
  final int step;
  final String title;
  final String description;
  final IconData icon;
  final AnimationController controller;
  final int delay;

  const _PipelineStep({
    required this.step,
    required this.title,
    required this.description,
    required this.icon,
    required this.controller,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final progress = Curves.easeOutCubic.transform(
          (controller.value - (delay / 2000.0)).clamp(0.0, 1.0),
        );

        return Transform.scale(
          scale: 0.8 + (0.2 * progress),
          child: Opacity(
            opacity: progress,
            child: Container(
              width: 200,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1F3A).withOpacity(0.8),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: progress > 0.5 
                      ? const Color(0xFF00D4FF) 
                      : const Color(0xFF00D4FF).withOpacity(0.3),
                  width: 2,
                ),
                boxShadow: progress > 0.5 ? [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ] : null,
              ),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: progress > 0.5 
                          ? const Color(0xFF00D4FF).withOpacity(0.2)
                          : Colors.grey.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      icon,
                      size: 30,
                      color: progress > 0.5 
                          ? const Color(0xFF00D4FF)
                          : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: progress > 0.5 ? Colors.white : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: progress > 0.5 ? Colors.white70 : Colors.grey,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFF00D4FF).withOpacity(0.2),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Icon(
            icon,
            size: 30,
            color: const Color(0xFF00D4FF),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}
