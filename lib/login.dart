import 'package:flutter/material.dart';
import 'package:project_profile/main.dart';

void main() {
  runApp(const LoginPg());
}

class LoginPg extends StatelessWidget {
  const LoginPg({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Login",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

//test
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int jumlahClk = 0;

  void clickBaru() {
    setState(() {
      jumlahClk++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Login Form'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              decoration: InputDecoration(
                hintText: "Masukkan Email"
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Masukkan Password"
              ),
            ),
            ElevatedButton(onPressed: () {
              print("tombol ini diklik");
              clickBaru();
            },
              child: Text("tambah"),
            ),
            ElevatedButton(onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Home()
                  )
              );
            }, child: Text("Login"),),
            Text("$jumlahClk")
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(onPressed: () {
      //
      // },
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.input_rounded),
      // ),
    );
  }
}
