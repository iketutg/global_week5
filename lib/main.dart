import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      home: MyHome(),
    );
  }
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //maka akan menggunakan background dari theme
        //backgroundColor: Colors.blue,
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text("Halaman Utama"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, size: 24.0, color: Colors.black),
          ),
        ],
      ),
      body: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        child: const Text("Pergi ke Halaman Hijau"),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => GreenPage()),
          );
        },
      ),
    );
  }
}

class GreenPage extends StatelessWidget {
  const GreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        title: const Text("Dashboard"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 180.0,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    "https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1194&q=80",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: const BoxDecoration(color: Colors.black45),
                child: const Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: CircleAvatar(
                          radius: 36.0,
                          backgroundImage: NetworkImage(
                            "https://res.cloudinary.com/dotz74j1p/raw/upload/v1716045144/mt9nnjz4ehcvjrcbbofn.png",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(10),
              //decoration: const BoxDecoration(color: Colors.green),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ElevatedButton.icon(
                  //   onPressed: () {},
                  //   label: CircleAvatar(
                  //     backgroundColor: Colors.white,
                  //     radius: 10.0,
                  //     child: Icon(Icons.access_alarm),
                  //   ),
                  // ),
                  ElevatedButton(
                    // tidak bisa kembali ke pages pemanggil sebelumnya
                    //tapi masih bisa kembali ke pages awal
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => PageB()),
                      );
                    },
                    child: Text(
                      "PushReplace Page B",
                      style: TextStyle(fontSize: 20.0),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      //Tambah halaman baru dan hapus semua halaman sebelumnya sesuai kondisi
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => PageC()),
                        (Route<dynamic> route) => false,
                      );
                    },
                    child: Text(
                      "Page pushAndRemoveUntil",
                      style: TextStyle(fontSize: 20.0),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text("popUntil Util"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PageB extends StatelessWidget {
  const PageB({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Page B"), actions: const []),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: const Column(children: []),
        ),
      ),
    );
  }
}

class PageC extends StatelessWidget {
  const PageC({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Page C"), actions: const []),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  //Navigator.popUntil(context, (route) => route.isFirst);
                  Navigator.pushAndRemoveUntil(
                    context,
                    //MaterialPageRoute(builder: (context) => GreenPage()),
                    MaterialPageRoute(builder: (context) => MyHome()),
                    // jika menggunakan ini maka pada saat tombol back menjadi stuck
                    //(Route<dynamic> route) => false, // hapus SEMUA route sebelumnya
                    (Route<dynamic> route) =>
                        route.isFirst, // sisakan route paling bawah
                  );
                },
                child: const Text("Back to Home"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
