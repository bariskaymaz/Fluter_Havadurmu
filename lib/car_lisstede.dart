import 'package:flutter/material.dart';

class Cardlisstede_kullanimi extends StatefulWidget {
  const Cardlisstede_kullanimi({super.key});

  @override
  State<Cardlisstede_kullanimi> createState() => Cardlisstede_kullanimiState();
}

class Cardlisstede_kullanimiState extends State<Cardlisstede_kullanimi> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.blue,
        shadowColor: const Color.fromARGB(255, 191, 197, 18),
        elevation: 15,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Expanded(child: teksatir()),
            Expanded(child: teksatir()),
            Expanded(child: teksatir()),
            Expanded(child: teksatir()),
            Expanded(child: teksatir()),
          ],
        ),
      ),
    );
  }

  Column teksatir() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ListTile(
          leading: CircleAvatar(
            child: Icon(Icons.add),
          ), //(ikon, resim, vs.) belirtmek için kullanılır.
          trailing: CircleAvatar(
            child: Icon(
              // sağdaki ikon
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
          title: Text('bu bir kart widgetidir', style: TextStyle(fontSize: 24)),
          subtitle: Text('bu bir alt yazidir', style: TextStyle(fontSize: 18)),
        ),
        Divider(
          //Divider, Flutter’da iki widget (genellikle liste elemanları) arasında çizgi (ince yatay veya dikey çizgi) çekmek için kullanılır.
          color: Colors.white,
          indent: 20,
          thickness: 10,
          endIndent: 20,
        ), // alt çizgi
      ],
    );
  }
}
