class Player {
  final String id;
  final String userId;
  final int age;
  final double wealth;
  final double skills;
  final double happiness;
  final double stress;
  final String career;
  final String country;

  Player({
    required this.id,
    required this.userId,
    required this.age,
    required this.wealth,
    required this.skills,
    required this.happiness,
    required this.stress,
    required this.career,
    required this.country,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['_id'],
      userId: json['user_id'],
      age: json['age'],
      wealth: (json['wealth'] as num).toDouble(),
      skills: (json['skills'] as num).toDouble(),
      happiness: (json['happiness'] as num).toDouble(),
      stress: (json['stress'] as num).toDouble(),
      career: json['career'],
      country: json['country'],
    );
  }
}
