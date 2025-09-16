import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

main(){
runApp(App1());
}
class App1 extends StatelessWidget{
const App1({super.key});
@override
Widget build(BuildContext context) {
  // TODO: implement build
return MaterialApp(
  //debugShowCheckedModeBanner: false,
  //ctrl+p for more material app options
    theme: ThemeData(
      primarySwatch: Colors.lightBlue,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
    ),
    darkTheme: ThemeData(
      primarySwatch: Colors.teal,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
    ),
    home:homeActivity());
}

}
class homeActivity extends StatelessWidget{
const homeActivity({super.key});

MyScackBar(message,context){
  return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)));
}


@override
Widget build(BuildContext context) {
  // TODO: implement build
  return Scaffold(
    appBar: AppBar(title: Text("WH todo"),
    centerTitle: true,toolbarHeight: 50,
    actions: [
      IconButton(onPressed: (){MyScackBar("Disable Background notification", context);}, icon: Icon(Icons.add_alert)),
      IconButton(onPressed: (){}, icon: Icon(Icons.exit_to_app))
     ],),
   floatingActionButton: FloatingActionButton(
       elevation: 10,
       backgroundColor: Colors.white70,
       child: Icon(Icons.add),
       onPressed:(){
         MyScackBar("Add new note", context);
  },
   ),bottomNavigationBar: BottomNavigationBar(
      currentIndex: 0,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label:"home"),
        BottomNavigationBarItem(icon: Icon(Icons.add),label:"General"),
      ],
    onTap: (int index){
        if(index==0){

        }
        if(index==1){

        }
    },
  ),

   // body: Text("helo"),
  );
}
}

