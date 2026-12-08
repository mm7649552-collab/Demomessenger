import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

// ===== core/di/app_dependencies.dart =====
/// Minimal service locator. Swap the in-memory implementations for
/// Drift / WebSocket-backed ones later without touching the UI.
class AppDependencies {
  AppDependencies._();

  static final AppDependencies instance = AppDependencies._();

  final ChatRepository chatRepository = InMemoryChatRepository();
  final ConversationRepository conversationRepository =
      InMemoryConversationRepository();
}

// ===== core/navigation/app_routes.dart =====
Route<T> slideRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.08, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

// ===== core/theme/app_colors.dart =====
abstract final class AppColors {
  static const background = Color(0xFF23252B);
  static const surface = Color(0xFF2A2C33);
  static const surfaceLight = Color(0xFF32353D);
  static const surfaceDark = Color(0xFF1B1D22);

  static const shadowDark = Color(0xFF15161A);
  static const shadowLight = Color(0x14FFFFFF);

  static const accent = Color(0xFFEF4B4B);
  static const accentLight = Color(0xFFF56565);
  static const accentDark = Color(0xFFD13A3A);

  static const textPrimary = Color(0xFFF4F5F7);
  static const textSecondary = Color(0xFF9EA1AB);
  static const iconIdle = Color(0xFFDADCE2);

  static const divider = Color(0x14FFFFFF);
  static const border = Color(0x0FFFFFFF);
  static const online = Color(0xFF3DDC84);
}

// ===== core/theme/app_dimens.dart =====
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double xxl = 40;
}

abstract final class AppRadii {
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 22;
  static const double pill = 40;
}

// ===== core/theme/app_effects.dart =====
/// Shadows that create the soft "extruded" neumorphic look.
abstract final class AppShadows {
  static const raised = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(6, 6),
      blurRadius: 14,
    ),
    BoxShadow(
      color: AppColors.shadowLight,
      offset: Offset(-4, -4),
      blurRadius: 10,
    ),
  ];

  static const soft = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(3, 3),
      blurRadius: 8,
    ),
    BoxShadow(
      color: AppColors.shadowLight,
      offset: Offset(-2, -2),
      blurRadius: 6,
    ),
  ];

  static const accentGlow = <BoxShadow>[
    BoxShadow(
      color: Color(0x66EF4B4B),
      offset: Offset(0, 6),
      blurRadius: 14,
    ),
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(5, 5),
      blurRadius: 12,
    ),
  ];

  static const bubbleAccent = <BoxShadow>[
    BoxShadow(
      color: Color(0x40EF4B4B),
      offset: Offset(0, 4),
      blurRadius: 10,
    ),
    BoxShadow(
      color: AppColors.shadowDark,
      offset: Offset(3, 3),
      blurRadius: 8,
    ),
  ];
}

abstract final class AppGradients {
  static const raised = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF30323A), Color(0xFF25272D)],
  );

  /// Simulates an inner shadow (pressed / sunken surfaces).
  static const inset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1C20), Color(0xFF2A2C33)],
  );

  static const accent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.accentLight, AppColors.accentDark],
  );
}

// ===== core/theme/app_theme.dart =====
abstract final class AppTheme {
  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accentLight,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      textTheme: Typography.whiteMountainView.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceLight,
        contentTextStyle: const TextStyle(color: AppColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}

// ===== core/theme/app_typography.dart =====
abstract final class AppTextStyles {
  static const headline = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const title = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const name = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const body = TextStyle(
    fontSize: 15,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  static const preview = TextStyle(
    fontSize: 13,
    color: AppColors.textSecondary,
  );

  static const caption = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );

  static const time = TextStyle(
    fontSize: 11,
    color: Color(0xCCFFFFFF),
  );
}

// ===== core/utils/responsive.dart =====
/// Scales sizes gently with screen width (390 = design width).
abstract final class Responsive {
  static double scale(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return (width / 390).clamp(0.85, 1.15).toDouble();
  }

