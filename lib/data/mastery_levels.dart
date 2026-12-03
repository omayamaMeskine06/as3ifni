class MasteryLevel {
  final String name;
  final double minp; 

  const MasteryLevel(this.name, this.minp);
}

const List<MasteryLevel> masteryLevels = [
  MasteryLevel('Beginner', 0.0),
  MasteryLevel('Safety Explorer', 0.4),
  MasteryLevel('Safety Pro', 0.7),
  MasteryLevel('Safety Hero', 0.9),
];


String levelName(double percent) {
  String name = masteryLevels.first.name;
  for (final level in masteryLevels) {
    if (percent >= level.minp) {
      name = level.name;
    }
  }
  return name;
}


String? nextLevelName(double percent) {
  for (final level in masteryLevels) {
    if (percent < level.minp) {
      return level.name;
    }
  }
  return null;
}