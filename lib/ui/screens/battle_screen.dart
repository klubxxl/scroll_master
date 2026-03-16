import 'package:flutter/material.dart';
import '../../services/game_service.dart';
import '../../services/data_manager.dart';
import '../widgets/gradient_button.dart';

class BattleScreen extends StatefulWidget {
  final LocalAuthoritativeGameService gameService;

  const BattleScreen({super.key, required this.gameService});

  @override
  State<BattleScreen> createState() => _BattleScreenState();
}

class _BattleScreenState extends State<BattleScreen>
    with SingleTickerProviderStateMixin {
  BattleResult? _result;
  bool _fighting = false;
  double _bossHpFraction = 1.0;

  LocalAuthoritativeGameService get gs => widget.gameService;

  BossDef? get bossDef {
    final world = gs.currentWorldDef;
    if (world == null) return null;
    return gs.dataManager.getBoss(world.bossId);
  }

  @override
  Widget build(BuildContext context) {
    final boss = bossDef;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A0000), Color(0xFF4A0000), Color(0xFF1A0000)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 24),
              // Boss info
              const Text(
                'BOSS BATTLE',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE53935),
                  letterSpacing: 3,
                  shadows: [
                    Shadow(color: Colors.red, blurRadius: 10),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Boss avatar
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF4A0000),
                  border: Border.all(color: const Color(0xFFE53935), width: 3),
                  boxShadow: const [
                    BoxShadow(color: Color(0xFFE53935), blurRadius: 15),
                  ],
                ),
                child: const Icon(
                  Icons.whatshot,
                  size: 50,
                  color: Color(0xFFE53935),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                boss?.name ?? 'Unknown Boss',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              // Boss HP bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('HP', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        Text(
                          '${((boss?.hp ?? 0) * _bossHpFraction).toInt()} / ${boss?.hp ?? 0}',
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: _bossHpFraction,
                        minHeight: 14,
                        backgroundColor: Colors.grey[800],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _bossHpFraction > 0.5
                              ? const Color(0xFFE53935)
                              : _bossHpFraction > 0.2
                                  ? const Color(0xFFFF9800)
                                  : const Color(0xFF4CAF50),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Player stats
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Your Team',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _statChip(Icons.pets, '${gs.playerPets.length} pets'),
                        const SizedBox(width: 16),
                        _statChip(Icons.flash_on, 'ATK: ${gs.getTotalPower()}'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      boss != null && gs.getTotalPower() >= boss.hp
                          ? 'Your team is strong enough!'
                          : 'Your team may be too weak...',
                      style: TextStyle(
                        color: boss != null && gs.getTotalPower() >= boss.hp
                            ? const Color(0xFF66BB6A)
                            : const Color(0xFFFF9800),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Result or action buttons
              if (_result != null) ...[
                _buildResultWidget(),
              ] else if (_fighting) ...[
                const CircularProgressIndicator(color: Color(0xFFE53935)),
                const SizedBox(height: 12),
                const Text(
                  'Fighting...',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ] else ...[
                GradientButton(
                  text: 'Fight!',
                  icon: Icons.sports_mma,
                  onPressed: _startFight,
                  colors: const [Color(0xFFE53935), Color(0xFFB71C1C)],
                  width: 200,
                  height: 52,
                ),
              ],
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white70, size: 14),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Future<void> _startFight() async {
    setState(() => _fighting = true);

    // Animate HP going down
    final boss = bossDef;
    if (boss != null) {
      final totalAttack = gs.getTotalPower();
      final targetFraction = totalAttack >= boss.hp
          ? 0.0
          : (1.0 - totalAttack / boss.hp).clamp(0.0, 1.0);

      // Simple animation over 1.5 seconds
      const steps = 20;
      final decrement = (_bossHpFraction - targetFraction) / steps;
      for (int i = 0; i < steps; i++) {
        await Future.delayed(const Duration(milliseconds: 75));
        if (!mounted) return;
        setState(() {
          _bossHpFraction = (_bossHpFraction - decrement).clamp(0.0, 1.0);
        });
      }
      setState(() => _bossHpFraction = targetFraction);
    }

    final result = await gs.performBattle();
    if (!mounted) return;
    setState(() {
      _result = result;
      _fighting = false;
    });
  }

  Widget _buildResultWidget() {
    final won = _result!.won;
    return Column(
      children: [
        Icon(
          won ? Icons.emoji_events : Icons.sentiment_dissatisfied,
          size: 60,
          color: won ? const Color(0xFFFFD54F) : const Color(0xFF90A4AE),
        ),
        const SizedBox(height: 12),
        Text(
          won ? 'Victory!' : 'Defeat',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: won ? const Color(0xFFFFD54F) : const Color(0xFF90A4AE),
          ),
        ),
        const SizedBox(height: 8),
        if (won) ...[
          Text(
            '+${_result!.rewardCoins} coins',
            style: const TextStyle(color: Color(0xFFFFD54F), fontSize: 16),
          ),
          if (_result!.rewardEgg != null)
            Text(
              'Bonus egg received!',
              style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
            ),
          const SizedBox(height: 8),
          Text(
            'Next world unlocked!',
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),
          ),
        ] else ...[
          Text(
            'Collect more pets and merge them\nto increase your power!',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
          ),
        ],
        const SizedBox(height: 20),
        GradientButton(
          text: won ? 'Continue' : 'Back',
          icon: won ? Icons.arrow_forward : Icons.arrow_back,
          onPressed: () => Navigator.pop(context, won),
          colors: won
              ? const [Color(0xFF43A047), Color(0xFF1B5E20)]
              : const [Color(0xFF546E7A), Color(0xFF37474F)],
          width: 180,
          height: 48,
        ),
      ],
    );
  }
}
