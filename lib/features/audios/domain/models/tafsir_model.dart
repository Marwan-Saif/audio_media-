class TafsirModel {
  String? name;
  List<Soar>? soar;

  TafsirModel({this.name, this.soar});

  TafsirModel.fromJson(Map<String, dynamic> json) {
    json = json['tafasir'];
    name = json['name'];
    if (json['soar'] != null) {
      soar = <Soar>[];
      json['soar'].forEach((v) {
        soar!.add(Soar.fromJson(v));
      });
    }
  }
}

class Soar {
  int? id;
  int? tafsirId;
  String? name;
  String? url;
  int? suraId;

  Soar({this.id, this.tafsirId, this.name, this.url, this.suraId});

  Soar.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tafsirId = json['tafsir_id'];
    name = json['name'];
    url = json['url'];
    suraId = json['sura_id'];
  }
}
