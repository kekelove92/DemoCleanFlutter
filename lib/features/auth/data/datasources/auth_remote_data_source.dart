import 'package:injectable/injectable.dart';
import '../models/user_model.dart';
import '../../../../core/error/failures.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    // Giả lập network delay 1.5s
    await Future.delayed(const Duration(milliseconds: 1500));
    
    if (email == 'admin@demo.com' && password == '123456') {
      return const UserModel(id: 'u1', email: 'admin@demo.com', name: 'Admin Demo');
    } else {
      throw const ServerFailure('Tài khoản hoặc mật khẩu không đúng');
    }
  }
}