  static double s(BuildContext context, double value) =>
      value * scale(context);
}

// ===== core/utils/time_format.dart =====
/// 12-hour clock, e.g. "4:09 pm".
String formatClock(DateTime time) {
  final hour12 = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final suffix = time.hour >= 12 ? 'pm' : 'am';
  return '$hour12:$minute $suffix';
}

/// 24-hour clock, e.g. "12:35".
String formatClock24(DateTime time) {
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

// ===== core/widgets/bottom_navigation.dart =====
class NavItem {
  const NavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// Floating pill navigation. The selected destination is pressed in and red.
class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onChanged,
  });

  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          gradient: AppGradients.raised,
          boxShadow: AppShadows.raised,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (i) {
            final selected = i == currentIndex;
            return NeumorphicButton(
              size: 52,
              selected: selected,
              tooltip: items[i].label,
              onPressed: () => onChanged(i),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  items[i].icon,
                  key: ValueKey('${items[i].label}-$selected'),
                  size: 24,
                  color: selected ? AppColors.accent : AppColors.iconIdle,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ===== core/widgets/contact_avatar.dart =====
/// Circular avatar in a raised neumorphic ring. Falls back to initials on a
/// deterministic gradient (no network assets required).
class ContactAvatar extends StatelessWidget {
  const ContactAvatar({
    super.key,
    required this.name,
    this.size = 54,
    this.isOnline = false,
    this.imageProvider,
  });

  final String name;
  final double size;
  final bool isOnline;
  final ImageProvider? imageProvider;

  static const _palettes = <List<Color>>[
    [Color(0xFFEF7B6B), Color(0xFFB8465A)],
    [Color(0xFF6B8CEF), Color(0xFF4A5BB8)],
    [Color(0xFF6BD1B4), Color(0xFF3A8F86)],
    [Color(0xFFEFC36B), Color(0xFFB8803A)],
    [Color(0xFFB36BEF), Color(0xFF6E3AB8)],
  ];

  String get _initials {
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = _palettes[name.hashCode.abs() % _palettes.length];
    final ring = size * 0.06;
    final dot = size * 0.26;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: EdgeInsets.all(ring),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.raised,
              boxShadow: AppShadows.soft,
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: imageProvider == null
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: colors,
                      )
                    : null,
                image: imageProvider == null
                    ? null
                    : DecorationImage(image: imageProvider!, fit: BoxFit.cover),
              ),
              alignment: Alignment.center,
              child: imageProvider == null
                  ? Text(
                      _initials,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: size * 0.3,
                      ),
                    )
                  : null,
            ),
          ),
          if (isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: dot,
                height: dot,
                decoration: BoxDecoration(
                  color: AppColors.online,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ===== core/widgets/custom_app_bar.dart =====
/// Transparent top bar with optional leading widget, title and actions.
/// Wrap the page in a SafeArea; this widget does not add top insets.
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions = const [],
    this.height = 76,
  });

  final Widget title;
  final Widget? leading;
  final List<Widget> actions;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 14)],
            Expanded(child: title),
            for (final action in actions) ...[
              const SizedBox(width: 12),
              action,
            ],
          ],
        ),
      ),
    );
  }
}

// ===== core/widgets/feature_placeholder.dart =====
/// Shared scaffold for screens that arrive in later milestones.
class FeaturePlaceholder extends StatelessWidget {
  const FeaturePlaceholder({
    super.key,
    required this.title,
    required this.icon,
    required this.message,
  });

  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          CustomAppBar(title: Text(title, style: AppTextStyles.headline)),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 110),
                child: NeumorphicCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 44, color: AppColors.accent),
                      const SizedBox(height: 16),
                      Text(message,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.preview),
                    ],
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

