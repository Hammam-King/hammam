import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'user.g.dart';

/// User type enumeration
enum UserType {
  student,
  supervisor,
  company,
  investor,
}

/// User model representing all user types in the system
@HiveType(typeId: 0)
class User extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final UserType type;

  @HiveField(4)
  final String? college;

  @HiveField(5)
  final String? department;

  @HiveField(6)
  final List<String> skills;

  @HiveField(7)
  final String? profileImage;

  @HiveField(8)
  final String? bio;

  @HiveField(9)
  final String? phoneNumber;

  @HiveField(10)
  final List<String> projectIds;

  @HiveField(11)
  final double? rating;

  @HiveField(12)
  final int? graduationYear;

  @HiveField(13)
  final String? companyName;

  @HiveField(14)
  final String? position;

  @HiveField(15)
  final bool isVerified;

  @HiveField(16)
  final DateTime createdAt;

  @HiveField(17)
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.type,
    this.college,
    this.department,
    this.skills = const [],
    this.profileImage,
    this.bio,
    this.phoneNumber,
    this.projectIds = const [],
    this.rating,
    this.graduationYear,
    this.companyName,
    this.position,
    this.isVerified = false,
    required this.createdAt,
    this.updatedAt,
  });

  /// Create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      type: UserType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => UserType.student,
      ),
      college: json['college'] as String?,
      department: json['department'] as String?,
      skills: (json['skills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      profileImage: json['profile_image'] as String?,
      bio: json['bio'] as String?,
      phoneNumber: json['phone_number'] as String?,
      projectIds: (json['project_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      rating: (json['rating'] as num?)?.toDouble(),
      graduationYear: json['graduation_year'] as int?,
      companyName: json['company_name'] as String?,
      position: json['position'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  /// Convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'type': type.name,
      'college': college,
      'department': department,
      'skills': skills,
      'profile_image': profileImage,
      'bio': bio,
      'phone_number': phoneNumber,
      'project_ids': projectIds,
      'rating': rating,
      'graduation_year': graduationYear,
      'company_name': companyName,
      'position': position,
      'is_verified': isVerified,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Create a copy with modified fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    UserType? type,
    String? college,
    String? department,
    List<String>? skills,
    String? profileImage,
    String? bio,
    String? phoneNumber,
    List<String>? projectIds,
    double? rating,
    int? graduationYear,
    String? companyName,
    String? position,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      type: type ?? this.type,
      college: college ?? this.college,
      department: department ?? this.department,
      skills: skills ?? this.skills,
      profileImage: profileImage ?? this.profileImage,
      bio: bio ?? this.bio,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      projectIds: projectIds ?? this.projectIds,
      rating: rating ?? this.rating,
      graduationYear: graduationYear ?? this.graduationYear,
      companyName: companyName ?? this.companyName,
      position: position ?? this.position,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        type,
        college,
        department,
        skills,
        profileImage,
        bio,
        phoneNumber,
        projectIds,
        rating,
        graduationYear,
        companyName,
        position,
        isVerified,
        createdAt,
        updatedAt,
      ];

  @override
  bool get stringify => true;
}

/// Hive type adapter for UserType enum
@HiveType(typeId: 1)
enum UserTypeAdapter {
  @HiveField(0)
  student,
  @HiveField(1)
  supervisor,
  @HiveField(2)
  company,
  @HiveField(3)
  investor,
}
