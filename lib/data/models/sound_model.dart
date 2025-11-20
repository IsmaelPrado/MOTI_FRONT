class Sound {
  final int id;
  final String name;
  final String url;
  final String license;
  final String previewMp3;

  Sound({
    required this.id,
    required this.name,
    required this.url,
    required this.license,
    required this.previewMp3,
  });

  factory Sound.fromJson(Map<String, dynamic> json) {
    return Sound(
      id: json['id'],
      name: json['name'],
      url: json['url'],
      license: json['license'],
      previewMp3: json['previews']?['preview-hq-mp3'] ?? '',
    );
  }
}
