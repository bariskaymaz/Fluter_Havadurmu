import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hava_durumu_app/models/person_model.dart';

class JsonApiFuture extends StatelessWidget {
  const JsonApiFuture({super.key});

  Future<List<Person>> _loadJSON() async {
    try {
      await Future.delayed(Duration(seconds: 3)); // Simülasyon için gecikme
      String jsonString = await rootBundle.loadString(
        'assets/data/persons.json',
      );
      Map<String, dynamic> jsonMap = json.decode(jsonString);

      List<dynamic> jsonlist = jsonMap['persons'];
      List<Person> kisiler = jsonlist
          .map((eleman) => Person.fromJson(eleman))
          .toList();

      for (var kisi in kisiler) {
        debugPrint(kisi.isim);
      }

      return kisiler;
    } catch (e) {
      debugPrint(e.toString());
      return Future.error(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Person>>(
      future: _loadJSON(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          var mypersonlist = snapshot.data!; // ← ! ekledik
          return ListView.builder(
            itemCount: mypersonlist.length,
            itemBuilder: (context, index) {
              var tekperson = mypersonlist[index];
              return ListTile(
                title: Text(tekperson.isim),
                subtitle: Text(tekperson.adres.toString()),
                leading: CircleAvatar(child: Text(tekperson.id.toString())),
              );
            },
          );
        } else if (snapshot.hasError) {
          return Center(child: Text('Hata geldi'));
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
