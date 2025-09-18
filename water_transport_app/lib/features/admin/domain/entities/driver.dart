class Driver {
  final String id;
  final String name;
  final String email;
  final String username;
  final List<String> hospitalIds;
  final int deliveryCount;

  Driver({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    required this.hospitalIds,
    this.deliveryCount = 0,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      username: json['username'] ?? '',
      hospitalIds: List<String>.from(json['hospitalIds'] ?? []),
      deliveryCount: json['deliveryCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'username': username,
      'hospitalIds': hospitalIds,
      'deliveryCount': deliveryCount,
    };
  }
}
