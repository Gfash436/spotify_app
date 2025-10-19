class MusicModel {
  final String name;
  final String image;
  final String desc;
  final String audioUrl;

  const MusicModel({
    required this.name,
    required this.image,
    required this.desc,
    required this.audioUrl,
  });

  factory MusicModel.fromJson(Map<String, dynamic> json) {
    return MusicModel(
      name: json['name'],
      image: json['image'],
      desc: json['desc'],
      audioUrl: json['audioUrl'],
    );
  }
}
