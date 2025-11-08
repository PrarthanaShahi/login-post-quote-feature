

import 'package:internshipproject/features/auth/domain/auth_model.dart';

abstract class AuthRepo {
  Future<AuthModel> login({required String username, required String password});
}