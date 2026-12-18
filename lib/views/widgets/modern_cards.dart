import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme.dart';

/// Modern elevated surface card with subtle gradient, crisp border, and soft shadow.
class SurfaceCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool highlighted;
  final Color? borderColor;
  final Gradient? gradient;
  final VoidCallback? onTap;

  const SurfaceCard({
    super.key,
    required this.child,
    this.borderRadius = 22,
    this.padding,
    this.margin,
    this.highlighted = false,
    this.borderColor,
    this.gradient,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveBorder = borderColor ??
        (highlighted ? colors.goldBorder : colors.borderSubtle);

    final decoration = BoxDecoration(
      gradient: gradient ??
          (highlighted
              ? LinearGradient(
                  colors: [
                    colors.cardColorLight,
                    colors.cardColor,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : colors.surfaceGradient),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: effectiveBorder, width: highlighted ? 1.2 : 1),
      boxShadow: [
        BoxShadow(
          color: colors.shadowColor.withValues(alpha: isDark ? 0.35 : 0.08),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
        if (highlighted)
          BoxShadow(
            color: colors.goldAccent.withValues(alpha: isDark ? 0.08 : 0.12),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
      ],
    );

    final body = Container(
      padding: padding,
      decoration: decoration,
      child: child,
    );

    if (onTap == null) {
      return Container(margin: margin, child: body);
    }

    return Container(
      margin: margin,
      decoration: decoration,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius),
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius),
          splashColor: colors.goldAccent.withValues(alpha: 0.10),
          highlightColor: colors.goldAccent.withValues(alpha: 0.05),
          onTap: onTap,
          child: Padding(
            padding: padding ?? EdgeInsets.zero,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Modern Bento action card with a subtle corner glow and clipped watermark.
class BentoActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? badgeText;
  final Color? accentColor;
  final VoidCallback onTap;

  const BentoActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.badgeText,
    this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final accent = accentColor ?? colors.goldAccent;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: colors.surfaceGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withValues(alpha: isDark ? 0.35 : 0.07),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashColor: accent.withValues(alpha: 0.10),
            child: Stack(
              children: [
                // Subtle corner radial glow
                Positioned(
                  top: -30,
                  right: -30,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          accent.withValues(alpha: isDark ? 0.16 : 0.12),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                // Watermark icon
                Positioned(
                  right: -10,
                  bottom: -12,
                  child: Icon(
                    icon,
                    size: 68,
                    color: accent.withValues(alpha: isDark ? 0.06 : 0.07),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.28),
                              ),
                            ),
                            child: Icon(icon, color: accent, size: 19),
                          ),
                          if (badgeText != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                badgeText!,
                                style: TextStyle(
                                  color: accent,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 15.5,
                          letterSpacing: -0.1,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Modern horizontal rail poster card for Surah picks.
class SurahPosterCard extends StatelessWidget {
  final int surahId;
  final String title;
  final String subtitle;
  final String coverAsset;
  final bool isPlaying;
  final VoidCallback onTap;

  const SurahPosterCard({
    super.key,
    required this.surahId,
    required this.title,
    required this.subtitle,
    required this.coverAsset,
    this.isPlaying = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          gradient: colors.surfaceGradient,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isPlaying ? colors.goldBorder : colors.borderSubtle,
            width: isPlaying ? 1.2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: isDark ? 0.38 : 0.09),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(coverAsset, fit: BoxFit.cover),
                    // Subtle dark scrim for contrast
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.15),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.55),
                          ],
                          stops: const [0.0, 0.45, 1.0],
                        ),
                      ),
                    ),
                    // Top-left surah number pill
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.16),
                          ),
                        ),
                        child: Text(
                          surahId.toString().padLeft(2, '0'),
                          style: TextStyle(
                            color: colors.goldBright,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    // Bottom-right play orb
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: colors.goldGradient,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: colors.goldAccent.withValues(alpha: 0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          isPlaying
                              ? LucideIcons.audioLines
                              : LucideIcons.play,
                          color: colors.background,
                          size: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(13, 11, 13, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: isPlaying
                            ? colors.goldAccent
                            : colors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        letterSpacing: -0.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modern list card for Surahs with semantic revelation badge & geometric number tile.
class SurahListCard extends StatelessWidget {
  final int surahId;
  final String name;
  final bool isMakki;
  final int startPage;
  final bool isCurrent;
  final VoidCallback onTap;

  const SurahListCard({
    super.key,
    required this.surahId,
    required this.name,
    required this.isMakki,
    required this.startPage,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final placeLabel = isMakki ? 'Mekkoise' : 'Médinoise';
    final badgeColor = isMakki ? colors.goldAccent : colors.emeraldAccent;

    return SurfaceCard(
      borderRadius: 22,
      highlighted: isCurrent,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      onTap: onTap,
      child: Row(
        children: [
          // Number badge
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: isCurrent ? colors.goldGradient : null,
              color: isCurrent ? null : colors.surfaceElevated,
              borderRadius: BorderRadius.circular(15),
              border: isCurrent
                  ? null
                  : Border.all(color: colors.goldAccent.withValues(alpha: 0.22)),
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: colors.goldAccent.withValues(alpha: 0.25),
                        blurRadius: 10,
                      ),
                    ]
                  : null,
            ),
            child: Text(
              surahId.toString(),
              style: TextStyle(
                color: isCurrent ? colors.background : colors.goldAccent,
                fontWeight: FontWeight.w700,
                fontSize: 14.5,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isCurrent ? colors.goldBright : colors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    letterSpacing: -0.1,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2.5,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: badgeColor.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Text(
                        placeLabel,
                        style: TextStyle(
                          color: badgeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      LucideIcons.bookOpen,
                      size: 12,
                      color: colors.textSecondary.withValues(alpha: 0.75),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'p. $startPage',
                      style: TextStyle(
                        color: colors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: isCurrent ? colors.goldGradient : null,
              color: isCurrent ? null : colors.surfaceElevated,
              shape: BoxShape.circle,
              border: isCurrent
                  ? null
                  : Border.all(color: colors.borderSubtle),
            ),
            child: Icon(
              isCurrent ? LucideIcons.audioLines : LucideIcons.play,
              color: isCurrent ? colors.background : colors.goldAccent,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}

/// Editorial quote card for Verse of the Day & Featured quotes.
class EditorialQuoteCard extends StatelessWidget {
  final String label;
  final String quote;
  final String source;
  final IconData badgeIcon;
  final Widget? trailing;

  const EditorialQuoteCard({
    super.key,
    required this.label,
    required this.quote,
    required this.source,
    this.badgeIcon = LucideIcons.sparkles,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: colors.surfaceGradient,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: colors.goldBorder),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withValues(alpha: isDark ? 0.36 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: [
            // Soft radial gold glow top-right
            Positioned(
              top: -45,
              right: -45,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      colors.goldAccent.withValues(alpha: isDark ? 0.14 : 0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: colors.goldAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: colors.goldAccent.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(badgeIcon, color: colors.goldAccent, size: 13),
                            const SizedBox(width: 6),
                            Text(
                              label,
                              style: TextStyle(
                                color: colors.goldAccent,
                                fontSize: 10.5,
                                letterSpacing: 1.1,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      ?trailing,
                    ],
                  ),
                  const SizedBox(height: 14),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 3,
                          decoration: BoxDecoration(
                            gradient: colors.goldGradient,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            quote,
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 22,
                              height: 1.32,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w600,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    source,
                    style: TextStyle(
                      color: colors.goldAccent,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grouped settings container for MoreScreen with clean hairline dividers.
class SettingsGroupCard extends StatelessWidget {
  final List<Widget> children;

  const SettingsGroupCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: colors.surfaceGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withValues(alpha: isDark ? 0.32 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          children: [
            for (int i = 0; i < children.length; i++) ...[
              children[i],
              if (i < children.length - 1)
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 68,
                  color: colors.borderSubtle,
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Modern 2-column visual cover card for Favorites and Downloads grids.
class SurahGridCard extends StatelessWidget {
  final int surahId;
  final String title;
  final String subtitle;
  final String badgeText;
  final Color badgeColor;
  final String coverAsset;
  final bool isPlaying;
  final IconData actionIcon;
  final Color? actionColor;
  final VoidCallback onActionTap;
  final VoidCallback onTap;

  const SurahGridCard({
    super.key,
    required this.surahId,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.badgeColor,
    required this.coverAsset,
    required this.isPlaying,
    required this.actionIcon,
    this.actionColor,
    required this.onActionTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: colors.surfaceGradient,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isPlaying ? colors.goldBorder : colors.borderSubtle,
            width: isPlaying ? 1.3 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: isDark ? 0.35 : 0.06),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(coverAsset, fit: BoxFit.cover),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.25),
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.55),
                            ],
                            stops: const [0.0, 0.45, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          child: Text(
                            surahId.toString().padLeft(2, '0'),
                            style: TextStyle(
                              color: colors.goldBright,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: onActionTap,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.52),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.16),
                              ),
                            ),
                            child: Icon(
                              actionIcon,
                              size: 15,
                              color: actionColor ?? Colors.white,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        bottom: 8,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            gradient: colors.goldGradient,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: colors.goldAccent.withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            isPlaying
                                ? LucideIcons.audioLines
                                : LucideIcons.play,
                            color: colors.background,
                            size: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                            isPlaying ? colors.goldAccent : colors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        letterSpacing: -0.1,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              color: badgeColor,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colors.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modern 2-column card for Reciters grid.
class ReciterGridCard extends StatelessWidget {
  final String name;
  final int surahTotal;
  final bool isSelected;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback onTap;

  const ReciterGridCard({
    super.key,
    required this.name,
    required this.surahTotal,
    required this.isSelected,
    this.isFavorite = false,
    this.onFavoriteTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final initial = name.isNotEmpty ? name[0].toUpperCase() : 'R';

    return SurfaceCard(
      borderRadius: 24,
      highlighted: isSelected,
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: isSelected ? colors.goldGradient : null,
                  color: isSelected ? null : colors.surfaceElevated,
                  shape: BoxShape.circle,
                  border: isSelected
                      ? null
                      : Border.all(
                          color: colors.goldAccent.withValues(alpha: 0.28),
                        ),
                ),
                child: Text(
                  initial,
                  style: GoogleFonts.cormorantGaramond(
                    color: isSelected ? colors.background : colors.goldAccent,
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onFavoriteTap != null)
                    GestureDetector(
                      onTap: onFavoriteTap,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: isFavorite
                              ? colors.goldAccent.withValues(alpha: 0.14)
                              : colors.surfaceElevated,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isFavorite
                                ? colors.goldBorder
                                : colors.borderSubtle,
                          ),
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : LucideIcons.heart,
                          color: isFavorite
                              ? colors.goldAccent
                              : colors.textSecondary,
                          size: 14,
                        ),
                      ),
                    ),
                  if (isSelected) ...[
                    const SizedBox(width: 6),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        gradient: colors.goldGradient,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        LucideIcons.check,
                        color: colors.background,
                        size: 15,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const Spacer(),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isSelected ? colors.goldBright : colors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 15,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: (isSelected ? colors.goldAccent : colors.textSecondary)
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$surahTotal sourates',
              style: TextStyle(
                color: isSelected ? colors.goldAccent : colors.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Modern 2-column Bento card for the 114 Surahs catalog.
class SurahBentoCard extends StatelessWidget {
  final int surahId;
  final String name;
  final bool isMakki;
  final int startPage;
  final String? coverAsset;
  final bool isCurrent;
  final VoidCallback onTap;

  const SurahBentoCard({
    super.key,
    required this.surahId,
    required this.name,
    required this.isMakki,
    required this.startPage,
    this.coverAsset,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isMakki ? colors.goldAccent : colors.emeraldAccent;
    final placeLabel = isMakki ? 'Mekkoise' : 'Médinoise';

    return Container(
      decoration: BoxDecoration(
        gradient: colors.surfaceGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isCurrent ? colors.goldBorder : colors.borderSubtle,
          width: isCurrent ? 1.3 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withValues(alpha: isDark ? 0.35 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashColor: accent.withValues(alpha: 0.10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top visual header: custom cover if available, else sleek geometric gradient with watermark number
                SizedBox(
                  height: 76,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (coverAsset != null) ...[
                        Image.asset(coverAsset!, fit: BoxFit.cover),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.15),
                                Colors.black.withValues(alpha: 0.50),
                              ],
                            ),
                          ),
                        ),
                      ] else ...[
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                accent.withValues(alpha: isDark ? 0.18 : 0.14),
                                accent.withValues(alpha: isDark ? 0.04 : 0.03),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          bottom: -10,
                          child: Text(
                            surahId.toString().padLeft(2, '0'),
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 56,
                              height: 1,
                              fontWeight: FontWeight.w700,
                              color: accent.withValues(alpha: isDark ? 0.18 : 0.16),
                            ),
                          ),
                        ),
                      ],
                      // Top-left surah number pill
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: coverAsset != null
                                ? Colors.black.withValues(alpha: 0.55)
                                : colors.surfaceElevated.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: coverAsset != null
                                  ? Colors.white.withValues(alpha: 0.18)
                                  : accent.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Text(
                            surahId.toString().padLeft(2, '0'),
                            style: TextStyle(
                              color: coverAsset != null
                                  ? colors.goldBright
                                  : accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      // Top-right play button
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            gradient: isCurrent ? colors.goldGradient : null,
                            color: isCurrent
                                ? null
                                : (coverAsset != null
                                    ? Colors.black.withValues(alpha: 0.5)
                                    : colors.surfaceElevated),
                            shape: BoxShape.circle,
                            border: isCurrent
                                ? null
                                : Border.all(
                                    color: coverAsset != null
                                        ? Colors.white.withValues(alpha: 0.2)
                                        : colors.borderSubtle,
                                  ),
                          ),
                          child: Icon(
                            isCurrent ? LucideIcons.audioLines : LucideIcons.play,
                            color: isCurrent
                                ? colors.background
                                : (coverAsset != null ? Colors.white : accent),
                            size: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Bottom info
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(13, 10, 13, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isCurrent
                                ? colors.goldAccent
                                : colors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                            height: 1.2,
                            letterSpacing: -0.1,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Text(
                                placeLabel,
                                style: TextStyle(
                                  color: accent,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'p.$startPage',
                              style: TextStyle(
                                color: colors.textSecondary,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
