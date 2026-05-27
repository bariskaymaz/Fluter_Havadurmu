import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
// Dosya adı düzeltildi

class ListviewKullanimi extends StatelessWidget {
  ListviewKullanimi({super.key});

  final List<Ogrenci> tumOgrenciler = List.generate(100, (index) {
    return Ogrenci(isim: 'Öğrenci $index', id: index, erkekmi: index % 2 == 0);
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tumOgrenciler.length,
      itemBuilder: (context, index) => Card(
        color: tumOgrenciler[index].erkekmi ? Colors.blue : Colors.pink,
        child: ListTile(
          onTap: () {
            debugPrint('Tıklandı: ${tumOgrenciler[index].isim}');
            SmartDialog.show(
              builder: (context) {
                return Container(
                  height: 80,
                  width: 180,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Tıklandı: ${tumOgrenciler[index].isim}',
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            );
          },
          onLongPress: () =>
              debugPrint('Uzun basıldı: ${tumOgrenciler[index].isim}'),
          title: Text(tumOgrenciler[index].isim),
          subtitle: Text(tumOgrenciler[index].id.toString()),
          leading: CircleAvatar(
            child: Icon(
              tumOgrenciler[index].erkekmi ? Icons.male : Icons.female,
            ),
          ),
        ),
      ),
    );
  }
}

// Öğrenci sınıfı
class Ogrenci {
  final String isim;
  final int id;
  final bool erkekmi;

  Ogrenci({required this.isim, required this.id, required this.erkekmi});
}
// Öğrenci sınıfının toString metodu
  