class UserEntity {
  final String id;
  final String name;
  final String username;
  final String role;
  final String? email;
  final String? branchId;
  final String? branchName;

  const UserEntity({
    required this.id,
    required this.name,
    required this.username,
    required this.role,
    this.email,
    this.branchId,
    this.branchName,
  });

  bool get isOwner => role == 'OWNER';
  bool get isManager => role == 'MANAGER';
  bool get isCashier => role == 'CASHIER';
  bool get canManageProducts => isOwner || isManager;
  bool get canVoidTransaction => isOwner || isManager;
  bool get canViewReports => isOwner || isManager;
}
