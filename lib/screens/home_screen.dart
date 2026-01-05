import 'package:flutter/material.dart';
import 'package:learn_flutter_pro/core/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //değişkenler buraya tanımlıyoruz
  String aktifMesaj=ProjectStrings.welcomeMessage;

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
                  ProjectStrings.appTitle,
            
                  style: TextStyle(
                    fontSize:32,
                    fontWeight: FontWeight.bold,
                    color: ProjectColors.primaryColor,
                    
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Icon(Icons.check_circle, color: ProjectColors.primaryColor, size: 50,),
                Text(
                  aktifMesaj,
                style:TextStyle(
                  fontSize: 18,
                  color: Colors.black54
                  ),
                ),
                const SizedBox(height: 20,),
                ElevatedButton(
                  onPressed:() {
                    setState(() {
                      aktifMesaj=ProjectStrings.newMessage;
                    });
                  },
                  
                child: const Text("Mesajı Değiştir")
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
