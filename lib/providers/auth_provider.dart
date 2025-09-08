import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  AppUser? _user;
  bool _isLoading = false;
  String? _error;

  AppUser? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AuthProvider() {
    _getCurrentSession();
  }

  Future<void> _getCurrentSession() async {
    _isLoading = true;
    notifyListeners();

    try {
      final session = Supabase.instance.client.auth.currentSession;
      if (session != null) {
        await _fetchUserProfile(session.user.id);
      }
    } catch (e) {
      _error = "Session recovery failed: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    // Listen for auth state changes
    Supabase.instance.client.auth.onAuthStateChange.listen((event) {
      if (event.event == AuthChangeEvent.signedIn) {
        _fetchUserProfile(event.session!.user.id);
      } else if (event.event == AuthChangeEvent.signedOut) {
        _user = null;
        notifyListeners();
      }
    });
  }

  Future<void> _fetchUserProfile(String userId) async {
    try {
      final data = await Supabase.instance.client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (data == null) throw "User profile not found";

      _user = AppUser(
        id: userId,
        name: data['full_name'] ?? 'No Name',
        email:
            data['email'] ??
            Supabase.instance.client.auth.currentUser?.email ??
            '',
      );
    } catch (e) {
      _error = "Profile fetch failed: $e";
    } finally {
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      await _fetchUserProfile(response.user!.id);
    } on AuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = "Login failed. Please try again.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signup(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Minimal email validation - just check if it's not empty
      if (email.isEmpty) {
        throw "Email cannot be empty";
      }

      // Create user with Supabase
      final authResponse = await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': name}, // Additional metadata
        emailRedirectTo: 'app-scheme://login-callback', // For deep linking
      );

      if (authResponse.user == null) throw "Signup failed";

      // Get user ID
      final userId = authResponse.user!.id;

      // Create profile without strict email validation
      final profileResponse = await Supabase.instance.client
          .from('profiles')
          .insert({
            'id': userId,
            'full_name': name,
            'email': email, // Accepts any string as email
          });

      if (profileResponse.error != null) {
        throw profileResponse.error!.message;
      }

      // Automatically sign in the user
      _user = AppUser(id: userId, name: name, email: email);

      // Optional: Update auth state
      notifyListeners();
    } on AuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = "Signup failed: ${e.toString()}";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(email);
      _error = "Password reset email sent to $email";
    } on AuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = "Failed to send reset email";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await Supabase.instance.client.auth.signOut();
    _user = null;
    notifyListeners();
  }
}
