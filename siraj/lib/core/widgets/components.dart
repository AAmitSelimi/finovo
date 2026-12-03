import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../design/siraj_tokens.dart';
import 'decor.dart';

/// Page background: theme gradient + faint geometric pattern in the corner.
class SirajBackground extends StatelessWidget {
  const SirajBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [t.backgroundTop, t.background],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            width: 180,
            height: 220,
            child: ShaderMask(
              shaderCallback: (r) => const RadialGradient(
                center: Alignment.topLeft,
                radius: 1.0,
                colors: [Colors.white, Colors.transparent],
              ).createShader(r),
              blendMode: BlendMode.dstIn,
              child: GeometricPattern(opacity: t.isDark ? 0.35 : 0.45),
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

/// The standard SIRAJ card. Glass effect in the Night theme.
class SirajCard extends StatelessWidget {
  const SirajCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(SirajSpace.l),
    this.color,
    this.borderColor,
    this.semanticLabel,
    this.clip = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;
  final String? semanticLabel;
  final bool clip;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final radius = BorderRadius.circular(SirajRadius.l);
    Widget content = Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(padding: padding, child: child),
      ),
    );
    final decorated = DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? t.surface,
        borderRadius: radius,
        border: Border.all(color: borderColor ?? t.border),
        boxShadow: t.glass
            ? null
            : [BoxShadow(color: t.shadow, blurRadius: 18, offset: const Offset(0, 6))],
      ),
      child: ClipRRect(borderRadius: radius, clipBehavior: clip ? Clip.antiAlias : Clip.none, child: content),
    );
    content = t.glass
        ? ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14), child: decorated),
          )
        : decorated;
    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      container: true,
      child: content,
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.icon, this.trailing});
  final String title;
  final IconData? icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Semantics(
      header: true,
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: t.primary),
            const SizedBox(width: SirajSpace.s),
          ],
          Expanded(
            child: Text(title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: t.textPrimary)),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class SirajProgressBar extends StatelessWidget {
  const SirajProgressBar({super.key, required this.value, this.height = 8});
  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: height,
        color: t.progressFill,
        backgroundColor: t.progressTrack,
      ),
    );
  }
}

/// Square shortcut tile used on the dashboard and hubs.
class ShortcutTile extends StatelessWidget {
  const ShortcutTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.variant = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int variant;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final bg = t.tileBackgrounds[variant % 4];
    final fg = t.tileForegrounds[variant % 4];
    return SirajCard(
      onTap: onTap,
      color: bg,
      borderColor: t.glass ? t.border : bg.withValues(alpha: 0),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      semanticLabel: label,
      child: ExcludeSemantics(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 30, color: fg),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(color: fg, height: 1.15),
            ),
          ],
        ),
      ),
    );
  }
}

/// Circular "chevron" button used on cards.
class CircleChevron extends StatelessWidget {
  const CircleChevron({super.key, this.onDark = false});
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final dir = Directionality.of(context);
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: onDark ? Colors.white.withValues(alpha: 0.16) : t.primarySoft,
      ),
      child: Icon(
        dir == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right,
        color: onDark ? Colors.white : t.primary,
        size: 22,
      ),
    );
  }
}

/// Small rounded label (e.g. verse reference).
class SirajChip extends StatelessWidget {
  const SirajChip(this.text, {super.key, this.background, this.foreground});
  final String text;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: background ?? t.accentSoft,
        borderRadius: BorderRadius.circular(SirajRadius.pill),
      ),
      child: Text(text,
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: foreground ?? t.textPrimary)),
    );
  }
}

/// A full-width informational empty/notice state.
class InfoState extends StatelessWidget {
  const InfoState({super.key, required this.icon, required this.title, this.body, this.action});
  final IconData icon;
  final String title;
  final String? body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Padding(
      padding: const EdgeInsets.all(SirajSpace.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 42, color: t.primary),
          const SizedBox(height: SirajSpace.m),
          Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
          if (body != null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(body!, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: t.textSecondary)),
          ],
          if (action != null) ...[const SizedBox(height: SirajSpace.l), action!],
        ],
      ),
    );
  }
}

/// Standard scrollable page with SIRAJ background and large title.
class SirajPage extends StatelessWidget {
  const SirajPage({super.key, required this.title, required this.children, this.actions, this.showBack = false});
  final String title;
  final List<Widget> children;
  final List<Widget>? actions;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SirajBackground(
        child: SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: false,
                floating: true,
                automaticallyImplyLeading: showBack,
                title: Text(title),
                actions: actions,
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(SirajSpace.page, SirajSpace.s, SirajSpace.page, 120),
                sliver: SliverList.list(children: children),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
