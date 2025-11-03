class UserSettingsModel {
  final String name;
  final String email;
  final String profileImage;
  final bool notificationsEnabled;
  final bool darkMode;
  final String language;
  final bool locationAccess;

  UserSettingsModel({
    required this.name,
    required this.email,
    required this.profileImage,
    required this.notificationsEnabled,
    required this.darkMode,
    required this.language,
    required this.locationAccess,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'notificationsEnabled': notificationsEnabled,
      'darkMode': darkMode,
      'language': language,
      'locationAccess': locationAccess,
    };
  }

  factory UserSettingsModel.fromMap(Map<String, dynamic> map) {
    return UserSettingsModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      profileImage: map['profileImage'] ?? '',
      notificationsEnabled: map['notificationsEnabled'] ?? true,
      darkMode: map['darkMode'] ?? false,
      language: map['language'] ?? 'en',
      locationAccess: map['locationAccess'] ?? false,
    );
  }

  UserSettingsModel copyWith({
    String? name,
    String? email,
    String? profileImage,
    bool? notificationsEnabled,
    bool? darkMode,
    String? language,
    bool? locationAccess,
  }) {
    return UserSettingsModel(
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkMode: darkMode ?? this.darkMode,
      language: language ?? this.language,
      locationAccess: locationAccess ?? this.locationAccess,
    );
  }
}
