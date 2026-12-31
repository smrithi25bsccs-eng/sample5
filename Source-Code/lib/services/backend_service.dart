import 'dart:async';

import '../models/kindness_models.dart';

/// Backend provider choice for authentication, database, activity storage,
/// and real-time updates.
enum BackendProvider { local, firebase, supabase }

/// Configuration for connecting KindnessKarma to Firebase or Supabase.
/// Supply real project keys via `--dart-define` when deploying.
class BackendConfig {
  final BackendProvider provider;
  final String supabaseUrl;
  final String supabaseAnonKey;
  final String firebaseProjectId;

  const BackendConfig({
    this.provider = BackendProvider.local,
    this.supabaseUrl = '',
    this.supabaseAnonKey = '',
    this.firebaseProjectId = '',
  });

  bool get isConfigured =>
      (provider == BackendProvider.supabase &&
          supabaseUrl.isNotEmpty &&
          supabaseAnonKey.isNotEmpty) ||
      (provider == BackendProvider.firebase && firebaseProjectId.isNotEmpty);

  static const fromEnvironment = BackendConfig(
    provider: BackendProvider.local,
    supabaseUrl: String.fromEnvironment('SUPABASE_URL'),
    supabaseAnonKey: String.fromEnvironment('SUPABASE_ANON_KEY'),
    firebaseProjectId: String.fromEnvironment('FIREBASE_PROJECT_ID'),
  );
}

/// Abstract backend service covering auth, activity storage, and real-time streams.
abstract class BackendService {
  BackendProvider get provider;
  bool get isConnected;

  Stream<List<KindnessAct>> watchActivities();
  Stream<List<CommunityPin>> watchCommunityPins();

  Future<void> signInWithEmail(String email, String password);
  Future<void> signInWithGoogle();
  Future<void> signInWithPhone(String phone, String otp);
  Future<void> signOut();

  Future<void> syncActivity(KindnessAct act);
  Future<void> syncCommunityPin(CommunityPin pin);
  void dispose();
}

/// Default in-app backend adapter providing real-time streams with local sync
/// until Firebase or Supabase credentials are supplied via [BackendConfig].
class CloudBackendAdapter implements BackendService {
  final BackendConfig config;
  final _actsController = StreamController<List<KindnessAct>>.broadcast();
  final _pinsController = StreamController<List<CommunityPin>>.broadcast();

  final List<KindnessAct> _acts = [];
  final List<CommunityPin> _pins = [];

  CloudBackendAdapter({this.config = BackendConfig.fromEnvironment});

  @override
  BackendProvider get provider => config.provider;

  @override
  bool get isConnected => config.isConfigured;

  @override
  Stream<List<KindnessAct>> watchActivities() => _actsController.stream;

  @override
  Stream<List<CommunityPin>> watchCommunityPins() => _pinsController.stream;

  @override
  Future<void> signInWithEmail(String email, String password) async {
    // Wire FirebaseAuth.instance.signInWithEmailAndPassword
    // or Supabase.instance.client.auth.signInWithPassword here.
  }

  @override
  Future<void> signInWithGoogle() async {
    // Wire GoogleSignIn + FirebaseAuth/Supabase OAuth here.
  }

  @override
  Future<void> signInWithPhone(String phone, String otp) async {
    // Wire FirebaseAuth.verifyPhoneNumber or Supabase OTP verification here.
  }

  @override
  Future<void> signOut() async {
    // Wire provider sign-out here.
  }

  @override
  Future<void> syncActivity(KindnessAct act) async {
    _acts.insert(0, act);
    _actsController.add(List.unmodifiable(_acts));
  }

  @override
  Future<void> syncCommunityPin(CommunityPin pin) async {
    _pins.insert(0, pin);
    _pinsController.add(List.unmodifiable(_pins));
  }

  @override
  void dispose() {
    _actsController.close();
    _pinsController.close();
  }
}
