import 'package:flutter/material.dart';
import 'dart:math' as math;

enum BackgroundStyle {
  hero,
  why,
  how,
  poc,
  footer,
}

class DynamicBackground extends StatefulWidget {
  final BackgroundStyle style;
  final Widget child;

  const DynamicBackground({
    super.key,
    required this.style,
    required this.child,
  });

  @override
  State<DynamicBackground> createState() => _DynamicBackgroundState();
}

class _DynamicBackgroundState extends State<DynamicBackground>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late AnimationController _flowController;
  
  List<GraphNode> _nodes = [];
  List<GraphEdge> _edges = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _pulseController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _flowController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    _generateGraph();
  }

  @override
  void didUpdateWidget(DynamicBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.style != widget.style) {
      _generateGraph();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    _flowController.dispose();
    super.dispose();
  }

  void _generateGraph() {
    _nodes.clear();
    _edges.clear();

    switch (widget.style) {
      case BackgroundStyle.hero:
        _generateHeroGraph();
        break;
      case BackgroundStyle.why:
        _generateWhyGraph();
        break;
      case BackgroundStyle.how:
        _generateHowGraph();
        break;
      case BackgroundStyle.poc:
        _generatePocGraph();
        break;
      case BackgroundStyle.footer:
        _generateFooterGraph();
        break;
    }
  }

  void _generateHeroGraph() {
    // Graph simple et élégant pour la section hero
    final nodeCount = 8;
    for (int i = 0; i < nodeCount; i++) {
      _nodes.add(GraphNode(
        id: i,
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        size: 3 + _random.nextDouble() * 4,
        isActive: i < 3,
      ));
    }

    // Créer des connexions en étoile
    for (int i = 1; i < nodeCount; i++) {
      _edges.add(GraphEdge(
        from: 0,
        to: i,
        isActive: i < 3,
      ));
    }
  }

  void _generateWhyGraph() {
    // Graph de comparaison avec deux clusters
    final leftCluster = 6;
    final rightCluster = 6;

    // Cluster gauche (RAG classique)
    for (int i = 0; i < leftCluster; i++) {
      _nodes.add(GraphNode(
        id: i,
        x: 0.2 + _random.nextDouble() * 0.15,
        y: 0.2 + _random.nextDouble() * 0.6,
        size: 2 + _random.nextDouble() * 3,
        isActive: false,
        color: Colors.grey.withOpacity(0.6),
      ));
    }

    // Cluster droit (Graph RAG)
    for (int i = leftCluster; i < leftCluster + rightCluster; i++) {
      _nodes.add(GraphNode(
        id: i,
        x: 0.65 + _random.nextDouble() * 0.15,
        y: 0.2 + _random.nextDouble() * 0.6,
        size: 3 + _random.nextDouble() * 4,
        isActive: true,
        color: const Color(0xFF00D4FF),
      ));
    }

    // Connexions dans chaque cluster
    for (int i = 0; i < leftCluster - 1; i++) {
      _edges.add(GraphEdge(
        from: i,
        to: i + 1,
        isActive: false,
        color: Colors.grey.withOpacity(0.4),
      ));
    }

    for (int i = leftCluster; i < leftCluster + rightCluster - 1; i++) {
      _edges.add(GraphEdge(
        from: i,
        to: i + 1,
        isActive: true,
        color: const Color(0xFF00D4FF),
      ));
    }
  }

  void _generateHowGraph() {
    // Graph en pipeline avec 3 étapes principales
    final steps = 3;
    final nodesPerStep = 4;

    for (int step = 0; step < steps; step++) {
      for (int i = 0; i < nodesPerStep; i++) {
        _nodes.add(GraphNode(
          id: step * nodesPerStep + i,
          x: 0.1 + (step * 0.4) + _random.nextDouble() * 0.1,
          y: 0.2 + _random.nextDouble() * 0.6,
          size: 2 + _random.nextDouble() * 3,
          isActive: step == 0,
          color: step == 0 ? const Color(0xFF00D4FF) : Colors.grey.withOpacity(0.6),
        ));
      }
    }

    // Connexions entre les étapes
    for (int step = 0; step < steps - 1; step++) {
      for (int i = 0; i < nodesPerStep; i++) {
        _edges.add(GraphEdge(
          from: step * nodesPerStep + i,
          to: (step + 1) * nodesPerStep + i,
          isActive: step == 0,
          color: step == 0 ? const Color(0xFF00D4FF) : Colors.grey.withOpacity(0.4),
        ));
      }
    }
  }

  void _generatePocGraph() {
    // Graph de performance avec métriques
    final centerNodes = 4;
    final satelliteNodes = 12;

    // Nœuds centraux (métriques principales)
    for (int i = 0; i < centerNodes; i++) {
      _nodes.add(GraphNode(
        id: i,
        x: 0.3 + (i * 0.4 / (centerNodes - 1)),
        y: 0.5,
        size: 4 + _random.nextDouble() * 3,
        isActive: true,
        color: const Color(0xFF00D4FF),
      ));
    }

    // Nœuds satellites
    for (int i = 0; i < satelliteNodes; i++) {
      final angle = (i / satelliteNodes) * 2 * math.pi;
      final radius = 0.15 + _random.nextDouble() * 0.1;
      _nodes.add(GraphNode(
        id: centerNodes + i,
        x: 0.5 + radius * math.cos(angle),
        y: 0.5 + radius * math.sin(angle),
        size: 1 + _random.nextDouble() * 2,
        isActive: true,
        color: const Color(0xFF00B4D8),
      ));
    }

    // Connexions des satellites aux centraux
    for (int i = 0; i < satelliteNodes; i++) {
      _edges.add(GraphEdge(
        from: centerNodes + i,
        to: i % centerNodes,
        isActive: true,
        color: const Color(0xFF00B4D8).withOpacity(0.6),
      ));
    }
  }

  void _generateFooterGraph() {
    // Graph de réseau complet pour le footer
    final nodeCount = 15;
    for (int i = 0; i < nodeCount; i++) {
      _nodes.add(GraphNode(
        id: i,
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        size: 2 + _random.nextDouble() * 3,
        isActive: true,
        color: const Color(0xFF00D4FF),
      ));
    }

    // Connexions aléatoires mais cohérentes
    for (int i = 0; i < nodeCount; i++) {
      final connections = 2 + _random.nextInt(3);
      for (int j = 0; j < connections; j++) {
        final target = _random.nextInt(nodeCount);
        if (target != i) {
          _edges.add(GraphEdge(
            from: i,
            to: target,
            isActive: true,
            color: const Color(0xFF00D4FF).withOpacity(0.4),
          ));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background gradient
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF0A0E27),
                const Color(0xFF1A1F3A),
                const Color(0xFF0F1419),
              ],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
        ),
        
        // Animated graph
        AnimatedBuilder(
          animation: Listenable.merge([_animationController, _pulseController, _flowController]),
          builder: (context, child) {
            return CustomPaint(
              size: Size.infinite,
              painter: _GraphPainter(
                nodes: _nodes,
                edges: _edges,
                animationValue: _animationController.value,
                pulseValue: _pulseController.value,
                flowValue: _flowController.value,
                style: widget.style,
              ),
            );
          },
        ),
        
        // Content
        widget.child,
      ],
    );
  }
}

