import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// The named database used by the existing app. Never use the default one.
const databaseId = 'ai-studio-android-bizconne-6db69475-d578-4e04-83f2-357032fad999';

FirebaseFirestore get db => FirebaseFirestore.instanceFor(app: Firebase.app(), databaseId: databaseId);

enum FirebaseStatus { ready, notConfigured, failed }

Future<FirebaseStatus> initFirebase() async {
  const apiKey = String.fromEnvironment('FB_API_KEY');
  const projectId = String.fromEnvironment('FB_PROJECT_ID');
  const sender = String.fromEnvironment('FB_SENDER_ID');
  const bucket = String.fromEnvironment('FB_STORAGE_BUCKET');
  const androidAppId = String.fromEnvironment('FB_ANDROID_APP_ID');
  const iosAppId = String.fromEnvironment('FB_IOS_APP_ID');
  final ios = defaultTargetPlatform == TargetPlatform.iOS;
  final appId = ios ? iosAppId : androidAppId;
  if ([apiKey, projectId, sender, appId].any((v) => v.isEmpty)) return FirebaseStatus.notConfigured;
  try {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: apiKey,
        appId: appId,
        messagingSenderId: sender,
        projectId: projectId,
        storageBucket: bucket,
        iosBundleId: ios ? 'com.aistudio.bizconnect.hybr' : null,
      ),
    );
    return FirebaseStatus.ready;
  } catch (e) {
    debugPrint('Firebase init failed: $e');
    return FirebaseStatus.failed;
  }
}
