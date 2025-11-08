import 'package:flutter/material.dart';
import 'package:justeasymedfilldata/Pages/EpisodeForm.dart';
import 'package:justeasymedfilldata/Pages/ListeSeriesPage.dart';

import '../Models/FixeBD.dart';
import '../Models/Serie.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(bottom: 40),
              height: MediaQuery
                  .of(context)
                  .size
                  .height / 2.5,
              child: Image.asset("assets/med.jpeg",
                fit: BoxFit.fill,),
            ),


            SizedBox(height: 25,),

            ElevatedButton(onPressed: (){
              Navigator.push(context,
              MaterialPageRoute(builder: (BuildContext context){
                return SerieEpisodeFormPage();
              }));
            },
            child: Text("Nouvel Episode")),

            SizedBox(height: 25,),

            ElevatedButton(onPressed: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context){
                    return ListeSeriesPage(series: list_series);
                  }));
            },
                child: Text("Mes enregistrements")),

            SizedBox(height: 50,)


          ],
        ),
      ),
    );
  }
}
