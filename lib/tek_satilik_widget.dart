import 'package:flutter/material.dart';

class Teksatirliklisttle extends StatelessWidget {
  const Teksatirliklisttle({super.key});

  @override
  Widget build(BuildContext context) {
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
