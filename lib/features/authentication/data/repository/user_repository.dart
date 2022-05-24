import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../domain/repository/auth_repository_contrat.dart';
import '../datasource/auth_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final SupabaseDataSource supabaseDataSource;

  UserRepositoryImpl(this.supabaseDataSource);

  @override
  Future<Either<Failure, bool>> signIn(String phoneNumber) async {
    try {
      final status = await supabaseDataSource.signIn(phoneNumber);
      if (status == true) {
        return const Right(true);
      } else {
        return const Left(ServerFailure('User not found'));
      }
    } catch (e) {
      return Left(ServerFailure('Sign-in failed: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyOTP(
      String phoneNumber, String otp) async {
    try {
      final status = await supabaseDataSource.verifyOTP(phoneNumber, otp);
      if (status == true) {
        return const Right(true);
      } else {
        return const Left(ServerFailure('Server error'));
      }
    } catch (e) {
      return Left(ServerFailure('Sign-in failed: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> signUp(
      String firstName, String? bio, File? profile,String? profileUrl) async {
    try {
      final status = await supabaseDataSource.signUp(firstName, bio, profile,profileUrl);
      if (status == true) {
        return const Right(true);
      } else {
        return const Left(ServerFailure('Sign-in failed'));
      }
    } catch (e) {
      return Left(ServerFailure('Sign-in failed: $e'));
    }
  }

}
