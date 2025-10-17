import 'package:firebase_messaging/firebase_messaging.dart';

/// Fetches the FCM token (Player ID) for the current device.
/// Returns `null` if unable to retrieve it.
Future<String?> getPlayerId() async {
  try {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission for notifications (important for iOS)
    await messaging.requestPermission();

    // Get the FCM token
    String? token = await messaging.getToken();

    if (token != null) {
      print("✅ Player ID (FCM Token): $token");
    } else {
      print("⚠️ Unable to get Player ID.");
    }

    return token;
  } catch (e) {
    print("❌ Error fetching Player ID: $e");
    return null;
  }
}
