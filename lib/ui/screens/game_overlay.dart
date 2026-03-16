import 'dart:async';
import 'package:flutter/material.dart';
import '../../services/game_service.dart';

class GameOverlay extends StatefulWidget {
  final LocalAuthoritativeGameService gameService;
  final VoidCallback onOpenPets;
  final VoidCallback onOpenSettings;

  const GameOverlay({
    super.key,
    required this.gameService,
    required this.onOpenPets,
    required this.onOpenSettings,
  });

  @override
  State<GameOverlay> createState() => GameOverlayState();
}

class GameOverlayState extends State<GameOverlay> {
  StreamSubscription? _sub;

  @override
  void initState() {
    super.initState();
    _sub = widget.gameService.stateStream.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final gs = widget.gameService;
    final world = gs.currentWorldDef;
    final progressToBoss = world != null
        ? (gs.distanceTraveled / world.tilesToBoss).clamp(0.0, 1.0)
        : 0.0;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top HUD row
            Row(
              children: [
                // Coins
                _buildHudChip(
                  icon: Icons.monetization_on,
                  iconColor: const Color(0xFFFFD54F),
                  text: '${gs.wallet.coins}',
                ),
                const SizedBox(width: 12),
                // World name
                Expanded(
                  child: Text(
                    world?.name ?? 'World',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(color: Colors.black54, offset: Offset(1, 1), blurRadius: 3),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Pets button
                _buildIconButton(
                  icon: Icons.pets,
                  badge: gs.playerPets.length.toString(),
                  onTap: widget.onOpenPets,
                ),
                const SizedBox(width: 8),
                // Settings button
                _buildIconButton(
                  icon: Icons.settings,
                  onTap: widget.onOpenSettings,
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Boss progress bar
            _buildBossProgressBar(progressToBoss),
            const Spacer(),
            // Bottom info: total power
            Align(
              alignment: Alignment.bottomLeft,
              child: _buildHudChip(
                icon: Icons.flash_on,
                iconColor: const Color(0xFFFF7043),
                text: 'Power: ${gs.getTotalPower()}',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHudChip({
    required IconData icon,
    required String text,
    Color iconColor = Colors.white,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 18),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    String? badge,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 22),
            if (badge != null)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE53935),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBossProgressBar(double progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Boss',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 11,
              ),
            ),
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 11,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: Colors.black26,
            valueColor: AlwaysStoppedAnimation<Color>(
              progress < 0.7
                  ? const Color(0xFF43A047)
                  : progress < 0.9
                      ? const Color(0xFFFFA726)
                      : const Color(0xFFE53935),
            ),
          ),
        ),
      ],
    );
  }
}
