import 'package:flutter/material.dart';

class SingleTodo extends StatelessWidget {
  final String todo;
  final String id;

  var delfunction;
  var editFunction;

  SingleTodo({
    super.key,
    required this.todo,
    required this.id, required this.delfunction, required this.editFunction,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Card(
        child: Row(
          children: [
            const Padding(padding: EdgeInsets.all(20)),
            Text(todo),
            const Spacer(),
            IconButton(
              onPressed: () {
                editFunction(id);
              },
              icon: const Icon(Icons.edit),
              color: Colors.green,
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              color: Colors.red,
              onPressed: (){
                delfunction (id);
              }, //
            ),
          ],
        ),
      ),
    );
  }
}