// ===== core/widgets/neumorphic_button.dart =====
/// Round (or rounded-rect) button that visually presses into the surface.
class NeumorphicButton extends StatefulWidget {
  const NeumorphicButton({
    super.key,
    required this.child,
    this.onPressed,
    this.size = 48,
    this.width,
    this.accent = false,
    this.selected = false,
    this.circular = true,
    this.radius = AppRadii.md,
    this.tooltip,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final double size;

  /// Only used when [circular] is false.
  final double? width;
  final bool accent;
  final bool selected;
  final bool circular;
  final double radius;
  final String? tooltip;

  @override
  State<NeumorphicButton> createState() => _NeumorphicButtonState();
}

class _NeumorphicButtonState extends State<NeumorphicButton> {
  bool _down = false;

  void _setDown(bool value) {
    if (_down != value) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final pressed = _down || widget.selected;

    final Gradient gradient;
    final List<BoxShadow> shadows;
    if (pressed) {
      gradient = widget.accent ? AppGradients.accent : AppGradients.inset;
      shadows = const [];
    } else if (widget.accent) {
      gradient = AppGradients.accent;
      shadows = AppShadows.accentGlow;
    } else {
      gradient = AppGradients.raised;
      shadows = AppShadows.raised;
    }

    final decoration = BoxDecoration(
      shape: widget.circular ? BoxShape.circle : BoxShape.rectangle,
      borderRadius:
          widget.circular ? null : BorderRadius.circular(widget.radius),
      gradient: gradient,
      boxShadow: shadows,
      border: pressed && !widget.accent
          ? Border.all(color: AppColors.border)
          : null,
    );

    return Semantics(
      button: true,
      label: widget.tooltip,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: widget.onPressed == null ? null : (_) => _setDown(true),
        onTapUp: (_) => _setDown(false),
        onTapCancel: () => _setDown(false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          width: widget.circular ? widget.size : (widget.width ?? widget.size),
          height: widget.size,
          decoration: decoration,
          alignment: Alignment.center,
          child: AnimatedScale(
            duration: const Duration(milliseconds: 140),
            scale: _down ? 0.92 : 1,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

// ===== core/widgets/neumorphic_card.dart =====
/// Raised (default) or sunken ([inset]) rounded surface.
class NeumorphicCard extends StatelessWidget {
  const NeumorphicCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.radius = AppRadii.lg,
    this.inset = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool inset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: inset ? AppGradients.inset : AppGradients.raised,
        boxShadow: inset ? const [] : AppShadows.raised,
        border: inset ? Border.all(color: AppColors.border) : null,
      ),
      child: child,
    );
    if (onTap == null) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: card,
    );
  }
}

// ===== core/widgets/neumorphic_input.dart =====
/// Sunken pill-shaped text field.
class NeumorphicInput extends StatelessWidget {
  const NeumorphicInput({
    super.key,
    this.controller,
    this.hintText,
    this.prefix,
    this.suffix,
    this.onChanged,
    this.onSubmitted,
    this.height = 52,
    this.radius = AppRadii.pill,
    this.maxLines = 1,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
  });

  final TextEditingController? controller;
  final String? hintText;
  final Widget? prefix;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final double height;
  final double radius;
  final int maxLines;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: height),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: AppGradients.inset,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          if (prefix != null) ...[prefix!, const SizedBox(width: AppSpacing.sm)],
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              obscureText: obscureText,
              keyboardType: keyboardType,
              textInputAction: textInputAction,
              minLines: 1,
              maxLines: maxLines,
              cursorColor: AppColors.accent,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                hintText: hintText,
                hintStyle: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          if (suffix != null) ...[const SizedBox(width: AppSpacing.sm), suffix!],
        ],
      ),
    );
  }
}

// ===== core/widgets/unread_badge.dart =====
class UnreadBadge extends StatelessWidget {
  const UnreadBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();
    final label = count > 99 ? '99+' : '$count';
    return Container(
      constraints: const BoxConstraints(minWidth: 26),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.accentDark,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowDark,
            offset: Offset(2, 2),
            blurRadius: 5,
          ),
        ],
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ===== core/widgets/voice_record_button.dart =====
/// Hold-to-record microphone button with a pulsing ring while recording.
/// Actual audio capture is wired up later through the callbacks.
class VoiceRecordButton extends StatefulWidget {
  const VoiceRecordButton({
    super.key,
    this.size = 54,
    this.onRecordStart,
    this.onRecordEnd,
  });

