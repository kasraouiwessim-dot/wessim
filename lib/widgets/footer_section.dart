import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dynamic_background.dart';

class FooterSection extends StatefulWidget {
  const FooterSection({super.key});

  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection>
    with TickerProviderStateMixin {
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DynamicBackground(
      style: BackgroundStyle.footer,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 24),
        child: Column(
        children: [
          // CTA Section
          Container(
            padding: const EdgeInsets.all(60),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF00D4FF).withOpacity(0.1),
                  const Color(0xFF00B4D8).withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFF00D4FF).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              children: [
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
                        'Prêt à révolutionner votre IA ?',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 20),
                
                Text(
                  'Prenez rendez-vous avec notre équipe pour découvrir comment Holograph peut transformer votre entreprise.',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 40),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _CTAButton(
                      label: 'Prendre Rendez-vous',
                      onPressed: () {},
                      isPrimary: true,
                    ),
                    const SizedBox(width: 20),
                    _CTAButton(
                      label: 'Voir la Démo',
                      onPressed: () {},
                      isPrimary: false,
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 80),
          
          // Contact Info
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F3A).withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF00D4FF).withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Contactez-nous',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ContactItem(
                      icon: Icons.email,
                      title: 'Email',
                      value: 'contact@holograph.ai',
                    ),
                    _ContactItem(
                      icon: Icons.phone,
                      title: 'Téléphone',
                      value: '+33 1 23 45 67 89',
                    ),
                    _ContactItem(
                      icon: Icons.location_on,
                      title: 'Adresse',
                      value: 'Paris, France',
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.3),
          
          const SizedBox(height: 60),
          
          // Footer
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: const Color(0xFF00D4FF).withOpacity(0.2),
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Holograph',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF00D4FF),
                        letterSpacing: 1.2,
                      ),
                    ),
                    Row(
                      children: [
                        _SocialButton(
                          icon: Icons.linkedin,
                          onPressed: () {},
                        ),
                        const SizedBox(width: 16),
                        _SocialButton(
                          icon: Icons.twitter,
                          onPressed: () {},
                        ),
                        const SizedBox(width: 16),
                        _SocialButton(
                          icon: Icons.github,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  '© 2024 Holograph. Tous droits réservés.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 800.ms).slideY(begin: 0.3),
        ],
      ),
    );
  }
}

class _CTAButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isPrimary;

  const _CTAButton({
    required this.label,
    required this.onPressed,
    required this.isPrimary,
  });

  @override
  State<_CTAButton> createState() => _CTAButtonState();
}

class _CTAButtonState extends State<_CTAButton>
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
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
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
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: widget.isPrimary ? Colors.white : const Color(0xFF00D4FF),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ContactItem({
    required this.icon,
    required this.title,
    required this.value,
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
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF00D4FF),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: 1.0 + (_controller.value * 0.1),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _isHovered 
                      ? const Color(0xFF00D4FF).withOpacity(0.2)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF00D4FF).withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: Icon(
                  widget.icon,
                  size: 20,
                  color: _isHovered ? const Color(0xFF00D4FF) : Colors.white54,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
