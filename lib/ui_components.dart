import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';

class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
        PointerDeviceKind.unknown,
      };

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }
}

class LuxuryBrandLogo extends StatelessWidget {
  final double titleSize;
  final double subtitleSize;

  const LuxuryBrandLogo({
    super.key,
    this.titleSize = 30,
    this.subtitleSize = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: RichText(
            softWrap: false,
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.8,
                fontFamily: 'Times New Roman',
                height: 1.0,
              ),
              children: [
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: _outlinedText(
                    'THE',
                    fill: const Color(0xFF40E0D0),
                    outline: const Color(0xFFD4AF37),
                    fontSize: titleSize,
                    letterSpacing: 1.8,
                  ),
                ),
                const WidgetSpan(child: SizedBox(width: 6)),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: _outlinedText(
                    'W',
                    fill: const Color(0xFF25D366),
                    outline: const Color(0xFFD4AF37),
                    fontSize: titleSize,
                    letterSpacing: 1.8,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: _outlinedText(
                    'A',
                    fill: const Color(0xFFD4AF37),
                    outline: const Color(0xFFD4AF37),
                    fontSize: titleSize,
                    letterSpacing: 1.8,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: _outlinedText(
                    'L',
                    fill: const Color(0xFFD4AF37),
                    outline: const Color(0xFFD4AF37),
                    fontSize: titleSize,
                    letterSpacing: 1.8,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: _outlinedGradientText(
                    'L',
                    outline: const Color(0xFFD4AF37),
                    fontSize: titleSize,
                    letterSpacing: 1.8,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'WhatsApp',
          style: TextStyle(
            color: const Color(0xFF25D366),
            fontSize: subtitleSize,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.4,
            height: 1.0,
          ),
        ),
        Text(
          'GLOBAL BUSINESS BRIDGE',
          style: TextStyle(
            color: const Color(0xFFD4AF37),
            fontSize: subtitleSize,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.4,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

Widget _outlinedText(
  String text, {
  required Color fill,
  required Color outline,
  required double fontSize,
  required double letterSpacing,
}) {
  return Stack(
    alignment: Alignment.center,
    children: [
      Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          letterSpacing: letterSpacing,
          fontFamily: 'Times New Roman',
          foreground: Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = outline,
        ),
      ),
      Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          letterSpacing: letterSpacing,
          fontFamily: 'Times New Roman',
          color: fill,
        ),
      ),
    ],
  );
}

Widget _outlinedGradientText(
  String text, {
  required Color outline,
  required double fontSize,
  required double letterSpacing,
}) {
  return Stack(
    alignment: Alignment.center,
    children: [
      Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          letterSpacing: letterSpacing,
          fontFamily: 'Times New Roman',
          foreground: Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = outline,
        ),
      ),
      ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFFCAF45)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(bounds),
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w900,
            letterSpacing: letterSpacing,
            fontFamily: 'Times New Roman',
            color: Colors.white,
          ),
        ),
      ),
    ],
  );
}

class GreenAppFrame extends StatefulWidget {
  final Widget body;
  final Widget? bottomBarChild;
  final double topBarHeight;
  final double bottomBarHeight;

  const GreenAppFrame({
    super.key,
    required this.body,
    this.bottomBarChild,
    this.topBarHeight = 24,
    this.bottomBarHeight = 92,
  });

  @override
  State<GreenAppFrame> createState() => _GreenAppFrameState();
}

class _GreenAppFrameState extends State<GreenAppFrame> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00162B),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.fromLTRB(2, widget.topBarHeight, 2, widget.bottomBarHeight),
                child: widget.body,
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: IgnorePointer(
                child: Container(
                  height: widget.topBarHeight,
                  color: const Color(0xFF25D366),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: IgnorePointer(
                child: Container(width: 2, color: const Color(0xFF25D366)),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: IgnorePointer(
                child: Container(width: 2, color: const Color(0xFF25D366)),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                height: widget.bottomBarHeight,
                width: double.infinity,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(color: const Color(0xFF25D366)),
                      ),
                    ),
                    if (widget.bottomBarChild != null)
                      Positioned.fill(child: widget.bottomBarChild!)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedPremiumButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const AnimatedPremiumButton({super.key, required this.text, required this.onPressed});

  @override
  State<AnimatedPremiumButton> createState() => _AnimatedPremiumButtonState();
}

class _AnimatedPremiumButtonState extends State<AnimatedPremiumButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFD4AF37), Color(0xFFF1C40F)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFD4AF37).withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: Text(
            widget.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF001F3F),
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 2.0,
            ),
          ),
        ),
      ),
    );
  }
}

