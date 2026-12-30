import 'package:material_ui/material_ui.dart';

/// ToastCard widget to display decent and rich looking snackbar
class ToastCard extends StatelessWidget {
  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Color? color;
  final Color? shadowColor;
  final Function()? onTap;
  const ToastCard(
      {super.key,
      required this.title,
      this.subtitle,
      this.leading,
      this.color,
      this.shadowColor,
      this.trailing,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          color: color ??
              theme.dialogTheme.backgroundColor ??
              theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
                blurRadius: 10,
                spreadRadius: 3,
                offset: Offset.zero,
                color: shadowColor ?? Colors.black.withValues(alpha: 0.05))
          ]),
      child: ListTile(
        contentPadding: const EdgeInsets.all(7),
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: leading,
        ),
        trailing: trailing,
        subtitle: subtitle,
        title: title,
        onTap: onTap,
      ),
    );
  }
}
