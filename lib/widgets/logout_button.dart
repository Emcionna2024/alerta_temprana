import 'package:flutter/material.dart';

class LogoutButton extends StatelessWidget {
  final Future<void> Function()? onLogout;
  final bool compact;

  const LogoutButton({
    super.key,
    this.onLogout,
    this.compact = false,
  });

  Future<void> _confirmAndLogout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F1B2E),
        title: const Text(
          'Cerrar sesión',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          '¿Querés cerrar tu sesión actual en EduQuest?',
          style: TextStyle(color: Color(0xFFCBD5E1)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(
              'Cancelar',
              style: TextStyle(color: Color(0xFF94A3B8)),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );

    if (shouldLogout == true && context.mounted) {
      if (onLogout != null) {
        await onLogout!();
      }
      if (context.mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/login',
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return IconButton(
        tooltip: 'Cerrar sesión',
        icon: const Icon(Icons.logout_rounded, color: Color(0xFFF87171)),
        onPressed: () => _confirmAndLogout(context),
      );
    }

    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFFF87171),
        side: const BorderSide(color: Color(0x4DEF4444)),
        backgroundColor: const Color(0x1AEF4444),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () => _confirmAndLogout(context),
      icon: const Icon(Icons.logout_rounded, size: 18),
      label: const Text(
        'Cerrar sesión',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}