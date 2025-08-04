import 'dart:convert';

import 'package:crud_api/services/too_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../utils/snackbar_helper.dart';

class AddPage extends StatefulWidget {
  final Map? todo;

  const AddPage({super.key, this.todo});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  bool isEdit = false;

  @override
  void initState() {
    super.initState();
    final todo = widget.todo;
    if(todo != null){
      isEdit = true;
      final title = todo['sarlavha'];
      final description = todo['izoh'];
      titleController.text = title;
      descriptionController.text = description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Text(isEdit ? 'Edit Todo' : 'Add ToDo'),
      )),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          TextField(
            controller: titleController,
            decoration: InputDecoration(hintText: 'Title'),
            maxLines: null, // bu cheksiz qatorga ruxsat beradi
            keyboardType: TextInputType.multiline,
          ),

          SizedBox(height: 20),
          TextField(
            controller: descriptionController,
            decoration: InputDecoration(hintText: 'Description'),
            maxLines: null,
            keyboardType: TextInputType.multiline,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed:isEdit? updateData : submitData,
            child: Text(isEdit ? 'Update' : 'Submit'),
          ),
        ],
      ),
    );
  }
  Future<void> updateData() async {
    final todo = widget.todo;
    if (todo == null) {
      print('You can not call update without todo data');
      return;
    }
    final id = todo['id'];
    final title = titleController.text;
    final description = descriptionController.text;

    final body = {
      "sarlavha": title,
      "izoh": description,
      "bajarildi": false,
    };

    final isSuccess = await TodoService.updateTodo(id, body);

    if (isSuccess) {
      titleController.text = '';
      descriptionController.text = '';
      showSuccessMessage(context, message: 'Updation Success');
      Navigator.pop(context, true); // signal to trigger refresh
    } else {
      showErrorMessage(context, message: 'Updation failed');
    }
  }


  Future<void> submitData() async {
    final isSuccess = await TodoService.addTodo(body);
    if (isSuccess) {
      titleController.text = '';
      descriptionController.text = '';
      showSuccessMessage(context, message: 'Creation Success');
      Navigator.pop(context, true); // bu yerda qaytish signal beramiz
    } else {
      showErrorMessage(context, message: 'Creation failed');
    }
  }


  Map get body{
    final title = titleController.text;
    final description = descriptionController.text;
    return {"sarlavha": title, "izoh": description, "bajarildi": false};
  }
}
