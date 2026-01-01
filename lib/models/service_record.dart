import 'package:equatable/equatable.dart';

class ServiceRecord extends Equatable {
  final int? id;
  final String clientName;
  final String location;
  final String faultDescription;
  final String resolution;
  final String status;
  final DateTime createdAt;

  const ServiceRecord({
    this.id,
    required this.clientName,
    required this.location,
    required this.faultDescription,
    required this.resolution,
    required this.status,
    required this.createdAt,
  });

  // Convert to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'clientName': clientName,
      'location': location,
      'faultDescription': faultDescription,
      'resolution': resolution,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create from Map
  factory ServiceRecord.fromMap(Map<String, dynamic> map) {
    return ServiceRecord(
      id: map['id'] as int?,
      clientName: map['clientName'] as String,
      location: map['location'] as String,
      faultDescription: map['faultDescription'] as String,
      resolution: map['resolution'] as String,
      status: map['status'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  // Copy with method for updates
  ServiceRecord copyWith({
    int? id,
    String? clientName,
    String? location,
    String? faultDescription,
    String? resolution,
    String? status,
    DateTime? createdAt,
  }) {
    return ServiceRecord(
      id: id ?? this.id,
      clientName: clientName ?? this.clientName,
      location: location ?? this.location,
      faultDescription: faultDescription ?? this.faultDescription,
      resolution: resolution ?? this.resolution,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        clientName,
        location,
        faultDescription,
        resolution,
        status,
        createdAt,
      ];
}
