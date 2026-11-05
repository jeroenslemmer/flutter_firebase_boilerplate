import 'dart:js_interop';

@JS('window.location.assign')
external void _assignLocation(JSString url);

Future<bool> openRecoveryLink(Uri uri) async {
  _assignLocation(uri.toString().toJS);
  return true;
}
