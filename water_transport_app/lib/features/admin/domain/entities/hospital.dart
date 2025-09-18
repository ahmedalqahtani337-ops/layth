class Hospital {
  final String id;
  final String name;
  final String directorateId;

  Hospital({
    required this.id,
    required this.name,
    required this.directorateId,
  });

  factory Hospital.fromJson(Map<String, dynamic> json) {
    return Hospital(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      directorateId: json['directorateId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'directorateId': directorateId,
    };
  }
}
