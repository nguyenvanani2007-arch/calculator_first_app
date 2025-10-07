import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:function_tree/function_tree.dart';



class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  


  String number1 = '';
  String number2 = '';
  String operator = '';
  String result = '';

  void onButtonPressed(String value) {
    setState(() {
      if(value=='='){
        number1 = result.interpret().toString();
      }else{
        result+=value;
      }
      
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Column(
        children: [
          // phan hien thi phep tinh
          Expanded(
            flex: 1,
            child: Column(
              children: [
                Text(
                  result,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 40,
                  ),
                ),
                SizedBox(height: 50),
                Text(
                  number1,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 40,
                  ),
                ),
              ],
            ),
          ),
          //phan keypad
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Expanded(
                  //row 1
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){
                              onButtonPressed('7');
                            }, 
                            child: Text("7")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){
                              onButtonPressed('8');
                            }, 
                            child: Text("8")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){
                              onButtonPressed('9');
                            }, 
                            child: Text("9")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('+');}, 
                            child: Text("+")
                          ),
                        )
                      
                      ),
                    ],
                  ),                
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('4');}, 
                            child: Text("4")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('5');}, 
                            child: Text("5")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('6');}, 
                            child: Text("6")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('-');}, 
                            child: Text("-")
                          ),
                        )
                      
                      ),
                    ],
                  ),               
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('1');}, 
                            child: Text("1")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('2');}, 
                            child: Text("2")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('3');}, 
                            child: Text("3")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('*');}, 
                            child: Text("*")
                          ),
                        )
                      
                      ),
                    ],
                  ),               
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('0');}, 
                            child: Text("0")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){result='';number1='';}, 
                            child: Text("clear")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){}, 
                            child: Text("nothing")
                          ),
                        )
                      
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: (){onButtonPressed('=');}, 
                            child: Text("=")
                          ),
                        )
                      
                      ),
                    ],
                  ),               
                ),
                
              ],
            )
          )
        ],
      ),
    );
  }

  
}