import 'package:flutter/material.dart';

void main() {
  runApp(const BaslangicUygulamasi());
}

class BaslangicUygulamasi extends StatelessWidget {
  const BaslangicUygulamasi({super.key});
  //değişkenler buraya tanımlıyoruz
  final String baslikMetni="Merhaba Flutter";
  final Color anaRenk=Colors.deepPurple;
  final double yaziBoyutu=32.0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // O sağ üstteki çirkin "Debug" bandını kaldırır
          //theme: tüm uygulamanın ana renk paletini buradan yönetiriz,
          theme:ThemeData(
            primarySwatch: Colors.deepPurple,
            useMaterial3: true,
          ),
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  baslikMetni,
            
                  style: TextStyle(
                    fontSize:yaziBoyutu,
                    fontWeight: FontWeight.bold,
                    color: anaRenk,
                    
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Icon(Icons.check_circle, color: anaRenk, size: 50,),
                Text("İlk mimari kurulum görevi tamamlandı.",
                style:TextStyle(fontSize: 18,color: Colors.black54) ,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


