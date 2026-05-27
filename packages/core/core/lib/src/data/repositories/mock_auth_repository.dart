import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  // Mock Users Database
  static final Map<String, Map<String, dynamic>> _users = {};
  static User? _currentUser;

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if user exists
    if (_users.containsKey(email)) {
      final userData = _users[email]!;
      
      // Check password
      if (userData['password'] == password) {
        _currentUser = User(
          id: userData['id'],
          email: email,
          name: userData['name'],
          phoneNumber: userData['phoneNumber'],
          role: userData['role'],
          status: UserStatus.active,
          createdAt: userData['createdAt'],
        );
        
        return Right(_currentUser!);
      } else {
        return const Left(UnauthorizedFailure('Invalid password'));
      }
    }
    
    return const Left(UnauthorizedFailure('User not found'));
  }

  @override
  Future<Either<Failure, User>> register({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
    required UserRole role,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if user already exists
    if (_users.containsKey(email)) {
      return const Left(ValidationFailure('User already exists'));
    }

    // Create new user
    final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
    final user = User(
      id: userId,
      email: email,
      name: name,
      phoneNumber: phoneNumber,
      role: role,
      status: UserStatus.active,
      createdAt: DateTime.now(),
    );

    // Save to mock database
    _users[email] = {
      'id': userId,
      'password': password,
      'name': name,
      'phoneNumber': phoneNumber,
      'role': role,
      'createdAt': DateTime.now(),
    };

    _currentUser = user;
    
    return Right(user);
  }

  @override
  Future<Either<Failure, void>> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    return const Right(null);
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    if (_currentUser != null) {
      return Right(_currentUser!);
    }
    return const Left(UnauthorizedFailure('No user logged in'));
  }

  @override
  Future<Either<Failure, void>> resetPassword({
    required String email,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (_users.containsKey(email)) {
      // في التطبيق الحقيقي، هنبعت email
      return const Right(null);
    }
    
    return const Left(NotFoundFailure('User not found'));
  }

  @override
  Future<Either<Failure, User>> updateProfile({
    required String userId,
    String? name,
    String? phoneNumber,
    String? profileImage,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (_currentUser != null && _currentUser!.id == userId) {
      _currentUser = _currentUser!.copyWith(
        name: name ?? _currentUser!.name,
        phoneNumber: phoneNumber ?? _currentUser!.phoneNumber,
        profileImage: profileImage ?? _currentUser!.profileImage,
      );
      
      return Right(_currentUser!);
    }
    
    return const Left(NotFoundFailure('User not found'));
  }
}