

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState()=> _MainAppState();

}
class _MainAppState extends State<MainApp> {
  double size = 0;
  String inputvalue="";
  String calculatedvalue="";
  String operator="";
  

  @override
  Widget build(BuildContext context) {

    size = MediaQuery.of(context).size.width / 20;
    return  MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              child: Text(
                inputvalue,

                style: TextStyle(color: Colors.white,fontSize: 100),
              ),
            ),
            

            Column(
              children: [
                Container(
                  alignment: Alignment.center,
                ),

                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    calcuButton("7", Colors.white),
                    calcuButton("8", Colors.white),
                    calcuButton("9", Colors.white),
                    calcuButton("/", Colors.orange),
                     
                  ],
                ),
                
                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    calcuButton("4", Colors.white),
                    calcuButton("5", Colors.white),
                    calcuButton("6", Colors.white),
                    calcuButton("*", Colors.orange),
                     
                  ],
                ),
                
                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    calcuButton("1", Colors.white),
                    calcuButton("2", Colors.white),
                    calcuButton("3", Colors.white),
                    calcuButton("-", Colors.orange),
                     
                  ],
                ),
                
                Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    calcuButton("0", Colors.white),
                    calcuButton(".", Colors.white),
                    calcuButton("=", Colors.white),
                    calcuButton("+", Colors.orange),
                     
                  ],
                )
              ],
            ),
             calcuButton("clear", Colors.black)
          ],

        ),
      ),
    );
  }

Widget calcuButton(String text, Color bgcolor ){
  return InkWell(
    onTap: () {
      if(text=="clear"){
        setState((){
        inputvalue = "";
        operator="";
        calculatedvalue="";


      });

      }else if (text == "+" || text=="-" || text=="*" || text=="/"){
        setState(() {
          calculatedvalue=inputvalue;
          inputvalue="";
          operator=text;

        });
      }else if(text == "="){
        setState(() {
          double calcu = double.parse(calculatedvalue);
          double input = double.parse(inputvalue);
          if(operator=="+"){
            inputvalue=(calcu + input).toString();
          }else if(operator == "-"){
            inputvalue=(calcu - input).toString();
          }else if(operator=="*"){
            inputvalue=(calcu * input).toString();
          }else if(operator=="/"){
            inputvalue=(calcu + input).toString();
          }

        });
      }
      else{
        setState(() {
          inputvalue = inputvalue + text;
        });

      }
      
    },
    child: Container(
                        decoration:BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100),
    
                        ) ,
                         margin: EdgeInsets.all(10),
                         height: size,
                         width: size,
                         alignment: Alignment.center,
                         child: Text(
                            text,
                          style: TextStyle(
                            color: Colors.lightBlueAccent,fontSize: 30
                
                          ),
                         ),
              
    
                       ),
  );
              
}
}