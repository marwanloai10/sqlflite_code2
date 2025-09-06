import 'package:flutter/material.dart';
import 'package:task02/home.dart';
import 'package:task02/sqldb.dart';
class Addnote extends StatefulWidget {
  const Addnote({super.key});

  @override
  State<Addnote> createState() => _AddnoteState();
}

class _AddnoteState extends State<Addnote> {
  GlobalKey <FormState> formstate = GlobalKey();
  TextEditingController note = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController color = TextEditingController();
  sqldb sqlDb = sqldb();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add note"),
      ),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: ListView(
          children: [
            Form(
              key: formstate,
                child: Column(
              children: [
                   TextFormField(
                  controller: note,
                     decoration:InputDecoration(
                       hintText: "note"
                     ),
                ), TextFormField(
                  decoration:InputDecoration(
                      hintText: "title"
                  ),
                  controller: title,
                ), TextFormField(
                  decoration:InputDecoration(
                      hintText: "color"
                  ),
                  controller: color,
                ),
                SizedBox(height: 50.0,),
                Container(
                  height: 70,
                  child: MaterialButton(
                    textColor: Colors.white,
                    color: Colors.blue,
                    onPressed: () async {
                       int response = await sqlDb.insertdata(
                           '''
                          INSERT INTO notes (note, title, color)
                          VALUES ('${note.text}', '${title.text}', '${color.text}')
                           '''
                       );
                       if(response > 0){
                         Navigator.of(context).pushAndRemoveUntil(
                             MaterialPageRoute(builder: (context)=>home()), (route)=>false);
                       }
                       print("response-----------------");
                    },
                    child: Text('Add notes'),
                  ),
                )

              ],))
          ],
        ),
      ),
      
    );
  }
}
