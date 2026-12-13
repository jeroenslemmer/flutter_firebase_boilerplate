import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_router.dart';
import 'recovery_return.dart';

class NativeRecoveryListener extends StatefulWidget {
  const NativeRecoveryListener({
    required this.links,
    required this.preferences,
    required this.child,
    super.key,
  });

  final AppLinks links;
  final SharedPreferences preferences;
  final Widget child;

  @override
  State<NativeRecoveryListener> createState() => _NativeRecoveryListenerState();
}

class _NativeRecoveryListenerState extends State<NativeRecoveryListener> {
  StreamSubscription<Uri>? _subscription;
  bool _handling = false;

  @override
  void initState() {
    super.initState();
    // app_links delivers the initial link and subsequent links on this stream.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _subscription = widget.links.uriLinkStream.listen(
        _handle,
        onError: (Object _) => debugPrint('Could not read app return link.'),
      );
    });
  }

  Future<void> _handle(Uri uri) async {
    if (_handling || !RecoveryReturn.isLoginLink(uri)) return;
    _handling = true;
    try {
      final auth = FirebaseAuth.instance;
      final localRequest = await RecoveryReturn.consumeRequest(
        widget.preferences,
        auth.currentUser?.uid,
      );
      if (localRequest) await auth.signOut();
      if (mounted) appRouter.go('/login');
    } catch (_) {
      // Do not log URLs or credentials, and do not report a successful return.
      debugPrint('Could not return to the login screen.');
    } finally {
      _handling = false;
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
