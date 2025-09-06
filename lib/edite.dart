import 'package:flutter/material.dart';
import 'package:task02/home.dart';
import 'package:task02/sqldb.dart';

class editenote extends StatefulWidget {
  final note;
  final title;
  final color;
  final id;

  const editenote({super.key, this.note, this.title, this.id, this.color});

  @override
  State<editenote> createState() => _editenoteState();
}

class _editenoteState extends State<editenote> {
  GlobalKey<FormState> formstate = GlobalKey();
  TextEditingController note = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController color = TextEditingController();
  sqldb sqlDb = sqldb();

  @override
  void initState() {
    note.text = widget.note;
    title.text = widget.title;
    color.text = widget.color;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edite note")),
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
                    decoration: InputDecoration(hintText: "note"),
                  ),
                  TextFormField(
                    decoration: InputDecoration(hintText: "title"),
                    controller: title,
                  ),
                  TextFormField(
                    decoration: InputDecoration(hintText: "color"),
                    controller: color,
                  ),
                  SizedBox(height: 50.0),
                  Container(
                    height: 70,
                    child: MaterialButton(
                      textColor: Colors.white,
                      color: Colors.blue,
                      onPressed: () async {
                        int response = await sqlDb.updatedata('''
                           UPDATE notes
                           SET note = '${note.text}', title = '${title.text}', color = '${color.text}'
                           WHERE id = ${widget.id}
                             ''');
                        print("response-----------------");

                        if (response > 0) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => home()),
                                (route) => false,
                          );
                          print("response-/////////////-");
                        }
                        print("response-----------------");
                      },

                      child: Text('Edite notes'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
