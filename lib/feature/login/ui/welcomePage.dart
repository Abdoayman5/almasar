import 'package:flutter/material.dart';
import 'package:almasar_project/feature/login/ui/login.dart';

class welcomePage extends StatelessWidget{

  @override
  Widget build(BuildContext context){

    return Scaffold(


      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  "assets/images/Almasar-logo 1.png",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                "assets/images/download 222(34) 1.png",
                width: 770,
                height: 580,

              ),
              Positioned(
                bottom: 50,

                  child: SizedBox(width: MediaQuery.of(context).size.width*0.8,
                  height: 50,
                      child: ElevatedButton(onPressed: (){
                        Navigator.push(context,
                          MaterialPageRoute(
                              builder: (context)=>FirstScreen()),  );
                      },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue
                          ),
                          child: Text("دعتا تبدء",

                          )),
                      ),
              ),
            ],
          ),

        ],
      )
    );





  }
}