import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:daleelak/features/auth/domain/models/profile.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepository {
  final SupabaseClient _supabase;
  AuthRepository(this._supabase);

  Future<Profile?> getCurrentUserProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    final res = await _supabase
        .from('profiles')
        .select('*')
        .eq('id', user.id)
        .maybeSingle();
    if (res == null) return null;
    return Profile.fromJson(res);
  }

  Future<Profile?> signUp({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    final existingUser = await _supabase
        .from('profiles')
        .select('email')
        .eq('email', email)
        .maybeSingle();

    if (existingUser != null) {
      throw Exception('User already exists');
    }

    final res = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'first_name': firstName ?? '', 'last_name': lastName ?? ''},
    );

    if (res.user == null) return null;

    return Profile(
      id: res.user!.id,
      email: res.user!.email!,
      firstName: firstName,
      lastName: lastName,
    );
  }

  Future<Profile?> signIn({
    required String email,
    required String password,
  }) async {
    final res = await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (res.user == null) return null;

    final profileJson = await _supabase
        .from('profiles')
        .select('*')
        .eq('id', res.user!.id)
        .maybeSingle();

    if (profileJson == null) return null;

    return Profile.fromJson(profileJson);
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  Future<Profile?> signInWithGoogle({
    String? serverId,
    String? androidId,
  }) async {
    final googleSignIn = GoogleSignIn.instance;

    await googleSignIn.initialize(
      serverClientId: serverId,
      clientId: androidId,
    );

    final googleUser = await googleSignIn.authenticate();
    final googleAuth = googleUser.authentication;

    if (googleAuth.idToken == null) return null;

    final res = await _supabase.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: googleAuth.idToken!,
    );

    if (res.user == null) return null;

    final profileJson = await _supabase
        .from('profiles')
        .select('*')
        .eq('id', res.user!.id)
        .maybeSingle();

    if (profileJson == null) return null;

    return Profile.fromJson(profileJson);
  }
}
