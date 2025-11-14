import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
}
double degre = 0;
 class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Atelier 4 -statefulWidget ",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold
              )),
              const SizedBox(height: 20),
              Text("la valeur du compteur est : $compteur"),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              IconButton(onPressed: () {
                setState(() {
                  compteur++;
                });
              },

              icon: const Icon(Icons.add)
              ),

              
              IconButton(onPressed: (){
                setState(() {
                  compteur = 0;
                });
              },

              icon: const Icon(Icons.refresh)),
              

              IconButton(onPressed: (){
                setState(() {
                  compteur--;
                });
              },
              icon: const Icon(Icons.remove)),
            ],
          ),
          const SizedBox(height: 20),

          const Text("merci de coisir le degre de rotation"),

          Slider(value: degre,
          min: 0,
          max: 360,
          onChanged: (value) {
            setState(() {
              degre = value;
            });
          },
          ),
          Text("le degre choisi est ${degre.toStringAsFixed(0)}")
            ]
        ),
      ),
    ),
    );

  }
}
 

