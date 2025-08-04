import 'package:flutter/material.dart';
class TodoCard extends StatelessWidget {
  final int index;
  final Map item;
  final Function(Map) navigateEdit;
  final Function(int) deleteById;
  const TodoCard({super.key, required this.index, required this.item, required this.navigateEdit, required this.deleteById});

  @override
  Widget build(BuildContext context) {
    final id = item['id'];
    return Card(
      color: Theme.of(context).brightness == Brightness.dark
          ? Colors.indigoAccent
          : Colors.cyan,//colors dark and light modes
      child: ListTile(
        leading: CircleAvatar(child: Text('${index + 1}')),
        title: Text(item['sarlavha']), //apidan qarab yoziladi
        subtitle: Text(item['izoh']), //agiga qarab yoziladi
        trailing: PopupMenuButton(
          onSelected: (value) {
            if (value == 'edit') {
              //Open the edit page
              navigateEdit(item);
            } else if (value == 'delete') {
              //Delete and remove the item
              deleteById(id);
            }
          },
          itemBuilder: (context) {
            return [
              PopupMenuItem(child: Text('Edit'), value: 'edit'),
              PopupMenuItem(child: Text('Delete'), value: 'delete'),
            ];
          },
        ),
      ),
    );
  }
}
