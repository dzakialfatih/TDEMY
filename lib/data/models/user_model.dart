class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phone;
  final String role;
  final String status;
  final String? bio;
  final String? subscriptionStatus;
  final DateTime? subscriptionStart;
  final DateTime? subscriptionEnd;
  final DateTime createdAt;

  const UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone,
    required this.role,
    required this.status,
    this.bio,
    this.subscriptionStatus,
    this.subscriptionStart,
    this.subscriptionEnd,
    required this.createdAt,
  });

  String get fullName => '$firstName $lastName';

  String get initials {
    final first = firstName.isNotEmpty ? firstName[0] : '';
    final last = lastName.isNotEmpty ? lastName[0] : '';
    return '$first$last'.toUpperCase();
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int? ?? 0,
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String?,
      role: json['role'] as String? ?? 'student',
      status: json['status'] as String? ?? 'active',
      bio: json['bio'] as String?,
      subscriptionStatus: json['subscriptionStatus'] as String?,
      subscriptionStart: json['subscriptionStart'] != null
          ? DateTime.tryParse(json['subscriptionStart'] as String)
          : null,
      subscriptionEnd: json['subscriptionEnd'] != null
          ? DateTime.tryParse(json['subscriptionEnd'] as String)
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'phone': phone,
        'role': role,
        'status': status,
        'bio': bio,
        'subscriptionStatus': subscriptionStatus,
        'subscriptionStart': subscriptionStart?.toIso8601String(),
        'subscriptionEnd': subscriptionEnd?.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  UserModel copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? role,
    String? status,
    String? bio,
    String? subscriptionStatus,
    DateTime? subscriptionStart,
    DateTime? subscriptionEnd,
    DateTime? createdAt,
  }) => UserModel(
    id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    role: role ?? this.role,
    status: status ?? this.status,
    bio: bio ?? this.bio,
    subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
    subscriptionStart: subscriptionStart ?? this.subscriptionStart,
    subscriptionEnd: subscriptionEnd ?? this.subscriptionEnd,
    createdAt: createdAt ?? this.createdAt,
  );
}