class SmartCategoryEngine extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final List<Color>? gradient;

  const SmartCategoryEngine({
    super.key,
    required this.name,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: isSelected
                      ? (gradient ?? const [Color(0xFFD4AF37), Color(0xFFB8860B)])
                      : (gradient ?? const [Color(0xFFD4AF37), Color(0xFFB8860B)]).map((c) => c.withOpacity(0.32)).toList(),
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.transparent,
                  width: 2,
                ),
                boxShadow: isSelected
                    ? [BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.5), blurRadius: 15, offset: const Offset(0, 5))]
                    : [],
              ),
              child: Icon(icon, color: Colors.white, size: 30),
            ),
            const SizedBox(height: 10),
            Text(
              name.toUpperCase(),
              style: TextStyle(
                color: isSelected ? const Color(0xFFD4AF37) : Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GlobalFooterNavigation extends StatelessWidget {
  const GlobalFooterNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

const List<Map<String, dynamic>> masterCategories = [
  {
    'name': 'Food & Dining',
    'icon': Icons.restaurant_rounded,
    'tags': ['food', 'dining', 'restaurant', 'cafe', 'bakery', 'pizza', 'burger', 'delivery'],
    'gradient': [Color(0xFFFF6B6B), Color(0xFFFFA94D)],
  },
  {
    'name': 'Logistics',
    'icon': Icons.local_shipping_rounded,
    'tags': ['logistics', 'shipping', 'freight', 'cargo', 'delivery', 'container', 'import', 'export'],
    'gradient': [Color(0xFF4D96FF), Color(0xFF6BCB77)],
  },
  {
    'name': 'Tech',
    'icon': Icons.devices_rounded,
    'tags': ['tech', 'software', 'app', 'computer', 'repair', 'gadgets', 'electronics', 'it'],
    'gradient': [Color(0xFF845EC2), Color(0xFF00C9A7)],
  },
  {
    'name': 'Real Estate',
    'icon': Icons.apartment_rounded,
    'tags': ['real estate', 'property', 'home', 'rent', 'house', 'apartment', 'broker'],
    'gradient': [Color(0xFF00B8A9), Color(0xFF3D5A80)],
  },
  {
    'name': 'Automotive',
    'icon': Icons.directions_car_rounded,
    'tags': ['auto', 'car', 'vehicle', 'garage', 'mechanic', 'tires', 'parts'],
    'gradient': [Color(0xFFFFA62B), Color(0xFFFF6B35)],
  },
  {
    'name': 'Beauty',
    'icon': Icons.face_retouching_natural_rounded,
    'tags': ['beauty', 'salon', 'barber', 'makeup', 'spa', 'skincare', 'cosmetics'],
    'gradient': [Color(0xFFFF4D8D), Color(0xFFFF8FB1)],
  },
  {
    'name': 'Health',
    'icon': Icons.favorite_rounded,
    'tags': ['health', 'clinic', 'doctor', 'pharmacy', 'wellness', 'medical', 'dentist'],
    'gradient': [Color(0xFF00D1B2), Color(0xFF2EC4B6)],
  },
  {
    'name': 'Construction',
    'icon': Icons.construction_rounded,
    'tags': ['construction', 'builder', 'cement', 'materials', 'contractor', 'tools'],
    'gradient': [Color(0xFF9B5DE5), Color(0xFF3A86FF)],
  },
  {
    'name': 'Finance',
    'icon': Icons.account_balance_rounded,
    'tags': ['finance', 'bank', 'accounting', 'loan', 'tax', 'invest', 'payment'],
    'gradient': [Color(0xFF2F80ED), Color(0xFF56CCF2)],
  },
  {
    'name': 'Import/Export',
    'icon': Icons.swap_horiz_rounded,
    'tags': ['import', 'export', 'international', 'trade', 'customs', 'cargo', 'shipping'],
    'gradient': [Color(0xFF00B4D8), Color(0xFF0077B6)],
  },
  {
    'name': 'Fashion',
    'icon': Icons.checkroom_rounded,
    'tags': ['fashion', 'clothing', 'shoes', 'boutique', 'style', 'apparel', 'luxury'],
    'gradient': [Color(0xFFFFC2E2), Color(0xFFFF8FAB)],
  },
  {
    'name': 'Education',
    'icon': Icons.school_rounded,
    'tags': ['education', 'school', 'course', 'academy', 'tutor', 'training', 'learning'],
    'gradient': [Color(0xFF4361EE), Color(0xFF4CC9F0)],
  },
  {
    'name': 'Travel',
    'icon': Icons.flight_takeoff_rounded,
    'tags': ['travel', 'tourism', 'hotel', 'booking', 'tour', 'flight', 'vacation'],
    'gradient': [Color(0xFF06D6A0), Color(0xFF118AB2)],
  },
  {
    'name': 'Legal',
    'icon': Icons.gavel_rounded,
    'tags': ['legal', 'law', 'attorney', 'notary', 'court', 'consulting'],
    'gradient': [Color(0xFF5F0F40), Color(0xFF9A031E)],
  },
  {
    'name': 'Home Services',
    'icon': Icons.home_repair_service_rounded,
    'tags': ['home', 'plumbing', 'electrician', 'cleaning', 'repair', 'maintenance', 'service'],
    'gradient': [Color(0xFFF8961E), Color(0xFFF9C74F)],
  },
  {
    'name': 'Agriculture',
    'icon': Icons.agriculture_rounded,
    'tags': ['agriculture', 'farm', 'produce', 'food supply', 'crops', 'fresh'],
    'gradient': [Color(0xFF2D6A4F), Color(0xFF74C69D)],
  },
  {
    'name': 'Security',
    'icon': Icons.security_rounded,
    'tags': ['security', 'cctv', 'guard', 'alarm', 'protection', 'safe'],
    'gradient': [Color(0xFF1D3557), Color(0xFF457B9D)],
  },
  {
    'name': 'Entertainment',
    'icon': Icons.movie_rounded,
    'tags': ['entertainment', 'music', 'event', 'party', 'dj', 'media'],
    'gradient': [Color(0xFF6A4C93), Color(0xFFB5179E)],
  },
  {
    'name': 'Pets',
    'icon': Icons.pets_rounded,
    'tags': ['pets', 'veterinary', 'dog', 'cat', 'animal', 'grooming'],
    'gradient': [Color(0xFF8ECAE6), Color(0xFF219EBC)],
  },
  {
    'name': 'Electronics',
    'icon': Icons.memory_rounded,
    'tags': ['electronics', 'tv', 'phone', 'laptop', 'audio', 'gadget', 'repair'],
    'gradient': [Color(0xFF3A0CA3), Color(0xFF7209B7)],
  },
  {
    'name': 'Marketing',
    'icon': Icons.campaign_rounded,
    'tags': ['marketing', 'ads', 'branding', 'social media', 'promotion', 'seo'],
    'gradient': [Color(0xFFFFC371), Color(0xFFFF5F6D)],
  },
  {
    'name': 'Hospitality',
    'icon': Icons.bed_rounded,
    'tags': ['hospitality', 'hotel', 'lodge', 'guesthouse', 'resort', 'airbnb'],
    'gradient': [Color(0xFF56CCF2), Color(0xFF2F80ED)],
  },
  {
    'name': 'Sports & Fitness',
    'icon': Icons.fitness_center_rounded,
    'tags': ['sports', 'fitness', 'gym', 'training', 'coach', 'health club'],
    'gradient': [Color(0xFF43E97B), Color(0xFF38F9D7)],
  },
];
