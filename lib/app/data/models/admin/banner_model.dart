class BannerModel {
  final String id;
  final String title;
  final String subtitle;
  final String image;

  BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json["_id"] ?? json["id"] ?? "",
      title: json["title"] ?? "",
      subtitle: json["subtitle"] ?? "",
      image: json["image"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "subtitle": subtitle,
      "image": image,
    };
  }
}