import 'package:flutter/material.dart';
import 'package:project_profile/see_more.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Home(),
));

class Home extends StatelessWidget {
  const Home({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
          image: AssetImage("assets/images/background.jpg"),
              fit: BoxFit.cover,
          ),
        ),

        child: Stack(
          alignment: Alignment.center,
          children: <Widget> [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide,
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0),),
                color: Colors.grey,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[

                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: AssetImage("assets/images/profile.jpg"),
                      ),
                      Text("Muhammad Attala Keanu Cheva Prabowo", textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)
                      ),
                      Text("Vocational High School Student at SMK Wikrama Bogor", textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.white)
                      ),

                      TextButton(onPressed: (){
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Detail()));
                      }, child: Text("See More", textAlign: TextAlign.center,)
                      ),
                    ]
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}