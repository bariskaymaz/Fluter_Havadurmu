import 'package:flutter/material.dart';
import 'package:hava_durumu_app/listview_kullanimi.dart';

class GridviewCesitleri extends StatelessWidget {
  GridviewCesitleri({super.key});
  final List<Ogrenci> ogrenciler = List.generate(500, (index) {
    String isim = 'Ogrenci $index';
    int id = index + 10;
    bool erkekmi = index % 2 == 0;
    return Ogrenci(isim: isim, id: id, erkekmi: erkekmi);
  });
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 600
            ? 4
            : 2, // Ekran genişliğine göre sütun sayısını ayarlar
        childAspectRatio: MediaQuery.of(context).size.width > 600
            ? 1
            : 1.5, // Ekran genişliğine göre çocukların oranını ayarlar
        mainAxisSpacing: 10, // satırlar arasındaki boşluk
        crossAxisSpacing: 10, // sütunlar arasındaki boşluk
      ),
      itemBuilder: (context, index) {
        final ogrenci = ogrenciler[index];
        return Container(
          color: Colors.purple[100 * ((index + 1) % 10)],
          child: Text(ogrenci.toString()),
          alignment: Alignment.center,
        );
      },
    );
  }

  GridView gridviewextendkullanimi() {
    return GridView.extent(
      maxCrossAxisExtent: 200, // Her bir elemanın maksimum genişliği
      padding: const EdgeInsets.all(10), // GridView'un kenar boşlukları
      mainAxisSpacing: 10, // satırlar arasındaki boşluk
      crossAxisSpacing: 10, // sütunlar arasındaki boşluk
      scrollDirection: Axis
          .vertical, // GridView'un kaydırma yönü, dikey olarak ayarlanmıştır.
      // scrollDirection, GridView'un kaydırma yönünü belirler.
      children: createContainer(
        // createContainer fonksiyonu, 20 adet Container widget'ı oluşturur.
        // createContainer fonksiyonu, yukarıda tanımlanmıştır.
        20,
      ),
    );
  }

  GridView gridviewkullanimi() {
    return GridView.count(
      crossAxisCount:
          4, // her satırda 4 eleman// GridView.count, Flutter'da ızgara düzeni oluşturmak için kullanılır.
      // crossAxisCount, her satırda kaç eleman olacağını belirtir.
      padding: const EdgeInsets.all(10), // GridView'un kenar boşlukları
      mainAxisSpacing: 10, // satırlar arasındaki boşluk
      crossAxisSpacing: 10, // sütunlar arasındaki boşluk
      scrollDirection: Axis
          .vertical, // GridView'un kaydırma yönü, dikey olarak ayarlanmıştır.
      // scrollDirection, GridView'un kaydırma yönünü belirler.
      children: createContainer(
        // createContainer fonksiyonu, 20 adet Container widget'ı oluşturur.
        // createContainer fonksiyonu, yukarıda tanımlanmıştır.
        20,
      ),
    );
  }
}

List<Widget> createContainer(int length) {
  //burada bir fonksiyon tanımlıyoruz
  // length parametresi, kaç tane Container oluşturulacağını belirtir.
  return List.generate(length, (index) {
    var renkshade =
        100 *
        ((index + 1) % 10); // 100 ile çarpma işlemi, renk tonunu belirler.
    var sonshede = renkshade == 0
        ? 100
        : renkshade; // eğer renkshade 0 ise 100 olarak ayarlanır, aksi halde renkshade değeri kullanılır.
    return Container(
      color: Colors.purple[sonshede],
      alignment: Alignment.center, // Container içindeki metni ortalar
      margin: const EdgeInsets.all(5), // her Container için kenar boşlukları
      child: Text(
        'Eleman $sonshede',
        style: TextStyle(fontSize: 20, color: Colors.white),
        textAlign: TextAlign.center,
      ), // burada renk tonu belirleniyor
    );
  });
}
