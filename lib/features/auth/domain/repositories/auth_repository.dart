import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/auth/domain/entities/auth_user.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, AuthUser>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  });

  /// Checks the emailed signup code. On success the user is signed in.
  Future<Either<Failure, AuthUser>> verifyEmail({
    required String email,
    required String code,
  });

  /// Emails a fresh signup code.
  Future<Either<Failure, void>> resendVerification({required String email});

  /// Password reset step 1: emails a reset code.
  Future<Either<Failure, void>> requestPasswordReset({required String email});

  /// Step 2: exchanges the code for a single-use reset token.
  Future<Either<Failure, String>> verifyResetCode({
    required String email,
    required String code,
  });

  /// Step 3: sets the new password (signs out every session server-side).
  Future<Either<Failure, void>> resetPassword({
    required String resetToken,
    required String password,
  });

  Future<Either<Failure, void>> logout();

  Future<bool> isAuthenticated();

  Future<Either<Failure, AuthUser?>> getCurrentUser();

  Future<Either<Failure, String>> refreshAccessToken();
}