class _GraphPainter extends CustomPainter {
  final List<GraphNode> nodes;
  final List<GraphEdge> edges;
  final double animationValue;
  final double pulseValue;
  final double flowValue;
  final BackgroundStyle style;

  _GraphPainter({
    required this.nodes,
    required this.edges,
    required this.animationValue,
    required this.pulseValue,
    required this.flowValue,
    required this.style,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Dessiner les arêtes
    for (final edge in edges) {
      _drawEdge(canvas, size, edge);
    }

    // Dessiner les nœuds
    for (final node in nodes) {
      _drawNode(canvas, size, node);
    }
  }

  void _drawEdge(Canvas canvas, Size size, GraphEdge edge) {
    final fromNode = nodes.firstWhere((n) => n.id == edge.from);
    final toNode = nodes.firstWhere((n) => n.id == edge.to);

    final fromX = fromNode.x * size.width;
    final fromY = fromNode.y * size.height;
    final toX = toNode.x * size.width;
    final toY = toNode.y * size.height;

    final paint = Paint()
      ..color = edge.color.withOpacity(edge.isActive ? 0.6 : 0.2)
      ..strokeWidth = edge.isActive ? 2.0 : 1.0
      ..style = PaintingStyle.stroke;

    if (edge.isActive) {
      // Animation de flux
      final animatedLength = 0.3 + (flowValue * 0.4);
      final path = Path();
      path.moveTo(fromX, fromY);
      
      // Courbe pour l'effet de flux
      final controlX = (fromX + toX) / 2 + (toY - fromY) * 0.2;
      final controlY = (fromY + toY) / 2 - (toX - fromX) * 0.2;
      path.quadraticBezierTo(controlX, controlY, toX, toY);
      
      final pathMetrics = path.computeMetrics();
      for (final pathMetric in pathMetrics) {
        final length = pathMetric.length;
        final animatedPath = pathMetric.extractPath(0, length * animatedLength);
        canvas.drawPath(animatedPath, paint);
      }
    } else {
      canvas.drawLine(Offset(fromX, fromY), Offset(toX, toY), paint);
    }
  }

  void _drawNode(Canvas canvas, Size size, GraphNode node) {
    final x = node.x * size.width;
    final y = node.y * size.height;
    final radius = node.size * (1 + pulseValue * 0.3);

    if (node.isActive) {
      // Effet de lueur
      final glowPaint = Paint()
        ..color = node.color.withOpacity(0.3 + pulseValue * 0.2)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(x, y), radius * 2, glowPaint);
    }

    // Nœud principal
    final paint = Paint()
      ..color = node.color.withOpacity(node.isActive ? 0.8 : 0.4)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(x, y), radius, paint);

    // Bordure
    final borderPaint = Paint()
      ..color = node.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawCircle(Offset(x, y), radius, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class GraphNode {
  final int id;
  final double x;
  final double y;
  final double size;
  final bool isActive;
  final Color color;

  GraphNode({
    required this.id,
    required this.x,
    required this.y,
    required this.size,
    required this.isActive,
    this.color = const Color(0xFF00D4FF),
  });
}

class GraphEdge {
  final int from;
  final int to;
  final bool isActive;
  final Color color;

  GraphEdge({
    required this.from,
    required this.to,
    required this.isActive,
    this.color = const Color(0xFF00D4FF),
  });
}





