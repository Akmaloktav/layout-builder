import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Kita tahu bahwa untuk mengatur item-item atau widget-widget agar responsif terhadap layar hp kita bisa menggunakan media query
// bagaimana jika item atau widget tersebut berada di dalam widget lain atau diibaratkan sebuah kota si item tersebut berada di dalam si kotak tersebut
//  disitulah layout builder berguna, agar item-item tersebut menyesuaikan terhadap kotaknya dan menggunakan persentase tinggi atau labernya terhadap kotaknya
// contraints yaitu mendapatkan ukuran-ukuran dari si wadahnya

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final widthApp = MediaQuery.of(context).size.width; // lebar keseluruhan app
    final heightApp = MediaQuery.of(context).size.height; // tinggi keseluruhan app
    final paddingTop = MediaQuery.of(context).padding.top; // area dimana terdapat baterai, jam, kalender dan notifikasi

    final myAppBar = AppBar(
      title: Text("Test Layout Builder"),
    );
    final heightBody = heightApp - paddingTop - myAppBar.preferredSize.height; // area body yaitu tinggi layar kecuali appbar dan padding top

    return Scaffold(
      appBar: myAppBar,
      body: Container(
        width: widthApp,
        height: heightBody * 0.5,
        color: Colors.grey,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: MyContainer(), // Tidak perlu lagi mengirimkan lebar
            ),
            Expanded(
              child: MyContainer(),
            ),
            Expanded(
              child: MyContainer(),
            ),
          ],
        ),
      ),
    );
  }
}

class MyContainer extends StatelessWidget {
  const MyContainer({super.key});

  // final double height;

  // const MyContainer(
  //   this.height,
  // );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin: EdgeInsets.all(4),
          width: constraints.maxWidth * 0.5,
          height: constraints.maxHeight * 0.8,
          color: Colors.blue,
          child: Center(
            child: Text(
              "Width: ${constraints.maxWidth.toStringAsFixed(2)}\n"
              "Height: ${constraints.maxHeight.toStringAsFixed(2)}",
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }
}

