import 'package:classwork3/models/students.dart';
import 'package:material_ui/material_ui.dart';

class StudentListView extends StatelessWidget {
  const StudentListView({
    super.key,
    required this.lstStudents,
    required this.onDelete,
  });

  final List<Student> lstStudents;

  // Called with the index of the student when delete button is pressed
  final Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => const Divider(),
      itemCount: lstStudents.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.person),
          title: Text(
            '${lstStudents[index].fname} ${lstStudents[index].lname}',
          ),
          subtitle: Text(lstStudents[index].city),
          trailing: IconButton(
            onPressed: () => onDelete(index),
            icon: const Icon(Icons.delete, color: Colors.red),
          ),
        );
      },
    );
  }
}
