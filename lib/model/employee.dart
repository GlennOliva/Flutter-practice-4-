class Employee {
  final String id;
  final String name;
  final String email;
  final String imageUrl; // new field for profile image

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.imageUrl,
  });

  String? get image => null;

  // Factory/Static method to create Employee from JSON
  static Employee fromJson(Map<String, dynamic> json) => Employee(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    imageUrl: json['imageUrl'] ?? '', // fallback if null
  );

  // Convert Employee object to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'imageUrl': imageUrl, // added
  };
}
