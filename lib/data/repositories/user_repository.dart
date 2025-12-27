import 'package:instinct_mobile/data/models/user.dart';
import 'package:instinct_mobile/data/services/user_service_api.dart';

abstract class UserRepository {
  Future<User> getUser(String id);
}

class UserRepositoryImpl implements UserRepository {
  final UserServiceApi userServiceApi;

  UserRepositoryImpl({required this.userServiceApi});

  @override
  Future<User> getUser(String id) async {
    return userServiceApi.getUser(id);
  }
}
