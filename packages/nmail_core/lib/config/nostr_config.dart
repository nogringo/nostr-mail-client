import 'package:ndk/ndk.dart';

class NostrConfig {
  /// Popular relays where kinds 0 and 10002 are published, and looked up when
  /// an author's own relays are unknown.
  static const popularRelays = [
    'wss://relay.nmail.li',
    'wss://relay.primal.net',
    'wss://relay.ditto.pub',
  ];

  /// Relays that index kind 0 / 10002 for the whole network.
  static const discoveryRelays = [
    'wss://purplepag.es',
    'wss://directory.yabu.me',
    // Refuses kind 0, but Coracle and Flotilla look up relay lists there.
    'wss://indexer.coracle.social',
  ];

  /// Where Profile Themes (kind 36767) are published, mostly by Ditto.
  static const communityThemeRelays = [
    'wss://relay.ditto.pub',
    'wss://relay.primal.net',
    'wss://relay.nmail.li',
    'wss://relay.dreamith.to',
    'wss://relay.nostr.net',
  ];

  /// NIP-46 relays for QR code logins. Each session keeps the list it logged
  /// in with, so a change only reaches new logins.
  static const nostrConnectRelays = [
    'wss://bunker.nmail.li',
    'wss://nrs.primal.net',
  ];

  static const nip46ClientMetadata = Nip46ClientMetadata(
    perms: [
      "get_public_key",
      "nip04_decrypt",
      "nip44_encrypt",
      "nip44_decrypt",
      "sign_event:0",
      "sign_event:5",
      "sign_event:13",
      "sign_event:16",
      "sign_event:62",
      "sign_event:1301",
      "sign_event:1985",
      "sign_event:1990",
      "sign_event:5905",
      "sign_event:10000",
      "sign_event:10002",
      "sign_event:10013",
      "sign_event:10050",
      "sign_event:10063",
      "sign_event:22242",
      "sign_event:24242",
      "sign_event:27235",
      "sign_event:30078",
      "sign_event:31234",
      "sign_event:36205",
      "sign_event:36767",
      "sign_event:38522",
    ],
    name: "Nmail",
    url: "https://app.nostrmail.org",
    image:
        "https://raw.githubusercontent.com/nogringo/nostr-mail-client/refs/heads/main/icons/web/icon-512-maskable.png",
  );

  /// The kind 10002 of a new account. NIP-65 asks for 2 to 4 relays.
  static const defaultInboxOutboxRelays = [
    'wss://relay.nmail.li',
    'wss://nostr-01.yakihonne.com',
    'wss://relay.primal.net',
  ];

  /// Each takes every kind Nmail publishes from any key, serves it to anyone
  /// and keeps it for more than a year.
  static const recommendedInboxOutboxRelays = [
    ...defaultInboxOutboxRelays,
    'wss://relay.ditto.pub',
    'wss://nostr.data.haus',
    'wss://relay.nostrcheck.me',
    'wss://relay.nostr.net',
  ];

  /// The kind 10050 of a new account. NIP-17 asks for 1 to 3 relays.
  static const defaultDmRelays = [
    'wss://relay.nmail.li',
    'wss://relay.nostrcheck.me',
    'wss://relay.nostr.net',
  ];

  /// Each takes a gift wrap from any key, serves it only to its recipient
  /// (NIP-42) and deletes it when the recipient asks (NIP-59).
  static const recommendedDmRelays = [
    ...defaultDmRelays,
    'wss://relay.monostr.com',
    'wss://relay.silentmode.st',
    'wss://relay.nostr.buzz',
  ];

  static const recommendedPrivateRelays = ['wss://private.nmail.li'];

  /// The kind 10063 of a new account. The first one is linked in profiles, so
  /// it has to take pictures, which blossom.nmail.li refuses.
  static const defaultBlossomServers = [
    'https://blossom.ditto.pub',
    'https://blossom.nmail.li',
    'https://nostr.download',
  ];

  /// Each takes encrypted blobs from any key. Many public servers take only
  /// media, such as blossom.primal.net and blossom.yakihonne.com.
  static const recommendedBlossomServers = [
    ...defaultBlossomServers,
    'https://files.sovbit.host',
    'https://blossom.dreamith.to',
  ];

  static const recommendedBlossomInboxServers = [
    'https://blossom-inbox.nmail.li',
  ];

  static const recommendedBridges = ['uid.ovh'];

  /// Scheduler DVM that runs kind:5905 jobs to deliver scheduled emails, until
  /// the user picks others.
  static const schedulerDvm =
      '25c75b8453b318c591ac8a09455fcdf96d9582d1636e4c0df87c5d43963f26d4';

  /// Serves the relay list (kind 10002) of [schedulerDvm].
  static const schedulerDvmRelay = 'wss://scheduler.nmail.li';
}
