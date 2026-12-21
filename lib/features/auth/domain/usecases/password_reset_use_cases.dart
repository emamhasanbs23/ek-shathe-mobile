import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

/// Step 1: email a reset code.
class RequestPasswordResetUseCase {
  RequestPasswordResetUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, void>> call({required String email}) =>
      _repository.requestPasswordReset(email: email);
}

/// Step 2: trade the code for a reset token.
class VerifyResetCodeUseCase {
  VerifyResetCodeUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, String>> call({
    required String email,
    required String code,
  }) => _repository.verifyResetCode(email: email, code: code);
}

/// Step 3: set the new password.
class ResetPasswordUseCase {
  ResetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, void>> call({
    required String resetToken,
    required String password,
  }) => _repository.resetPassword(resetToken: resetToken, password: password);
}
