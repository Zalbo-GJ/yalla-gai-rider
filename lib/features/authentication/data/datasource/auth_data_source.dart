import 'dart:io';

abstract class SupabaseDataSource {
  Future<bool> signIn(String phoneNumber);
  Future<bool> verifyOTP(String phoneNumber, String otp);
  Future<bool> signUp(String fullName, String? bio, File? profile,String? profileUrl);
}
