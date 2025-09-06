import 'package:flutter/material.dart';
import 'package:task02/edite.dart';
import 'sqldb.dart';
import 'package:sqflite/sqflite.dart';
class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}


class _homeState extends State<home> {
  sqldb sqlDb =sqldb();

   Future<List<Map>>selectdata( )async{
    List<Map> response = await sqlDb!.selectdata("SELECT* FROM notes");
    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home page'),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.of(context).pushNamed('addnote');
      },child: Icon(Icons.add),),
      body: Container(
        child: ListView(
          children: [
            FutureBuilder(
              future: selectdata(),
                builder: ( BuildContext context ,AsyncSnapshot<List<Map>> snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
                      physics: NeverScrollableScrollPhysics(),// عشان list داخل list
                        shrinkWrap: true,
                        itemBuilder: (context,i){
                        return Card(child: ListTile(
                          title: Text("${snapshot.data![i]['title']}"),
                          subtitle: Text("${snapshot.data![i]['note']}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(onPressed: () async {
                                int response = await sqlDb.deletedata
                                  ("DELETE  FROM notes WHERE id = ${snapshot.data![i]['id']}");
                                if(response > 0){
                                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>home()));
                                }
                              }, icon: Icon(Icons.delete,color: Colors.red,)),
                              IconButton(onPressed: () async {
                                int response = await sqlDb.deletedata
                                  ("DELETE  FROM notes WHERE id = ${snapshot.data![i]['id']}");
                                if(response > 0){
                                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>editenote(
                                    color: snapshot.data![i]['color'],
                                    id: snapshot.data![i]['id:'],
                                    note: snapshot.data![i]['note'],
                                    title: snapshot.data![i]['title'],
                                  )));
                                }
                              }, icon: Icon(Icons.edit,color: Colors.green,)),
                            ],
                          )
                        ));


                    });
                  }
                  return Center(child: CircularProgressIndicator(),);
                }
                )
    


                  ],
        ),
      ),


    );
  }
}
