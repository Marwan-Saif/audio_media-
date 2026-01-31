class RadiosModel {
  List<Radios>? radios;

  RadiosModel({this.radios});

  RadiosModel.fromJson(Map<String, dynamic> json) {
    if (json['radios'] != null) {
      radios = <Radios>[];
      json['radios'].forEach((v) {
        radios!.add(Radios.fromJson(v));
      });
    }
  }
}

class Radios {
  int? id;
  String? name;
  String? url;

  Radios({this.id, this.name, this.url});

  Radios.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    url = json['url'];
  }
}
