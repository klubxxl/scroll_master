import 'package:flutter/material.dart';
import '../../services/game_service.dart';
import '../../models/pet_instance.dart';

class PetsScreen extends StatefulWidget {
  final LocalAuthoritativeGameService gameService;

  const PetsScreen({super.key, required this.gameService});

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  PetInstance? _selectedPet;

  LocalAuthoritativeGameService get gs => widget.gameService;

  @override
  Widget build(BuildContext context) {
    final pets = List<PetInstance>.from(gs.playerPets)
      ..sort((a, b) {
        final cmp = a.speciesId.compareTo(b.speciesId);
        if (cmp != 0) return cmp;
        return b.level.compareTo(a.level);
      });

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A237E), Color(0xFF0D47A1)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Your Pets',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    _buildPowerBadge(),
                  ],
                ),
              ),
              // Pet count
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '${pets.length} pets collected',
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),
                ),
              ),
              const SizedBox(height: 8),
              // Pet list
              Expanded(
                child: pets.isEmpty
                    ? Center(
                        child: Text(
                          'No pets yet!\nCollect eggs while scrolling.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 16,
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: pets.length,
                        itemBuilder: (context, index) {
                          final pet = pets[index];
                          return _buildPetCard(pet);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPowerBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFF7043).withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFF7043), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.flash_on, color: Color(0xFFFF7043), size: 16),
          const SizedBox(width: 4),
          Text(
            '${gs.getTotalPower()}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPetCard(PetInstance pet) {
    final petDef = gs.dataManager.getPet(pet.speciesId);
    final isSelected = _selectedPet?.id == pet.id;
    final hasPair = _canMerge(pet);

    return GestureDetector(
      onTap: () => _onPetTapped(pet),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white.withOpacity(0.25)
              : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFFD54F)
                : hasPair
                    ? const Color(0xFF66BB6A).withOpacity(0.5)
                    : Colors.white.withOpacity(0.1),
            width: isSelected ? 2.5 : 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pet icon placeholder
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _getPetColor(pet.speciesId),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _getPetColor(pet.speciesId).withOpacity(0.4),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _getPetEmoji(pet.speciesId),
                    style: const TextStyle(fontSize: 28),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                petDef?.name ?? pet.speciesId,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Lv. ${pet.level}',
                  style: const TextStyle(
                    color: Color(0xFFFFD54F),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.flash_on, color: Color(0xFFFF7043), size: 12),
                  Text(
                    '${pet.attack}',
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.favorite, color: Color(0xFFE57373), size: 12),
                  Text(
                    '${pet.health}',
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
              if (hasPair) ...[
                const SizedBox(height: 4),
                const Text(
                  'Can merge!',
                  style: TextStyle(
                    color: Color(0xFF66BB6A),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  bool _canMerge(PetInstance pet) {
    return gs.playerPets.where((p) =>
        p.id != pet.id &&
        p.speciesId == pet.speciesId &&
        p.level == pet.level).isNotEmpty;
  }

  void _onPetTapped(PetInstance pet) async {
    if (_selectedPet == null) {
      setState(() => _selectedPet = pet);
      return;
    }

    if (_selectedPet!.id == pet.id) {
      setState(() => _selectedPet = null);
      return;
    }

    // Try to merge
    if (_selectedPet!.speciesId == pet.speciesId &&
        _selectedPet!.level == pet.level) {
      final result = await gs.mergePets(_selectedPet!, pet);
      if (result != null && mounted) {
        final petDef = gs.dataManager.getPet(result.speciesId);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Merged into ${petDef?.name ?? result.speciesId} Lv.${result.level}!',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFF43A047),
            duration: const Duration(seconds: 2),
          ),
        );
      }
      setState(() => _selectedPet = null);
    } else {
      // Select the new pet instead
      setState(() => _selectedPet = pet);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pets must be same species and level to merge'),
            backgroundColor: Color(0xFFE53935),
            duration: Duration(seconds: 1),
          ),
        );
      }
    }
  }

  Color _getPetColor(String speciesId) {
    final colors = {
      'pet_slime_green': const Color(0xFF4CAF50),
      'pet_bunny': const Color(0xFF8D6E63),
      'pet_fox': const Color(0xFFFF9800),
      'pet_wolf': const Color(0xFF78909C),
      'pet_dragon': const Color(0xFFF44336),
      'pet_phoenix': const Color(0xFFFF5722),
      'pet_unicorn': const Color(0xFFE1BEE7),
      'pet_griffin': const Color(0xFFFFD54F),
    };
    return colors[speciesId] ?? const Color(0xFF9E9E9E);
  }

  String _getPetEmoji(String speciesId) {
    final emojis = {
      'pet_slime_green': '\u{1F7E2}',
      'pet_bunny': '\u{1F430}',
      'pet_fox': '\u{1F98A}',
      'pet_wolf': '\u{1F43A}',
      'pet_dragon': '\u{1F409}',
      'pet_phoenix': '\u{1F525}',
      'pet_unicorn': '\u{1F984}',
      'pet_griffin': '\u{1F985}',
    };
    return emojis[speciesId] ?? '\u{1F43E}';
  }
}
