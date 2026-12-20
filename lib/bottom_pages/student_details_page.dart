import 'package:classwork3/core/common/student_listview.dart';
import 'package:classwork3/models/students.dart';
import 'package:classwork3/pages/output_page.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_dropdown_widget.dart';
import 'package:classwork3/widgets/my_textfromfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({
    super.key,
    required this.lstStudents,
    required this.onAdd,
    required this.onDelete,
  });

  final List<Student> lstStudents;

  final Function(Student student) onAdd;

  final Future<void> Function(int index) onDelete;

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();

  String? _selectedCity;

  final List<String> _cities = ["Chitwan", "Kathmandu", "Pokhara"];

  // Add student to the list
  void addStudent() {
    if (!_formKey.currentState!.validate()) return;

    Student student = Student(
      fname: _fnameController.text.trim(),
      lname: _lnameController.text.trim(),
      city: _selectedCity!,
    );

    widget.onAdd(student);

    _formKey.currentState!.reset();
    _selectedCity = null;
  }

  void viewStudents() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OutputPage(
          lstStudents: widget.lstStudents,
          onDelete: widget.onDelete,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No Scaffold here because the dashboard already has AppBar
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyTextFormFieldWidget(
                controller: _fnameController,
                labelText: 'First Name',
                errorText: 'Please enter first name',
                keyboardType: TextInputType.text,
                prefixIcon: Icons.person,
              ),
              const SizedBox(height: 20),
              MyTextFormFieldWidget(
                controller: _lnameController,
                labelText: 'Last Name',
                errorText: 'Please enter last name',
                keyboardType: TextInputType.text,
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 20),
              MyDropdownWidget(
                items: _cities,
                labelText: 'City',
                errorText: 'Please select a city',
                prefixIcon: Icons.location_city,
                onChanged: (value) {
                  _selectedCity = value;
                },
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: MyButtonWidget(
                      text: 'Add Student',
                      icon: Icons.add,
                      onPressed: addStudent,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: MyButtonWidget(
                      text: 'View Students',
                      icon: Icons.visibility,
                      backgroundColor: Colors.orange,
                      onPressed: viewStudents,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              // Display student details in listview
              widget.lstStudents.isEmpty
                  ? Text(
                      "No Data",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.grey.shade400,
                      ),
                    )
                  : StudentListView(
                      lstStudents: widget.lstStudents,
                      onDelete: widget.onDelete,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
