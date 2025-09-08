// user.dart
class AppUser {
  final String id;
  final String name;
  final String email;
  final String? profileImage; // Add this field

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage, // Make it nullable
  });
}
