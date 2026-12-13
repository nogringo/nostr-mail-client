class AppRelease {
  const AppRelease({
    required this.version,
    required this.url,
    this.assets = const {},
  });

  factory AppRelease.fromGithubJson(Map<String, dynamic> json) => AppRelease(
    version: (json['tag_name'] as String).replaceFirst(RegExp('^v'), ''),
    url: json['html_url'] as String,
    assets: {
      for (final asset in json['assets'] as List? ?? const [])
        asset['name'] as String: asset['browser_download_url'] as String,
    },
  );

  final String version;
  final String url;

  /// Download URLs by file name.
  final Map<String, String> assets;

  /// The URL of the file whose name ends with [suffix], since names carry the
  /// version.
  String? assetUrl(String suffix) {
    for (final MapEntry(key: name, value: url) in assets.entries) {
      if (name.endsWith(suffix)) return url;
    }
    return null;
  }
}
