import 'package:flutter/foundation.dart';
import 'package:ndk/ndk.dart';

/// Holds a profile and notifies whenever another copy of it comes in.
///
/// A [ValueNotifier] would drop it: [Metadata] equality only compares pubkeys.
class ProfileNotifier extends ChangeNotifier
    implements ValueListenable<Metadata?> {
  Metadata? _value;

  @override
  Metadata? get value => _value;

  set value(Metadata? metadata) {
    if (identical(_value, metadata)) return;
    _value = metadata;
    notifyListeners();
  }
}
