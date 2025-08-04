import 'package:crud_api/screens/add_page.dart';
import 'package:crud_api/services/too_service.dart';
import 'package:crud_api/widget/todo_card.dart';
import 'package:flutter/material.dart';
import '../utils/snackbar_helper.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  bool isLoading = true;
  List items = [];

  @override
  void initState() {
    super.initState();
    fetchTodo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo List')),
      body: Visibility(
        visible: isLoading,
        child: Center(child: CircularProgressIndicator()),
        replacement: RefreshIndicator(
          onRefresh: fetchTodo,
          child: Visibility(
            visible: items.isNotEmpty,
            replacement: Center(child: Text('No Todo Item', style: Theme.of(context).textTheme.headlineMedium ,)),
            child: ListView.builder(
              itemCount: items.length,
              padding: EdgeInsets.all(8),
              itemBuilder: (context, index) {
                final item = items[index] as Map;
                return TodoCard(
                  index: index,
                  deleteById: deleteById,
                  navigateEdit: navigateToEditPage,
                  item: item,
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: navigateToAddPage,
        label: Text('Add'),
      ),
    );
  }

  Future<void> navigateToAddPage() async {
    final route = MaterialPageRoute(builder: (context) => AddPage());
    final result = await Navigator.push(context, route);
    if (result == true) {
      setState(() {
        isLoading = true;
      });
      await fetchTodo();
    }
  }



  Future<void> navigateToEditPage(Map item) async {
    final route = MaterialPageRoute(builder: (context) => AddPage(todo: item));
    final result = await Navigator.push(context, route);
    if (result == true) {
      setState(() {
        isLoading = true;
      });
      await fetchTodo();
    }
  }


  Future<void> deleteById(int id) async {
    final isSuccess = await TodoService.deleteById(id);
    if (isSuccess) {
      setState(() {
        items.removeWhere((element) => element['id'] == id);
      });
    } else {
      showErrorMessage(context, message: 'Deletion failed');
    }
  }

  Future<void> fetchTodo() async {
    final response = await TodoService.fetchTodos();
    if (response != null) {
      setState(() {
        items = response;
      });
    } else {
      showErrorMessage(context, message : 'Something went wrong');
    }
      setState(() {
        isLoading = false;
      });
  }

}
