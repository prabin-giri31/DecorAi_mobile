import 'package:material_ui/material_ui.dart';
import 'package:room_vision/data/sample_catalog.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class DesignRoomPage extends StatelessWidget {
  const DesignRoomPage({required this.onVisualize, super.key});

  final VoidCallback onVisualize;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Text('Design Room', style: DecorAITextStyles.heading),
        const SizedBox(height: 6),
        const Text(
          'Picture your favorite home textiles in your own space.',
          style: DecorAITextStyles.body,
        ),
        const SizedBox(height: 20),
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: DecorNetworkImage(
            url: SampleCatalog.roomImageUrl,
            fallbackImageAsset: SampleCatalog.roomImageFallbackAsset,
            fit: BoxFit.cover,
            height: MediaQuery.sizeOf(context).height < 700 ? 150 : 210,
            width: double.infinity,
          ),
        ),
        const SizedBox(height: 20),
        Text('Visualize your dream room', style: DecorAITextStyles.heading),
        const SizedBox(height: 8),
        const Text(
          'Explore how DecorAI can help you plan a room around the textiles you love.',
          style: DecorAITextStyles.body,
        ),
        const SizedBox(height: 18),
        DecorPrimaryButton(
          label: 'Start room visualization',
          icon: Icons.auto_awesome_outlined,
          onPressed: onVisualize,
        ),
        const SizedBox(height: 18),
        const DecorEmptyState(
          icon: Icons.image_outlined,
          title: 'Room visualization is not connected',
          description: 'Connect the room-design service to upload a room photo, place products, and save designs.',
        ),
      ],
    );
  }
}
