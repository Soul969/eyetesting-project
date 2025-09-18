class UserProfile {
  final int? id;
  final String name;
  final int age;
  final String gender;

  UserProfile({this.id, required this.name, required this.age, required this.gender});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      gender: map['gender'],
    );
  }
}
