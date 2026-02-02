class TeacherModel {
  final String id;
  final String name;
  final List<String> batches;
  final String email;
  final String? profileImageUrl;

  TeacherModel({
    required this.id,
    required this.name,
    required this.batches,
    required this.email,
    this.profileImageUrl,
  });
}
