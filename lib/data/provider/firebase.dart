import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase.g.dart';

// The region where the functions in `functions/` are deployed.
const _functionsRegion = 'asia-northeast1';

/// Provides the [FirebaseAnalytics] instance of the default Firebase app.
@Riverpod(keepAlive: true)
FirebaseAnalytics firebaseAnalytics(Ref ref) => FirebaseAnalytics.instance;

/// Provides the [FirebaseAuth] instance of the default Firebase app.
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuth(Ref ref) => FirebaseAuth.instance;

/// Provides the [FirebaseFunctions] instance for the region where this app's
/// Cloud Functions for Firebase are deployed.
@Riverpod(keepAlive: true)
FirebaseFunctions firebaseFunctions(Ref ref) =>
    FirebaseFunctions.instanceFor(region: _functionsRegion);

/// Provides the [FirebaseRemoteConfig] instance of the default Firebase app.
@Riverpod(keepAlive: true)
FirebaseRemoteConfig firebaseRemoteConfig(Ref ref) =>
    FirebaseRemoteConfig.instance;
