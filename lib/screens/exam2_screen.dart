import 'dart:async';

import 'package:auth_buttons/auth_buttons.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test_mobile_app/screens/exam1_screen.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Exam2Screen extends StatefulWidget {
  const Exam2Screen({super.key, this.initializationError});

  final Object? initializationError;

  @override
  State<Exam2Screen> createState() => _Exam2ScreenState();
}

class _Exam2ScreenState extends State<Exam2Screen> {
  FirebaseAuth? _auth;
  StreamSubscription<User?>? _authSubscription;
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    if (widget.initializationError == null) {
      try {
        _auth = FirebaseAuth.instance;
        _currentUser = _auth!.currentUser;
        _authSubscription = _auth!.authStateChanges().listen((user) {
          if (!mounted) {
            return;
          }

          setState(() {
            _currentUser = user;
          });
        });
      } catch (error) {
        _errorMessage = error.toString();
      }
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _signInWithGoogle() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final FirebaseAuth? auth = _auth;
      if (auth == null) {
        throw FirebaseAuthException(
          code: 'firebase-not-ready',
          message: 'FirebaseAuth ยังไม่พร้อมใช้งาน',
        );
      }

      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      if (googleAuth.idToken == null) {
        throw FirebaseAuthException(
          code: 'missing-id-token',
          message: 'Google Sign-In ไม่ส่ง idToken กลับมา',
        );
      }

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await auth.signInWithCredential(credential);
    } on GoogleSignInException catch (error) {
      setState(() {
        _errorMessage = error.description ?? error.code.name;
      });
    } on FirebaseAuthException catch (error) {
      setState(() {
        _errorMessage = error.message ?? error.code;
      });
    } catch (error) {
      setState(() {
        _errorMessage = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _signOut() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final FirebaseAuth? auth = _auth;
      if (auth == null) {
        throw FirebaseAuthException(
          code: 'firebase-not-ready',
          message: 'FirebaseAuth ยังไม่พร้อมใช้งาน',
        );
      }

      await Future.wait([
        auth.signOut(),
        GoogleSignIn.instance.signOut(),
      ]);
    } on FirebaseAuthException catch (error) {
      setState(() {
        _errorMessage = error.message ?? error.code;
      });
    } catch (error) {
      setState(() {
        _errorMessage = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam2 - Google Sign In'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: widget.initializationError != null
              ? _buildError()
              : _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final User? user = _currentUser;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exam1Screen()),
            );
          },
          child: const Text('ดูข้อ 1'),
        ),
        const SizedBox(height: 16),
        if (_errorMessage != null) ...[
          Text(
            _errorMessage!,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
        ],
        if (user == null)
          GoogleAuthButton(
            onPressed: _isLoading ? null : _signInWithGoogle,
            isLoading: _isLoading,
          )
        else ...[
          Text(
            'Hello, ${user.displayName ?? 'User'}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _isLoading ? null : _signOut,
            child: const Text('Logout'),
          ),
        ],
      ],
    );
  }

  Widget _buildError() {
    return Text(
      widget.initializationError.toString(),
      style: const TextStyle(color: Colors.red),
      textAlign: TextAlign.center,
    );
  }
}
