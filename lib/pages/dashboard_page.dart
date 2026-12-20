import 'package:classwork3/bottom_pages/area_of_circle_page.dart';
import 'package:classwork3/bottom_pages/arithmetic_page.dart';
import 'package:classwork3/bottom_pages/home_page.dart';
import 'package:classwork3/bottom_pages/simple_interest_page.dart';
import 'package:classwork3/bottom_pages/student_details_page.dart';
import 'package:classwork3/models/students.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  
  List<Student> lstStudents = [];

  void addStudent(Student student) {
    setState(() {
      lstStudents.add(student);
    });
  }

  Future<void> deleteStudent(int index) async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Student"),
        content: const Text("Are you sure you want to delete this student?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        lstStudents.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {


    
    List<Widget> lstBottomScreen = [
      HomePage(lstStudents: lstStudents, onDelete: deleteStudent),


      const AreaOfCirclePage(),
      const SimpleInterestPage(),
      StudentDetailsPage(
        lstStudents: lstStudents,
        onAdd: addStudent,
        onDelete: deleteStudent,
      ),
      const ArithmeticPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
      ),
      body: lstBottomScreen[_selectedIndex],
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
