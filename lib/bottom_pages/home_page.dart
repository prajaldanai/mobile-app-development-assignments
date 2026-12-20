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

  final Future<void> Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    if (lstStudents.isEmpty) {
      return const SizedBox();
    }

    return SingleChildScrollView(
      child: StudentListView(
        lstStudents: lstStudents,
        onDelete: onDelete,
      ),
    );
  }
}
