import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:todolist3/single_todo.dart';

class HomeTodo extends StatefulWidget {
  HomeTodo({super.key});
  @override
  State<HomeTodo> createState() => _HomeTodoState();
}
class _HomeTodoState extends State<HomeTodo> {
  final _textField= TextEditingController();
  final todoUpdate= TextEditingController();

  Future <void> _addTodo () async {
      if( _textField.text.isEmpty){
        return;
      }
      final collocrion =FirebaseFirestore.instance.collection("todo");
       await collocrion. add({
        "title":_textField.text
    });
    _textField.text ='';
    Navigator.of(context).pop();
  }
      Future<void> deleteTodo(String id) async{
      try{
         final collocrion = FirebaseFirestore.instance.collection("todo").doc(id);
         await collocrion.delete();
      }
     catch (e){
     print(e);
    }
  }
  Future<void>upadated(String id) async{
    String  updateText = todoUpdate.text;
    try {
      DocumentReference documentReference = FirebaseFirestore.instance
          .collection("todo").doc(id);
      FirebaseFirestore.instance.runTransaction((Transaction) async {
        await Transaction.get(documentReference);
        Transaction.update(documentReference, {
          'title': updateText,
        });
      });
      Navigator.of(context).pop();
      todoUpdate.text='';
    }
    catch(e){
    }
  }
  Future<void> editButton (String id) async{
    final collocrion = FirebaseFirestore.instance.collection("todo").doc(id);
    await collocrion.get().then((value){
      todoUpdate.text=value.data()?['title'];
    });
    showDialog(
        context: context,
        builder: (context)
        {
          return AlertDialog(
            content:TextField(
              controller: todoUpdate,
              decoration: InputDecoration(
                hintText: "Update Todo",
              ),
            ),
            title: Text("UpdateTodo"),
            actions: [
              ElevatedButton(
                onPressed: ()=> Navigator.pop(context),
                child:Text("Cancel"),
              ),
              ElevatedButton(onPressed: (){
                upadated(id);
              },
                  child:Text("Update")),
            ],
          );
        }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ToDo App"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("todo").snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: Text("No data"),
            );
          }
          return ListView(
            children: snapshot.data!.docs.map((todoData) {
              return SingleTodo(
                todo: todoData['title'],
               id: todoData.id,
                delfunction:deleteTodo,
                editFunction: editButton,
              );
            }).toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          showDialog(
              context: context,
               builder: (context)
            {
            return AlertDialog(
              content:TextField(
                controller: _textField,
                decoration: InputDecoration(
                  hintText: "enter Todo",
                ),
              ),
              title: Text("Test Todo"),
              actions: [
                ElevatedButton(
                  onPressed: ()=> Navigator.pop(context),
                  child:Text("Cancel"),
                ),
                ElevatedButton(onPressed: (){
                  _addTodo();
                },
                    child:Text("add")),
              ],
            );
           }

          );
        },
        backgroundColor: Colors.green,
        child: Icon(Icons.add),),
    );
  }
}

