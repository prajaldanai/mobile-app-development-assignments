import 'package:classwork3/core/common/student_listview.dart';
import 'package:classwork3/models/students.dart';
import 'package:material_ui/material_ui.dart';

class OutputPage extends StatefulWidget {
  // Properties
  final List<Student> lstStudents;
  final Future<void> Function(int index) onDelete;

  // Constructor
  const OutputPage({
    super.key,
    required this.lstStudents,
    required this.onDelete,
  });

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
  Future<void> deleteStudent(int index) async {
    await widget.onDelete(index);
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Output Page"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Student Information",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: widget.lstStudents.isEmpty
                  ? const Center(
                      child: Text(
                        'No Data',
                        style: TextStyle(fontSize: 24),
                      ),
                    )
                  : SingleChildScrollView(
                      child: StudentListView(
                        lstStudents: widget.lstStudents,
                        onDelete: deleteStudent,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
