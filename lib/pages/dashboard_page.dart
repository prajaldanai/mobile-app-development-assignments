import 'package:classwork3/models/students.dart';
import 'package:classwork3/pages/area_of_circle_page.dart';
import 'package:classwork3/pages/arithmetic_page.dart';
import 'package:classwork3/pages/home_page.dart';
import 'package:classwork3/pages/simple_interest_page.dart';
import 'package:classwork3/pages/student_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  // Shared student list used by Home and Students page
  List<Student> lstStudents = [];

  // Add student (called from Students page)
  void addStudent(Student student) {
    setState(() {
      lstStudents.add(student);
    });
  }

  // Ask before deleting the student (called from Home page)
  void deleteStudent(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Student"),
        content: const Text("Are you sure you want to delete this student?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                lstStudents.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // List is inside build so Home page gets the latest students
    List<Widget> lstBottomScreen = [
      HomePage(lstStudents: lstStudents, onDelete: deleteStudent),
      const AreaOfCirclePage(),
      const SimpleInterestPage(),
      StudentPage(onAdd: addStudent),
      const ArithmeticPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
      ),
      // IndexedStack keeps every page alive, so typed values are not lost
      body: IndexedStack(
        sizing: StackFit.expand,
        index: _selectedIndex,
        children: lstBottomScreen,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: "Circle",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: "Interest",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Students",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Arithmetic",
          ),
        ],
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
