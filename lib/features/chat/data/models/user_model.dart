class UserModel {
  final String name;
  final String status;
  final bool isOnline;

  UserModel(
      this.name, {
        this.status = 'Online',
        this.isOnline = true,
      });

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}