class Exercise {
  final String id;
  final String name;
  final String muscleGroup;
  final String? equipment;
  final bool isCustom;

  Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    this.equipment,
    this.isCustom = false,
  });
}
