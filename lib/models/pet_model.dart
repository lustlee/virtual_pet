class Pet {
  int hunger;
  int energy;
  int happiness;

  Pet({
    required this.hunger,
    required this.energy,
    required this.happiness,
  });

  void tick() {
    hunger = (hunger - 1).clamp(0, 100);
    energy = (energy - 1).clamp(0, 100);
    happiness = (happiness - 1).clamp(0, 100);
  }

  Map<String, dynamic> toJson() {
    return {
      'hunger': hunger,
      'energy': energy,
      'happiness': happiness,
    };
  }

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      hunger: json['hunger'],
      energy: json['energy'],
      happiness: json['happiness'],
    );
  }
}
