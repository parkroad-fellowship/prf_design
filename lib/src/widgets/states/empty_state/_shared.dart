// Shared pure builders for PRFEmptyView handset and tablet variants.
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prf_design/src/theme/tokens/_index.dart';

Widget buildEmptyIcon(
  BuildContext context, {
  required ThemeData theme,
  required IconData icon,
  required double size,
  required double containerPadding,
}) {
  final widget = Container(
    padding: EdgeInsets.all(containerPadding),
    decoration: BoxDecoration(
      color: theme.colorScheme.primary.withValues(alpha: PRFOpacities.subtle),
      shape: BoxShape.circle,
    ),
    child: Icon(icon, size: size, color: theme.colorScheme.primary),
  );
  if (MediaQuery.of(context).disableAnimations) return widget;
  return widget
      .animate()
      .fadeIn(
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.enterShort),
      )
      .scale(
        delay: PRFMotionTokens.resolve(context, PRFMotionTokens.stagger2),
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
        curve: PRFMotionTokens.overshoot,
      );
}

Widget buildEmptyLabel(
  BuildContext context, {
  required ThemeData theme,
  required String label,
}) {
  final widget = Text(
    label,
    style: theme.textTheme.headlineSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    ),
    textAlign: TextAlign.center,
  );
  if (MediaQuery.of(context).disableAnimations) return widget;
  return widget
      .animate()
      .fadeIn(
        delay: PRFMotionTokens.resolve(context, PRFMotionTokens.stagger3),
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
      )
      .slideY(
        begin: 0.3,
        end: 0,
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
        curve: PRFMotionTokens.entering,
      );
}

Widget buildEmptyDescription(
  BuildContext context, {
  required ThemeData theme,
  required String description,
}) {
  final widget = Text(
    description,
    style: theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    ),
    textAlign: TextAlign.center,
  );
  if (MediaQuery.of(context).disableAnimations) return widget;
  return widget
      .animate()
      .fadeIn(
        delay: PRFMotionTokens.resolve(context, PRFMotionTokens.stagger4),
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
      )
      .slideY(
        begin: 0.3,
        end: 0,
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
        curve: PRFMotionTokens.entering,
      );
}

Widget buildEmptyAction(
  BuildContext context, {
  required Widget? action,
  Widget? actionButton,
}) {
  assert(
    action != null || actionButton != null,
    'Provide either an action widget or an actionButton.',
  );
  final widget = action ?? actionButton!;
  if (MediaQuery.of(context).disableAnimations) return widget;
  return widget
      .animate()
      .fadeIn(
        delay: PRFMotionTokens.resolve(context, PRFMotionTokens.stagger5),
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
      )
      .scale(
        delay: PRFMotionTokens.resolve(context, PRFMotionTokens.stagger1),
        duration: PRFMotionTokens.resolve(context, PRFMotionTokens.slow),
        curve: PRFMotionTokens.entering,
      );
}
