class Directorate {
  final String id;
  final String name;
  final String governorateId;

  Directorate({
    required this.id,
    required this.name,
    required this.governorateId,
  });

  factory Directorate.fromJson(Map<String, dynamic> json) {
    return Directorate(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      governorateId: json['governorateId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'governorateId': governorateId,
    };
  }
}