  final double size;
  final VoidCallback? onRecordStart;

  /// [cancelled] is true when the gesture was interrupted.
  final ValueChanged<bool>? onRecordEnd;

  @override
  State<VoiceRecordButton> createState() => _VoiceRecordButtonState();
}

class _VoiceRecordButtonState extends State<VoiceRecordButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  bool _recording = false;

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _start() {
    setState(() => _recording = true);
    _pulse.repeat(reverse: true);
    widget.onRecordStart?.call();
  }

  void _stop({required bool cancelled}) {
    if (!_recording) return;
    setState(() => _recording = false);
    _pulse
      ..stop()
      ..value = 0;
    widget.onRecordEnd?.call(cancelled);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Hold to record a voice message',
      child: GestureDetector(
        onLongPressStart: (_) => _start(),
        onLongPressEnd: (_) => _stop(cancelled: false),
        onLongPressCancel: () => _stop(cancelled: true),
        child: AnimatedBuilder(
          animation: _pulse,
          builder: (context, child) {
            final double scale = 1.0 + (_recording ? _pulse.value * 0.14 : 0.0);
            return SizedBox(
              width: widget.size,
              height: widget.size,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  if (_recording)
                    Transform.scale(
                      scale: scale + 0.25,
                      child: Container(
                        width: widget.size,
                        height: widget.size,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0x33EF4B4B),
                        ),
                      ),
                    ),
                  Transform.scale(
                    scale: scale,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppGradients.accent,
                        boxShadow: AppShadows.accentGlow,
                      ),
                      child: const Icon(
                        Icons.mic_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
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

// ===== features/calls/presentation/calls_page.dart =====
class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) => const FeaturePlaceholder(
        title: 'Calls',
        icon: Icons.call_rounded,
        message: 'Call history and WebRTC voice/video calls come later.',
      );
}

// ===== features/chats/data/in_memory_chat_repository.dart =====
/// Demo data. Replace with a Drift-backed repository.
class InMemoryChatRepository implements ChatRepository {
  @override
  Future<List<Chat>> getChats() async {
    final now = DateTime.now();
    DateTime at(int h, int m) => DateTime(now.year, now.month, now.day, h, m);

    return [
      Chat(
        id: 'sara',
        name: 'Sara Sanders',
        lastMessage: 'Can you buy me dinner?',
        lastMessageAt: at(12, 35),
        unreadCount: 100,
        isOnline: true,
      ),
      Chat(
        id: 'doris',
        name: 'Doris Diaz',
        lastMessage: 'Read this article, it is so awesome..',
        lastMessageAt: at(12, 34),
        unreadCount: 150,
      ),
      Chat(
        id: 'dorothy',
        name: 'Dorothy Oliver',
        lastMessage: "Where you at? I'm here.",
        lastMessageAt: at(12, 33),
        unreadCount: 3,
        isOnline: true,
      ),
      Chat(
        id: 'rebecca',
        name: 'Rebecca Fox',
        lastMessage: 'What do you need?',
        lastMessageAt: at(12, 30),
      ),
      Chat(
        id: 'louisa',
        name: 'Louisa McCoy',
        lastMessage: 'Read this article, it is so sad... awesome..',
        lastMessageAt: at(12, 20),
      ),
      Chat(
        id: 'jasmine',
        name: 'Jasmine Freeman',
        lastMessage: 'Are you sure?',
        lastMessageAt: at(11, 58),
        isOnline: true,
      ),
      Chat(
        id: 'marie',
        name: 'Marie Lucas',
        lastMessage: 'I know that.',
        lastMessageAt: at(11, 10),
      ),
    ];
  }
}

// ===== features/chats/domain/entities/chat.dart =====
class Chat {
  const Chat({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.lastMessageAt,
    this.unreadCount = 0,
    this.isOnline = false,
  });

  final String id;
  final String name;
  final String lastMessage;
  final DateTime lastMessageAt;
  final int unreadCount;
  final bool isOnline;

  bool get hasUnread => unreadCount > 0;
}

// ===== features/chats/domain/repositories/chat_repository.dart =====
abstract interface class ChatRepository {
  Future<List<Chat>> getChats();
}

// ===== features/chats/domain/usecases/get_chats.dart =====
class GetChats {
  const GetChats(this._repository);

  final ChatRepository _repository;

  Future<List<Chat>> call({String query = ''}) async {
    final chats = await _repository.getChats();
    final q = query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? chats
        : chats
            .where((c) =>
                c.name.toLowerCase().contains(q) ||
                c.lastMessage.toLowerCase().contains(q))
            .toList();
    return [...filtered]
      ..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));
  }
}

