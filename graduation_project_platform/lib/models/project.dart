import 'package:equatable/equatable.dart';

/// Project category enumeration
enum ProjectCategory {
  webDevelopment,
  mobileDevelopment,
  artificialIntelligence,
  machineLearning,
  dataScience,
  cybersecurity,
  iot,
  blockchain,
  gamesDevelopment,
  cloudComputing,
  networking,
  embedded,
  other,
}

/// Project privacy setting
enum ProjectPrivacy {
  public,
  private,
  unlisted,
}

/// Team member model
class TeamMember extends Equatable {
  final String userId;
  final String name;
  final String role;
  final String? profileImage;

  const TeamMember({
    required this.userId,
    required this.name,
    required this.role,
    this.profileImage,
  });

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return TeamMember(
      userId: json['user_id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      profileImage: json['profile_image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'name': name,
      'role': role,
      'profile_image': profileImage,
    };
  }

  @override
  List<Object?> get props => [userId, name, role, profileImage];
}

/// Media attachment model
class MediaAttachment extends Equatable {
  final String id;
  final String url;
  final String type; // image, video, document
  final String? thumbnailUrl;
  final String? fileName;
  final int? fileSize;

  const MediaAttachment({
    required this.id,
    required this.url,
    required this.type,
    this.thumbnailUrl,
    this.fileName,
    this.fileSize,
  });

  factory MediaAttachment.fromJson(Map<String, dynamic> json) {
    return MediaAttachment(
      id: json['id'] as String,
      url: json['url'] as String,
      type: json['type'] as String,
      thumbnailUrl: json['thumbnail_url'] as String?,
      fileName: json['file_name'] as String?,
      fileSize: json['file_size'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'url': url,
      'type': type,
      'thumbnail_url': thumbnailUrl,
      'file_name': fileName,
      'file_size': fileSize,
    };
  }

  @override
  List<Object?> get props => [id, url, type, thumbnailUrl, fileName, fileSize];
}

/// Project model
class Project extends Equatable {
  final String id;
  final String title;
  final String description;
  final ProjectCategory category;
  final List<String> techStack;
  final List<TeamMember> teamMembers;
  final List<MediaAttachment> images;
  final List<MediaAttachment> videos;
  final List<MediaAttachment> documents;
  final double rating;
  final int ratingsCount;
  final int commentsCount;
  final int viewsCount;
  final String? githubUrl;
  final String? liveUrl;
  final String supervisorId;
  final String? supervisorName;
  final int academicYear;
  final String college;
  final String department;
  final ProjectPrivacy privacy;
  final bool isFeatured;
  final bool isPublished;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Project({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.techStack,
    required this.teamMembers,
    this.images = const [],
    this.videos = const [],
    this.documents = const [],
    this.rating = 0.0,
    this.ratingsCount = 0,
    this.commentsCount = 0,
    this.viewsCount = 0,
    this.githubUrl,
    this.liveUrl,
    required this.supervisorId,
    this.supervisorName,
    required this.academicYear,
    required this.college,
    required this.department,
    this.privacy = ProjectPrivacy.public,
    this.isFeatured = false,
    this.isPublished = true,
    this.tags = const [],
    required this.createdAt,
    this.updatedAt,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: ProjectCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => ProjectCategory.other,
      ),
      techStack: (json['tech_stack'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      teamMembers: (json['team_members'] as List<dynamic>)
          .map((e) => TeamMember.fromJson(e as Map<String, dynamic>))
          .toList(),
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => MediaAttachment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      videos: (json['videos'] as List<dynamic>?)
              ?.map((e) => MediaAttachment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      documents: (json['documents'] as List<dynamic>?)
              ?.map((e) => MediaAttachment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      ratingsCount: json['ratings_count'] as int? ?? 0,
      commentsCount: json['comments_count'] as int? ?? 0,
      viewsCount: json['views_count'] as int? ?? 0,
      githubUrl: json['github_url'] as String?,
      liveUrl: json['live_url'] as String?,
      supervisorId: json['supervisor_id'] as String,
      supervisorName: json['supervisor_name'] as String?,
      academicYear: json['academic_year'] as int,
      college: json['college'] as String,
      department: json['department'] as String,
      privacy: ProjectPrivacy.values.firstWhere(
        (e) => e.name == json['privacy'],
        orElse: () => ProjectPrivacy.public,
      ),
      isFeatured: json['is_featured'] as bool? ?? false,
      isPublished: json['is_published'] as bool? ?? true,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.name,
      'tech_stack': techStack,
      'team_members': teamMembers.map((e) => e.toJson()).toList(),
      'images': images.map((e) => e.toJson()).toList(),
      'videos': videos.map((e) => e.toJson()).toList(),
      'documents': documents.map((e) => e.toJson()).toList(),
      'rating': rating,
      'ratings_count': ratingsCount,
      'comments_count': commentsCount,
      'views_count': viewsCount,
      'github_url': githubUrl,
      'live_url': liveUrl,
      'supervisor_id': supervisorId,
      'supervisor_name': supervisorName,
      'academic_year': academicYear,
      'college': college,
      'department': department,
      'privacy': privacy.name,
      'is_featured': isFeatured,
      'is_published': isPublished,
      'tags': tags,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Project copyWith({
    String? id,
    String? title,
    String? description,
    ProjectCategory? category,
    List<String>? techStack,
    List<TeamMember>? teamMembers,
    List<MediaAttachment>? images,
    List<MediaAttachment>? videos,
    List<MediaAttachment>? documents,
    double? rating,
    int? ratingsCount,
    int? commentsCount,
    int? viewsCount,
    String? githubUrl,
    String? liveUrl,
    String? supervisorId,
    String? supervisorName,
    int? academicYear,
    String? college,
    String? department,
    ProjectPrivacy? privacy,
    bool? isFeatured,
    bool? isPublished,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Project(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      techStack: techStack ?? this.techStack,
      teamMembers: teamMembers ?? this.teamMembers,
      images: images ?? this.images,
      videos: videos ?? this.videos,
      documents: documents ?? this.documents,
      rating: rating ?? this.rating,
      ratingsCount: ratingsCount ?? this.ratingsCount,
      commentsCount: commentsCount ?? this.commentsCount,
      viewsCount: viewsCount ?? this.viewsCount,
      githubUrl: githubUrl ?? this.githubUrl,
      liveUrl: liveUrl ?? this.liveUrl,
      supervisorId: supervisorId ?? this.supervisorId,
      supervisorName: supervisorName ?? this.supervisorName,
      academicYear: academicYear ?? this.academicYear,
      college: college ?? this.college,
      department: department ?? this.department,
      privacy: privacy ?? this.privacy,
      isFeatured: isFeatured ?? this.isFeatured,
      isPublished: isPublished ?? this.isPublished,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        techStack,
        teamMembers,
        images,
        videos,
        documents,
        rating,
        ratingsCount,
        commentsCount,
        viewsCount,
        githubUrl,
        liveUrl,
        supervisorId,
        supervisorName,
        academicYear,
        college,
        department,
        privacy,
        isFeatured,
        isPublished,
        tags,
        createdAt,
        updatedAt,
      ];

  @override
  bool get stringify => true;
}
