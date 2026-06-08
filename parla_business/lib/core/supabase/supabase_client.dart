import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ParlaSupabase {
  ParlaSupabase._();

  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static SupabaseClient? get clientOrNull => _initialized ? Supabase.instance.client : null;

  static SupabaseClient get client {
    if (!_initialized) {
      throw StateError('Supabase is not initialized. Using dummy repositories.');
    }
    return Supabase.instance.client;
  }

  /// Call from main() before runApp. Uses --dart-define=SUPABASE_URL and SUPABASE_ANON_KEY.
  /// If not set, app continues with dummy data only.
  static Future<void> initialize() async {
    const url = String.fromEnvironment('SUPABASE_URL');
    const anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

    if (url.isEmpty || anonKey.isEmpty) {
      if (kDebugMode) {
        debugPrint('ParlaSupabase: credentials not set — dummy mode');
      }
      return;
    }

    await Supabase.initialize(url: url, anonKey: anonKey);
    _initialized = true;
  }
}
