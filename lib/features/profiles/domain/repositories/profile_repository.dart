import 'dart:typed_data';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:fpdart/fpdart.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileDto>> getMe();

  Future<Either<Failure, ProfileDto>> getById(int userId);

  Future<Either<Failure, ProfileDto>> updateName(String name);

  Future<Either<Failure, ProfileDto>> uploadAvatar({
    required Uint8List bytes,
    required String contentType,
  });
}
