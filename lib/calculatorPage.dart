import 'package:flutter/material.dart';


class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _firstNumberController = TextEditingController();
  final TextEditingController _secondNumberController = TextEditingController();
  final TextEditingController _resultController = TextEditingController();

  @override
  void dispose() {
    
    _firstNumberController.dispose();
    _secondNumberController.dispose();    
    _resultController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    num n1 = 0 ;
  num n2 = 0;
  String op = "";
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Calculator"),
      ),
      backgroundColor: Colors.white,
      body: StatefulBuilder(
        builder: (context, setState) 
        {
          
          return 
         Padding(
          padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              RichText(text:  TextSpan(
                text: "Simple ",
                style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 9, 245, 40)),
                children: [
                  
                  TextSpan(
                    text: "Calculator",
                    style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.deepPurple)
                  )
                ]
              )),
              const SizedBox(
                height: 80,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Enter first number',
                ),
                controller: _firstNumberController,
                keyboardType: TextInputType.number,
                onChanged: (value) {
          
                  n1 = int.parse(value) ;
                  
                  setState(() {});
                  print(value);
                },
              ),
              const SizedBox(
                height: 20,
              ),
             
              const SizedBox(
                height: 20,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Enter second number',
                ),
                controller: _secondNumberController,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  n2 = int.parse(value) ;
                  setState(() {});
                  print(value);
                },
              ),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                IconButton(onPressed: (){
                  // num restult = num1 + num2;
                  // _resultController.text = result.toString();
                  op = "+";
                  if(op == "+"){
                    num result = n1 + n2;
                    _resultController.text = result.toString();
                    setState(() {});
                  }
                  setState(() {});
                }, icon:Icon(Icons.add) ),
                IconButton(onPressed: (){
                  op = "-";
                  if(op == "-"){
                    num result = n1 - n2;
                    _resultController.text = result.toString();
                    setState(() {});
                  }
                  setState(() {});
                }, icon:Icon(Icons.remove) ),
                IconButton(onPressed: (){
                  op = "*";
                  if(op == "*"){
                    num result = n1 * n2;
                    _resultController.text = result.toString();
                    setState(() {});
                  }
                  setState(() {});
                }, icon:Icon(Icons.close) ),
                IconButton(onPressed: (){
                  op = "/";
                  if(op == "/"){
                    num result = n1 / n2;
                    print("result : $result");
                    _resultController.text = result.toString();
                    setState(() {});
                  }
                  setState(() {});
                }, icon: Text("/",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),) ),
             ],),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width*0.4,
                    color: n1.toString().length == 0 ? Colors.white :
                    n1.toString().length == 1 ? Colors.blue
                    : n1.toString().length == 2 ?Colors.green 
                    : n1.toString().length == 3 ? const Color.fromARGB(255, 255, 59, 190)
                    : n1.toString().length == 4 ? Colors.orange
                    : Colors.red,
                    child: Center(
                      child: Text(
                        
                        n1.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,fontWeight: FontWeight.bold),),
                    ),
                  ),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: op == "" ? Colors.white :
                    op == "+" ? Colors.green :
                    op == "-" ? Colors.red
                    : op == "*" ? Colors.orange
                    : Colors.purple,
                    child: Text(op,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
                  ),
                  Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width*0.4,
                    color: n2.toString().length == 0 ? Colors.white :
                    n2.toString().length == 1 ? Colors.blue
                    : n2.toString().length == 2 ?Colors.green 
                    : n2.toString().length == 3 ? const Color.fromARGB(255, 255, 59, 190)
                    : n2.toString().length == 4 ? Colors.orange
                    : Colors.red
          
                    
                    
                    ,
                    child: Center(
                      child: Text(
                        
                        n2.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,fontWeight: FontWeight.bold),),
                    ),
                  ),
                  
          
                ],
              ),
              // Divider(),
              const SizedBox(
                height: 20,
              ),
               Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Result',
          
                      ),
                      controller: _resultController,
                      readOnly: true,
                      
                    ),
                  ),
                  IconButton(
                      onPressed: () {
                        n1 = 0;
                        n2 = 0;
                        op = "";
                        _firstNumberController.clear();
                        _secondNumberController.clear();
                        _resultController.clear();
                        setState(() {});
                      },
                      icon: Icon(Icons.clear))],
              ),
             
            ],
          ),
        ),
      );

        }
   
    ));
  }
}