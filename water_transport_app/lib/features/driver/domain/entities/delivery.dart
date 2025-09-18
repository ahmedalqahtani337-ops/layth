class Delivery {
  final String id;
  final String driverId;
  final String hospitalId;
  final DateTime date;
  final String video1Url;
  final String video2Url;
  final String receiptUrl;
  final DateTime createdAt;

  Delivery({
    required this.id,
    required this.driverId,
    required this.hospitalId,
    required this.date,
    required this.video1Url,
    required this.video2Url,
    required this.receiptUrl,
    required this.createdAt,
  });

  factory Delivery.fromJson(Map<String, dynamic> json) {
    return Delivery(
      id: json['id'] ?? '',
      driverId: json['driverId'] ?? '',
      hospitalId: json['hospitalId'] ?? '',
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
      video1Url: json['video1Url'] ?? '',
      video2Url: json['video2Url'] ?? '',
      receiptUrl: json['receiptUrl'] ?? '',
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driverId': driverId,
      'hospitalId': hospitalId,
      'date': date.toIso8601String(),
      'video1Url': video1Url,
      'video2Url': video2Url,
      'receiptUrl': receiptUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