// ===== features/chats/presentation/chats_controller.dart =====
class ChatsController extends ChangeNotifier {
  ChatsController(this._getChats);

  final GetChats _getChats;

  List<Chat> chats = const [];
  bool isLoading = true;
  String _query = '';

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    chats = await _getChats(query: _query);
    isLoading = false;
    notifyListeners();
  }

  Future<void> search(String query) {
    _query = query;
    return load();
  }
}

// ===== features/chats/presentation/pages/chats_page.dart =====
class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});

  /// Space reserved so the last tile can scroll above the floating nav bar.
  static const double bottomInset = 110;

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  late final ChatsController _controller = ChatsController(
    GetChats(AppDependencies.instance.chatRepository),
  )..load();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openChat(int index) {
    final chat = _controller.chats[index];
    Navigator.of(context).push(slideRoute(ConversationPage(chat: chat)));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          CustomAppBar(
            leading: const ContactAvatar(name: 'Me', size: 48),
            title: const Text('Chats', style: AppTextStyles.headline),
            actions: [
              NeumorphicButton(
                size: 46,
                accent: true,
                tooltip: 'New chat',
                onPressed: () {},
                child: const Icon(Icons.add_rounded,
                    color: Colors.white, size: 28),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.md),
            child: NeumorphicInput(
              hintText: 'Search',
              onChanged: _controller.search,
              prefix: const Icon(Icons.search_rounded,
                  color: AppColors.textSecondary, size: 22),
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: _controller,
              builder: (context, _) {
                if (_controller.isLoading && _controller.chats.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accent,
                      strokeWidth: 2.5,
                    ),
                  );
                }
                if (_controller.chats.isEmpty) {
                  return const Center(
                    child: Text('No conversations found',
                        style: AppTextStyles.preview),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: ChatsPage.bottomInset),
                  itemCount: _controller.chats.length,
                  separatorBuilder: (_, __) => const Divider(
                    height: 1,
                    indent: 92,
                    color: AppColors.divider,
                  ),
                  itemBuilder: (context, i) => ChatTile(
                    chat: _controller.chats[i],
                    onTap: () => _openChat(i),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ===== features/chats/presentation/widgets/chat_tile.dart =====
class ChatTile extends StatelessWidget {
  const ChatTile({super.key, required this.chat, required this.onTap});

  final Chat chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            ContactAvatar(
              name: chat.name,
              size: Responsive.s(context, 56),
              isOnline: chat.isOnline,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.name,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    chat.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.preview,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatClock24(chat.lastMessageAt),
                  style: AppTextStyles.caption.copyWith(
                    fontSize: 14,
                    color: chat.hasUnread
                        ? AppColors.accent
                        : AppColors.textSecondary,
                    fontWeight:
                        chat.hasUnread ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 22,
                  child: UnreadBadge(count: chat.unreadCount),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ===== features/conversation/data/in_memory_conversation_repository.dart =====
class InMemoryConversationRepository implements ConversationRepository {
  final Map<String, List<Message>> _store = {};
  int _counter = 0;

  static const _replies = [
    'Sounds like a good idea!',
    'Haha, true.',
    'Give me five minutes.',
    'Tell me more!',
  ];

  String _nextId() => 'm${_counter++}';

  List<Message> _seed(String chatId) {
    final now = DateTime.now();
    DateTime ago(int minutes) => now.subtract(Duration(minutes: minutes));
    return [
      Message(
        id: _nextId(),
        chatId: chatId,
        text: 'Hey! It has been a while',
        sentAt: ago(8),
        isMine: false,
      ),
      Message(
        id: _nextId(),
        chatId: chatId,
        text: "What's up?",
        sentAt: ago(7),
        isMine: false,
      ),
      Message(
        id: _nextId(),
        chatId: chatId,
        text: 'Hello, how are you?',
        sentAt: ago(6),
        isMine: true,
        status: MessageStatus.read,
      ),
      Message(
        id: _nextId(),
        chatId: chatId,
        text: 'I wonder if you would like to watch a movie tonight?',
        sentAt: ago(5),
        isMine: true,
        status: MessageStatus.read,
      ),
      Message(
        id: _nextId(),
        chatId: chatId,
        text: 'Sounds like a good idea!',
        sentAt: ago(4),
        isMine: false,
      ),
    ];
  }

  @override
  Future<List<Message>> getMessages(String chatId) async {
    return List.of(_store.putIfAbsent(chatId, () => _seed(chatId)));
  }

  @override
  Future<Message> sendMessage(String chatId, String text) async {
    final list = _store.putIfAbsent(chatId, () => _seed(chatId));
    final message = Message(
      id: _nextId(),
      chatId: chatId,
      text: text,
      sentAt: DateTime.now(),
      isMine: true,
      status: MessageStatus.delivered,
    );
    list.add(message);
    return message;
  }

  @override
  Future<Message> receiveDemoReply(String chatId) async {
    final list = _store.putIfAbsent(chatId, () => _seed(chatId));
    final message = Message(
      id: _nextId(),
      chatId: chatId,
      text: _replies[_counter % _replies.length],
      sentAt: DateTime.now(),
      isMine: false,
    );
    list.add(message);
    return message;
  }
}

// ===== features/conversation/domain/entities/message.dart =====
enum MessageStatus { sending, sent, delivered, read }

class Message {
  const Message({
    required this.id,
    required this.chatId,
    required this.text,
    required this.sentAt,
    required this.isMine,
    this.status = MessageStatus.sent,
  });

  final String id;
  final String chatId;
  final String text;
  final DateTime sentAt;
  final bool isMine;
  final MessageStatus status;
}

// ===== features/conversation/domain/repositories/conversation_repository.dart =====
abstract interface class ConversationRepository {
  Future<List<Message>> getMessages(String chatId);
  Future<Message> sendMessage(String chatId, String text);

  /// Demo-only: produces a fake incoming reply until real signaling exists.
  Future<Message> receiveDemoReply(String chatId);
}

// ===== features/conversation/domain/usecases/get_messages.dart =====
class GetMessages {
  const GetMessages(this._repository);

  final ConversationRepository _repository;

  Future<List<Message>> call(String chatId) => _repository.getMessages(chatId);
}

// ===== features/conversation/domain/usecases/send_message.dart =====
class SendMessage {
  const SendMessage(this._repository);

  final ConversationRepository _repository;

  Future<Message?> call(String chatId, String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return null;
    return _repository.sendMessage(chatId, trimmed);
  }
}

// ===== features/conversation/presentation/conversation_controller.dart =====
class ConversationController extends ChangeNotifier {
  ConversationController({
    required this.chatId,
    required ConversationRepository repository,
  })  : _repository = repository,
        _getMessages = GetMessages(repository),
        _sendMessage = SendMessage(repository);

  final String chatId;
  final ConversationRepository _repository;
  final GetMessages _getMessages;
  final SendMessage _sendMessage;

  List<Message> messages = const [];
  bool isTyping = false;
  bool _disposed = false;
  Timer? _replyTimer;

  Future<void> load() async {
    messages = await _getMessages(chatId);
    _notify();
  }

  Future<void> send(String text) async {
    final sent = await _sendMessage(chatId, text);
    if (sent == null) return;
    messages = [...messages, sent];
    isTyping = true;
    _notify();

    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 1600), () async {
      final reply = await _repository.receiveDemoReply(chatId);
      if (_disposed) return;
      messages = [...messages, reply];
      isTyping = false;
      _notify();
    });
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _replyTimer?.cancel();
    super.dispose();
  }
}

// ===== features/conversation/presentation/pages/conversation_page.dart =====
class ConversationPage extends StatefulWidget {
  const ConversationPage({super.key, required this.chat});

  final Chat chat;

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  late final ConversationController _controller = ConversationController(
    chatId: widget.chat.id,
    repository: AppDependencies.instance.conversationRepository,
  )..load();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _status {
    if (_controller.isTyping) return 'Typing...';
    return widget.chat.isOnline ? 'Online' : 'Offline';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => CustomAppBar(
                leading: NeumorphicButton(
                  size: 44,
                  tooltip: 'Back',
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: const Icon(Icons.arrow_back_rounded,
                      color: AppColors.accent, size: 22),
                ),
                title: Row(
                  children: [
                    ContactAvatar(
                      name: widget.chat.name,
                      size: 46,
                      isOnline: widget.chat.isOnline,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.chat.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.title,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _status,
                            style: AppTextStyles.caption.copyWith(
                              color: _controller.isTyping
                                  ? AppColors.accent
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                actions: [
                  NeumorphicButton(
                    size: 42,
                    tooltip: 'Voice call',
                    onPressed: () {},
                    child: const Icon(Icons.call_rounded,
                        color: AppColors.accent, size: 20),
                  ),
                  NeumorphicButton(
                    size: 42,
                    tooltip: 'Video call',
                    onPressed: () {},
                    child: const Icon(Icons.videocam_rounded,
                        color: AppColors.accent, size: 22),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, _) {
                  final messages = _controller.messages;
                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                    itemCount: messages.length + 1,
                    itemBuilder: (context, index) {
                      // Reversed list: last index is the visual top.
                      if (index == messages.length) {
                        return const Padding(
                          padding: EdgeInsets.only(bottom: 14),
                          child: Center(
                            child:
                                Text('Today', style: AppTextStyles.preview),
                          ),
                        );
                      }
                      final message = messages[messages.length - 1 - index];
                      return MessageBubble(
                        key: ValueKey(message.id),
                        message: message,
                      );
                    },
                  );
                },
              ),
            ),
            MessageInputBar(onSend: _controller.send),
          ],
        ),
      ),
    );
  }
}

// ===== features/conversation/presentation/widgets/message_bubble.dart =====
class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final maxWidth = MediaQuery.sizeOf(context).width * 0.78;
    final radius = BorderRadius.only(
      topLeft: const Radius.circular(16),
      topRight: const Radius.circular(16),
      bottomLeft: Radius.circular(mine ? 16 : 4),
      bottomRight: Radius.circular(mine ? 4 : 16),
    );

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: mine ? AppGradients.accent : AppGradients.raised,
              boxShadow: mine ? AppShadows.bubbleAccent : AppShadows.soft,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 12, 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(child: Text(message.text, style: AppTextStyles.body)),
                  const SizedBox(width: 10),
                  Text(
                    formatClock(message.sentAt),
                    style: AppTextStyles.time.copyWith(
                      color: mine
                          ? const Color(0xE6FFFFFF)
                          : AppColors.textSecondary,
                    ),
                  ),
                  if (mine) ...[
                    const SizedBox(width: 4),
                    Icon(
                      message.status == MessageStatus.sending
                          ? Icons.access_time_rounded
                          : (message.status == MessageStatus.sent
                              ? Icons.done_rounded
                              : Icons.done_all_rounded),
                      size: 14,
                      color: const Color(0xE6FFFFFF),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===== features/conversation/presentation/widgets/message_input_bar.dart =====
class MessageInputBar extends StatefulWidget {
  const MessageInputBar({super.key, required this.onSend});

  final ValueChanged<String> onSend;

  @override
  State<MessageInputBar> createState() => _MessageInputBarState();
}

class _MessageInputBarState extends State<MessageInputBar> {
  final TextEditingController _text = TextEditingController();
  bool _hasText = false;
  bool _recording = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _text.text.trim();
    if (value.isEmpty) return;
    widget.onSend(value);
    _text.clear();
    setState(() => _hasText = false);
  }

  Widget _inlineIcon(IconData icon, String label, {Color? color}) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: () {},
        child: Icon(icon, size: 22, color: color ?? AppColors.accent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: NeumorphicInput(
              controller: _text,
              hintText: _recording
                  ? 'Recording… release to send'
                  : 'Type a message',
              maxLines: 4,
              height: 54,
              prefix: _inlineIcon(
                  Icons.sentiment_satisfied_alt_rounded, 'Emoji'),
              suffix: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _inlineIcon(Icons.attach_file_rounded, 'Attach'),
                  const SizedBox(width: 14),
                  _inlineIcon(Icons.photo_camera_rounded, 'Camera'),
                ],
              ),
              textInputAction: TextInputAction.newline,
              onChanged: (v) {
                final has = v.trim().isNotEmpty;
                if (has != _hasText) setState(() => _hasText = has);
              },
            ),
          ),
          const SizedBox(width: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: _hasText
                ? NeumorphicButton(
                    key: const ValueKey('send'),
                    size: 54,
                    accent: true,
                    tooltip: 'Send message',
                    onPressed: _submit,
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 24),
                  )
                : VoiceRecordButton(
                    key: const ValueKey('mic'),
                    onRecordStart: () => setState(() => _recording = true),
                    onRecordEnd: (_) => setState(() => _recording = false),
                  ),
          ),
        ],
      ),
    );
  }
}

