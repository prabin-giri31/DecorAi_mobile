import 'package:material_ui/material_ui.dart';
import 'package:room_vision/theme/decorai_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    required this.customerName,
    required this.customerEmail,
    required this.onWishlist,
    required this.onNotifications,
    required this.onSignOut,
    super.key,
  });

  final String? customerName;
  final String? customerEmail;
  final VoidCallback onWishlist;
  final VoidCallback onNotifications;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final name = customerName?.trim();
    final displayName = name == null || name.isEmpty
        ? 'DecorAI customer'
        : name;
    final email = customerEmail?.trim();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Text('Profile', style: DecorAITextStyles.heading),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: DecorAIColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: DecorAIColors.border),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: DecorAIColors.beige,
                child: const Icon(
                  Icons.person_outline_rounded,
                  color: DecorAIColors.darkBrown,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(displayName, style: DecorAITextStyles.title),
                    if (email != null && email.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(email, style: DecorAITextStyles.body),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _ProfileAction(
          icon: Icons.favorite_border_rounded,
          label: 'Wishlist',
          onTap: onWishlist,
        ),
        const SizedBox(height: 10),
        _ProfileAction(
          icon: Icons.notifications_none_rounded,
          label: 'Notifications',
          onTap: onNotifications,
        ),
        const SizedBox(height: 10),
        _ProfileAction(
          icon: Icons.logout_rounded,
          label: 'Sign out',
          onTap: onSignOut,
        ),
      ],
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: DecorAIColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: DecorAIColors.border),
        ),
        leading: Icon(icon, color: DecorAIColors.brown),
        title: Text(label, style: DecorAITextStyles.title),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: DecorAIColors.mutedText,
        ),
      ),
    );
  }
}
