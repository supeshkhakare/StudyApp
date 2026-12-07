import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/study_provider.dart';
import '../../../view_model/providers/potd_provider.dart';
import '../../../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── Colors (pixel-sampled from original video) ──────────────────────────
  static const Color _textColor = Color(0xFF4D4D4D);   // "Next" & "earn" text
  static const Color _boxColor  = Color(0xFF3A3A3A);   // dark rounded square
  static const Color _bgColor   = Color(0xFFFFFFFF);   // pure white background

  // ── Animation controllers ────────────────────────────────────────────────
  late AnimationController _iconScaleController;   // icon pop-in
  late AnimationController _textRevealController;  // text slide-in
  late AnimationController _holdController;        // hold before navigate

  // icon: scale from 0 → 1 with slight overshoot (elastic)
  late Animation<double> _iconScale;

  // "Next" slides from left  (offset X: -1 → 0)
  late Animation<double> _leftTextSlide;

  // "earn" slides from right (offset X: +1 → 0)
  late Animation<double> _rightTextSlide;

  // text opacity fade-in
  late Animation<double> _textOpacity;

  @override
  void initState() {
    super.initState();

    // ── Phase 1: Icon appears (0 – 600ms) ─────────────────────────────────
    _iconScaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _iconScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _iconScaleController,
        curve: Curves.elasticOut,   // gives the slight bounce seen in video
      ),
    );

    // ── Phase 2: Text slides in (starts at 400ms, runs 800ms) ─────────────
    _textRevealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _leftTextSlide = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _textRevealController,
        curve: Curves.easeOutCubic,
      ),
    );

    _rightTextSlide = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _textRevealController,
        curve: Curves.easeOutCubic,
      ),
    );

    _textOpacity = Tween<double>(begin: 1.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textRevealController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    // ── Phase 3: Hold then navigate (optional) ────────────────────────────
    _holdController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // Start the animation sequence
    _startAnimationSequence();
  }

  Future<void> _startAnimationSequence() async {
    // Small initial delay so the screen is fully rendered
    await Future.delayed(const Duration(milliseconds: 300));

    // Phase 1: Icon scales in
    await _iconScaleController.forward();

    // Phase 2: Text slides in (slight overlap with icon settle)
    await Future.delayed(const Duration(milliseconds: 100));
    await _textRevealController.forward();

    // --- DATA FETCHING START ---
    if (mounted) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final studyProvider = Provider.of<StudyProvider>(context, listen: false);
      
      if (authProvider.status == AuthStatus.authenticated) {
        // Wait for user's full profile to be loaded from DB (gets semester)
        await authProvider.refreshUser();
        
        final user = authProvider.user;
        if (user != null) {
          print('[DEBUG] SplashScreen: Initializing data for Semester ${user.semester}');
          // Initialize study data (subjects and videos)
          await studyProvider.initializeData(user.semester ?? 1);

          // Initialize Problem of the Day (POTD) - Preloading
          if (mounted) {
            final potdProvider = Provider.of<POTDProvider>(context, listen: false);
            // We don't necessarily need to 'await' this if we want to proceed fast, 
            // but the user wants it available on home screen, so we await the initial load.
            await potdProvider.initialize(user.semester ?? 1, user.id ?? '');
          }
        }
      }
    }
    // --- DATA FETCHING END ---

    // Hold the final logo for a moment
    await _holdController.forward();

    if (mounted) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.projectInfo);
    }
  }

  @override
  void dispose() {
    _iconScaleController.dispose();
    _textRevealController.dispose();
    _holdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _iconScaleController,
            _textRevealController,
          ]),
          builder: (context, child) {
            return _buildLogo(context);
          },
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    // Box size is clamped so on wide desktop web browsers it won't overflow
    final double screenW = MediaQuery.of(context).size.width;
    final double boxSize = (screenW * 0.13).clamp(42.0, 60.0);
    final double fontSize = boxSize * 0.87;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── "Next" — slides in from left ──────────────────────────────────
        ClipRect(
          child: FractionalTranslation(
            translation: Offset(_leftTextSlide.value, 0),
            child: Opacity(
              opacity: _textOpacity.value,
              child: Text(
                'Next',
                style: TextStyle(
                  fontFamily: GoogleFonts.nunito().fontFamily,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w400,
                  color: _textColor,
                  letterSpacing: -0.5,
                  height: 1.0,
                ),
              ),
            ),
          ),
        ),

        // ── [L] Icon box — scales in from center ──────────────────────────
        Transform.scale(
          scale: _iconScale.value,
          child: _buildIconBox(boxSize),
        ),

        // ── "earn" — slides in from right ─────────────────────────────────
        ClipRect(
          child: FractionalTranslation(
            translation: Offset(_rightTextSlide.value, 0),
            child: Opacity(
              opacity: _textOpacity.value,
              child: Text(
                'earn',
                style: TextStyle(
                  fontFamily: GoogleFonts.nunito().fontFamily,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w400,
                  color: _textColor,
                  letterSpacing: -0.5,
                  height: 1.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconBox(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _boxColor,
        borderRadius: BorderRadius.circular(size * 0.18), // ~18% radius like video
      ),
      alignment: Alignment.center,
      child: Text(
        'L',
        style: TextStyle(
          fontFamily: GoogleFonts.nunito().fontFamily,
          fontSize: size * 0.60,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          height: 1.0,
        ),
      ),
    );
  }
}
