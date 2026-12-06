class Profile {
  const Profile({required this.id, required this.name});

  final String id;
  final String name;

  Map<String, String> toJson() => {'id': id, 'name': name};

  factory Profile.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    if (id is! String || id.isEmpty || name is! String || name.isEmpty) {
      throw const FormatException(
        'A saved profile is missing required fields.',
      );
    }
    return Profile(id: id, name: name);
  }
}

class ProfileState {
  const ProfileState({required this.profiles, required this.selectedProfileId});

  final List<Profile> profiles;
  final String selectedProfileId;

  Profile get selectedProfile =>
      profiles.firstWhere((profile) => profile.id == selectedProfileId);
}
