import 'package:instinct_mobile/data/models/user.dart';
import 'package:instinct_mobile/data/repositories/user_repository.dart';

class UserController {
  final UserRepository userRepository;

  UserController({required this.userRepository});

  User? _user;
  final bool _isLoading = false;
  String? _error;

  Future<void> getUser(String id) async {
    try {
      final user = await userRepository.getUser(id);
      _user = user;
    } catch (e) {
      _error = e.toString();
    }
  }
}
