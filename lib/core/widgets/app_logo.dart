import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Creative animated logo for the Adaptive Fitness Coach app
class AppLogo extends StatefulWidget {
  final double size;
  final bool animated;
  final bool showText;

  const AppLogo({
    super.key,
    this.size = 80,
    this.animated = true,
    this.showText = true,
  });

  @override
  State<AppLogo> createState() => _AppLogoState();
}

class _AppLogoState extends State<AppLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
      ),
    );

    _rotateAnimation = Tween<double>(begin: 0, end: 0.05).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );

    if (widget.animated) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: widget.animated ? _pulseAnimation.value : 1.0,
              child: Transform.rotate(
                angle: widget.animated ? _rotateAnimation.value : 0,
                child: child,
              ),
            );
          },
          child: _buildLogo(),
        ),
        if (widget.showText) ...[
          SizedBox(height: widget.size * 0.2),
          _buildLogoText(),
        ],
      ],
    );
  }

  Widget _buildLogo() {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.size * 0.25),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF667EEA),
            Color(0xFF764BA2),
            Color(0xFFFF6B6B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667EEA).withOpacity(0.4),
            blurRadius: widget.size * 0.3,
            offset: Offset(0, widget.size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background pattern
          CustomPaint(
            size: Size(widget.size, widget.size),
            painter: LogoPatternPainter(),
          ),
          // Main icon - stylized person exercising
          CustomPaint(
            size: Size(widget.size * 0.6, widget.size * 0.6),
            painter: FitnessIconPainter(),
          ),
          // Pulse ring
          Container(
            width: widget.size * 0.85,
            height: widget.size * 0.85,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.size * 0.2),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoText() {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFFFF6B6B)],
          ).createShader(bounds),
          child: Text(
            'FitCoach',
            style: TextStyle(
              fontSize: widget.size * 0.3,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
        ),
        Text(
          'ADAPTIVE FITNESS',
          style: TextStyle(
            fontSize: widget.size * 0.1,
            fontWeight: FontWeight.w500,
            color: AppColors.textGrey,
            letterSpacing: 3,
          ),
        ),
      ],
    );
  }
}

/// Small logo for app bar and compact spaces
class AppLogoSmall extends StatelessWidget {
  final double size;

  const AppLogoSmall({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.25),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF667EEA),
            Color(0xFF764BA2),
          ],
        ),
      ),
      child: Center(
        child: CustomPaint(
          size: Size(size * 0.5, size * 0.5),
          painter: FitnessIconPainter(),
        ),
      ),
    );
  }
}

/// Custom painter for the fitness icon
class FitnessIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final center = Offset(size.width / 2, size.height / 2);

    // Head
    canvas.drawCircle(
      Offset(center.dx, size.height * 0.15),
      size.width * 0.12,
      paint,
    );

    // Body
    final bodyPath = Path();
    bodyPath.moveTo(center.dx, size.height * 0.28);
    bodyPath.lineTo(center.dx, size.height * 0.6);
    canvas.drawPath(bodyPath, paint);

    // Arms (raised like exercising)
    final armsPath = Path();
    // Left arm
    armsPath.moveTo(center.dx, size.height * 0.35);
    armsPath.lineTo(size.width * 0.15, size.height * 0.2);
    armsPath.lineTo(size.width * 0.1, size.height * 0.4);
    // Right arm
    armsPath.moveTo(center.dx, size.height * 0.35);
    armsPath.lineTo(size.width * 0.85, size.height * 0.2);
    armsPath.lineTo(size.width * 0.9, size.height * 0.4);
    canvas.drawPath(armsPath, paint);

    // Legs (in running/exercise pose)
    final legsPath = Path();
    // Left leg
    legsPath.moveTo(center.dx, size.height * 0.6);
    legsPath.lineTo(size.width * 0.25, size.height * 0.9);
    // Right leg
    legsPath.moveTo(center.dx, size.height * 0.6);
    legsPath.lineTo(size.width * 0.75, size.height * 0.75);
    legsPath.lineTo(size.width * 0.85, size.height * 0.95);
    canvas.drawPath(legsPath, paint);

    // Energy/motion lines
    final energyPaint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.04
      ..strokeCap = StrokeCap.round;

    // Motion lines around the figure
    canvas.drawLine(
      Offset(size.width * 0.05, size.height * 0.3),
      Offset(size.width * 0.0, size.height * 0.35),
      energyPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.95, size.height * 0.3),
      Offset(size.width * 1.0, size.height * 0.35),
      energyPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Custom painter for background pattern
class LogoPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Draw subtle grid pattern
    for (var i = 0; i < 5; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }

    // Draw diagonal accent
    final accentPaint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width * 0.7, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height * 0.3);
    path.close();
    canvas.drawPath(path, accentPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Splash screen logo with animation
class SplashLogo extends StatefulWidget {
  const SplashLogo({super.key});

  @override
  State<SplashLogo> createState() => _SplashLogoState();
}

class _SplashLogoState extends State<SplashLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: const AppLogo(size: 120, animated: false),
          ),
        );
      },
    );
  }
}
