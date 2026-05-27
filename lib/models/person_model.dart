import 'dart:convert';

Person personFromJson(String str) => Person.fromJson(json.decode(str));
String personToJson(Person data) => json.encode(data.toJson());

class Person {
  int id;
  String isim;
  List<String> sevdigirenkler;
  int yas;
  bool erkekmi;
  List<Adres> adres;

  Person({
    required this.id,
    required this.isim,
    required this.sevdigirenkler,
    required this.yas,
    required this.erkekmi,
    required this.adres,
  });

  factory Person.fromJson(Map<String, dynamic> json) => Person(
    id: json["id"],
    isim: json["isim"],
    sevdigirenkler: List<String>.from(json["sevdigirenkler"].map((x) => x)),
    yas: json["yas"],
    erkekmi: json["erkekmi"],
    adres: List<Adres>.from(json["adres"].map((x) => Adres.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "isim": isim,
    "sevdigirenkler": List<dynamic>.from(sevdigirenkler.map((x) => x)),
    "yas": yas,
    "erkekmi": erkekmi,
    "adres": List<dynamic>.from(adres.map((x) => x.toJson())),
  };
}

class Adres {
  String il;
  String ilce;
  String tur;
  @override
  String toString() {
    return 'il: $il, ilce: $ilce, tur: $tur';
  }

  Adres({required this.il, required this.ilce, required this.tur});

  factory Adres.fromJson(Map<String, dynamic> json) =>
      Adres(il: json["il"], ilce: json["ilce"], tur: json["tur"]);

  Map<String, dynamic> toJson() => {"il": il, "ilce": ilce, "tur": tur};
}
