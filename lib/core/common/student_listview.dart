import 'package:classwork3/models/students.dart';
import 'package:material_ui/material_ui.dart';

class StudentListView extends StatelessWidget {
  const StudentListView({
    super.key,
    required this.lstStudents,
    required this.onDelete,
  });

  final List<Student> lstStudents;

  final Future<void> Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      // The page around it scrolls, so the list only takes the space it needs
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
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
