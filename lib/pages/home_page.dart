import 'package:classwork3/core/common/student_listview.dart';
import 'package:classwork3/models/students.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.lstStudents,
    required this.onDelete,
  });

  final List<Student> lstStudents;

  // Called with the index of the student when delete icon is pressed
  final Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    // Body stays empty until a student is added
    if (lstStudents.isEmpty) {
      return const SizedBox();
    }

    return StudentListView(
      lstStudents: lstStudents,
      onDelete: onDelete,
    );
  }
}
