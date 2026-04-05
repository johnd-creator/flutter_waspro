import 'package:drift/drift.dart';
import '../local_database.dart';

/// Data Access Object for User operations
part 'user_dao.g.dart';

@DriftAccessor(tables: [Users, Organizations])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  // Get current user
  Future<User?> getCurrentUser(String userId) {
    return (select(users)..where((tbl) => tbl.id.equals(userId))).getSingleOrNull();
  }

  // Get user by email
  Future<User?> getUserByEmail(String email) {
    return (select(users)..where((tbl) => tbl.email.equals(email))).getSingleOrNull();
  }

  // Save or update user
  Future<void> saveUser(User user) {
    return into(users).insertOnConflictUpdate(user);
  }

  // Delete user
  Future<void> deleteUser(String userId) {
    return (delete(users)..where((tbl) => tbl.id.equals(userId))).go();
  }

  // Get user with organization
  Future<UserWithOrganization?> getUserWithOrganization(String userId) {
    final query = select(users).join([
      innerJoin(organizations, organizations.id.equalsExp(users.organizationId)),
    ])..where(users.id.equals(userId));

    return query.getSingleOrNull().then((result) {
      if (result == null) return null;
      return UserWithOrganization(
        user: result.readTable(users),
        organization: result.readTable(organizations),
      );
    });
  }

  // Update user profile
  Future<bool> updateUserProfile(String userId, {String? name, String? email}) async {
    final affectedRows = await (update(users)..where((tbl) => tbl.id.equals(userId)))
        .write(UsersCompanion(
          name: name != null ? Value(name) : const Value.absent(),
          email: email != null ? Value(email) : const Value.absent(),
        ));
    return affectedRows > 0;
  }
}

/// User with Organization relationship
class UserWithOrganization {
  final User user;
  final Organization organization;

  UserWithOrganization({required this.user, required this.organization});
}
