import 'dart:convert';

class Student {
  final String? id; // Changed to String for UUID
  final String khmerName;
  final String latinName;
  final String gender;
  final DateTime dateOfBirth;
  final String address;
  final String telephone;

  Student({
    this.id,
    required this.khmerName,
    required this.latinName,
    required this.gender,
    required this.dateOfBirth,
    required this.address,
    required this.telephone,
  });

  // For Supabase - JSON serialization (excluding id for inserts)
  Map<String, dynamic> toJson({bool includeId = false}) {
    final data = {
      'khmer_name': khmerName,
      'latin_name': latinName,
      'gender': gender,
      'dob': dateOfBirth.toIso8601String().split('T')[0], // Date only
      'address': address,
      'tel': telephone,
    };
    if (includeId && id != null) {
      data['id'] = id!;
    }
    return data;
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id']?.toString(),
      khmerName: json['khmer_name'] ?? '',
      latinName: json['latin_name'] ?? '',
      gender: json['gender'] ?? '',
      dateOfBirth: json['dob'] != null 
          ? DateTime.parse(json['dob'])
          : DateTime.parse(json['date_of_birth'] ?? DateTime.now().toIso8601String()),
      address: json['address'] ?? '',
      telephone: json['tel'] ?? json['telephone'] ?? '',
    );
  }

  // Keep existing toMap/fromMap for backward compatibility
  Map<String, dynamic> toMap() => toJson(includeId: true);
  factory Student.fromMap(Map<String, dynamic> map) => Student.fromJson(map);

  Student copyWith({
    String? id,
    String? khmerName,
    String? latinName,
    String? gender,
    DateTime? dateOfBirth,
    String? address,
    String? telephone,
  }) {
    return Student(
      id: id ?? this.id,
      khmerName: khmerName ?? this.khmerName,
      latinName: latinName ?? this.latinName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      telephone: telephone ?? this.telephone,
    );
  }
}