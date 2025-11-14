import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
}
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
            children: [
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
            ]
        ),
      ),
    ),
    );

  }
}
 

