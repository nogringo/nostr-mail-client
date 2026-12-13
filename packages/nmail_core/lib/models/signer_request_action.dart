import 'package:ndk/ndk.dart';

/// What a pending signer request asks for, in the user's terms. Several NDK
/// methods share one action: nobody needs to tell NIP-04 from NIP-44 here.
enum SignerRequestAction {
  sign,
  encrypt,
  decrypt,
  connect;

  static SignerRequestAction of(SignerMethod method) => switch (method) {
    SignerMethod.signEvent => sign,
    SignerMethod.nip04Encrypt || SignerMethod.nip44Encrypt => encrypt,
    SignerMethod.nip04Decrypt || SignerMethod.nip44Decrypt => decrypt,
    SignerMethod.getPublicKey ||
    SignerMethod.ping ||
    SignerMethod.connect ||
    SignerMethod.switchRelays => connect,
  };
}
