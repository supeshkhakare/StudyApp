import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../view_model/providers/auth_provider.dart';

/// Reusable gradient header used across NextLearn.
/// Matches the reference screenshot:
/// - Purple gradient (vibrant purple-to-violet)
/// - Bottom rounded corners (32px)
/// - Top row:
///    - Left: User avatar with green online status dot
///    - Center: NextLearn circular badge monogram "NL" + "NEXTLEARN" text
///    - Right: Chat icon bubble & Notification bell with badge "1"
/// - Bottom greeting row:
///    - "Hello, [Name] 👋"
///    - "Ready to learn today?"
class GradientHeader extends StatelessWidget {
  /// If true, the greeting ("Hello, [name] 👋") is shown.
  /// If false, [pageTitle] is shown instead.
  final bool showGreeting;

  /// Shown when [showGreeting] is false.
  final String pageTitle;

  /// Subtitle shown below the greeting or page title.
  final String subtitle;

  /// Optional extra widgets in the trailing slot of the top row.
  final List<Widget> actions;

  const GradientHeader({
    Key? key,
    this.showGreeting = true,
    this.pageTitle = '',
    this.subtitle = '',
    this.actions = const [],
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF8B5CF6), // Vibrant purple
            Color(0xFF7C3AED), // Deep violet
            Color(0xFF6D28D9), // Royal purple
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x337C3AED),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top Brand & Action Row ──────────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left: Avatar with online dot
                  _UserAvatar(),

                  const SizedBox(width: 14),

                  // Center/Left Brand: "NL" circle pill + "NEXTLEARN"
                  _BrandPill(),

                  const Spacer(),

                  // Right: Chat bubble icon button
                  _HeaderCircularButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    onTap: () {
                      Navigator.of(context).pushNamed('/chatbot');
                    },
                  ),

                  const SizedBox(width: 8),

                  // Right: Notification Bell with unread badge '1'
                  _NotificationButton(
                    unreadCount: 1,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No new notifications'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),

                  ...actions,
                ],
              ),

              const SizedBox(height: 22),

              // ── Greeting or Page Title Content ──────────────────────────
              showGreeting
                  ? _GreetingContent()
                  : _PageTitleContent(
                      title: pageTitle,
                      subtitle: subtitle,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _UserAvatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(0.6),
              width: 2,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 26,
            ),
          ),
        ),
        // Green active status dot
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981), // Emerald green
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF7C3AED), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _BrandPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.22),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'NL',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'NEXTLEARN',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

class _HeaderCircularButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderCircularButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  final int unreadCount;
  final VoidCallback onTap;

  const _NotificationButton({
    required this.unreadCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 21,
              ),
            ),
          ),
          if (unreadCount > 0)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(
                  minWidth: 17,
                  minHeight: 17,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFFEF4444), // Coral Red badge
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _GreetingContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userName = context.select<AuthProvider, String>(
      (auth) => auth.user?.name ?? 'Supesh',
    );
    final displayName = userName.isNotEmpty ? userName : 'Supesh';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                'Hello, $displayName',
                style: GoogleFonts.inter(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              '👋',
              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Ready to learn today?',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.white.withOpacity(0.85),
          ),
        ),
      ],
    );
  }
}

class _PageTitleContent extends StatelessWidget {
  final String title;
  final String subtitle;

  const _PageTitleContent({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: -0.5,
          ),
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.85),
            ),
          ),
        ],
      ],
    );
  }
}
