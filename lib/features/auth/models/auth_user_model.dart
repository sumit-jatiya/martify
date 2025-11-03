class AppUser {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final String? phone;
  final String? gender;
  final String? address;

  AppUser({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
    this.phone,
    this.gender,
    this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'phone': phone,
      'gender': gender,
      'address': address,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'],
      phone: map['phone'],
      gender: map['gender'],
      address: map['address'],
    );
  }

  // ✅ Add this method
  AppUser copyWith({
    String? name,
    String? email,
    String? photoUrl,
    String? phone,
    String? gender,
    String? address,
  }) {
    return AppUser(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      address: address ?? this.address,
    );
  }
}
