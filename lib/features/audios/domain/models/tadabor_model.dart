
class TadaborModel {
  TadaborModel({required this.tadaborItems});
  final List<TadaborItem> tadaborItems;
  factory TadaborModel.fromJson(Map<String, dynamic> json) {
    return TadaborModel(
      tadaborItems: json["tadabor"]["3"] == null
          ? []
          : List<TadaborItem>.from(json["tadabor"]["3"]!.map((x) => TadaborItem.fromJson(x))),
    );
  }

  @override
  String toString() {
    return "$tadaborItems, ";
  }
}

//************* */
class TadaborItem {
  TadaborItem({
    required this.id,
    required this.audioUrl,
    required this.videoUrl,
    required this.imageUrl,
    required this.text,
    required this.title,
    required this.soraName,
    required this.rewayaName,
    required this.reciterName,
    required this.shareDescription,
    required this.shareTitle,
    required this.shareUrl,
  });

  final int? id;
  final dynamic audioUrl;
  final String? videoUrl;
  final String? imageUrl;
  final String? text;
  final String? title;
  final String? soraName;
  final String? rewayaName;
  final String? reciterName;
  final String? shareDescription;
  final String? shareTitle;
  final String? shareUrl;

  factory TadaborItem.fromJson(Map<String, dynamic> json) {
    return TadaborItem(
      id: json["id"],
      audioUrl: json["audio_url"],
      videoUrl: json["video_url"],
      imageUrl: json["image_url"],
      text: json["text"],
      title: json["title"],
      soraName: json["sora_name"],
      rewayaName: json["rewaya_name"],
      reciterName: json["reciter_name"],
      shareDescription: json["share_description"],
      shareTitle: json["share_title"],
      shareUrl: json["share_url"],
    );
  }

  @override
  String toString() {
    return "$id, $audioUrl, $videoUrl, $imageUrl, $text, $title, $soraName, $rewayaName, $reciterName, $shareDescription, $shareTitle, $shareUrl, ";
  }
}