// ===== features/settings/presentation/settings_page.dart =====
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  static const _entries = <(IconData, String)>[
    (Icons.person_rounded, 'Profile'),
    (Icons.lock_rounded, 'Privacy and security'),
    (Icons.cloud_upload_rounded, 'Encrypted backup and restore'),
    (Icons.notifications_rounded, 'Notifications'),
    (Icons.perm_media_rounded, 'Media gallery'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const CustomAppBar(
            title: Text('Settings', style: AppTextStyles.headline),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
              itemCount: _entries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, i) {
                final (icon, label) = _entries[i];
                return NeumorphicCard(
                  onTap: () {},
                  child: Row(
                    children: [
                      Icon(icon, color: AppColors.accent),
                      const SizedBox(width: 16),
                      Expanded(child: Text(label, style: AppTextStyles.name)),
                      const Icon(Icons.chevron_right_rounded,
                          color: AppColors.textSecondary),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ===== features/shell/presentation/main_shell.dart =====
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _items = <NavItem>[
    NavItem(icon: Icons.chat_bubble_rounded, label: 'Chats'),
    NavItem(icon: Icons.donut_large_rounded, label: 'Status'),
    NavItem(icon: Icons.call_rounded, label: 'Calls'),
    NavItem(icon: Icons.settings_rounded, label: 'Settings'),
  ];

  static const _pages = <Widget>[
    ChatsPage(),
    StatusPage(),
    CallsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(index: _index, children: _pages),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              top: false,
              child: BottomNavigation(
                items: _items,
                currentIndex: _index,
                onChanged: (i) => setState(() => _index = i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== features/status/presentation/status_page.dart =====
class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  @override
  Widget build(BuildContext context) => const FeaturePlaceholder(
        title: 'Status',
        icon: Icons.donut_large_rounded,
        message: 'Status updates and the viewer arrive in the next milestone.',
      );
}

// ===== app.dart =====
class NeumorphicMessengerApp extends StatelessWidget {
  const NeumorphicMessengerApp({super.key});

  static const double _maxContentWidth = 560;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neumorphic Messenger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const MainShell(),
      // Keeps the layout phone-shaped on tablets / desktop windows.
      builder: (context, child) {
        final width = MediaQuery.sizeOf(context).width;
        return ColoredBox(
          color: AppColors.background,
          child: Center(
            child: SizedBox(
              width: width > _maxContentWidth ? _maxContentWidth : width,
              height: double.infinity,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}

// ===== main.dart =====
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Color(0xFF23252B),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const NeumorphicMessengerApp());
}
