import 'package:classwork_three/models/student_model.dart';
import 'package:classwork_three/widgets/studentlist_widget.dart';
import 'package:material_ui/material_ui.dart';

class ListViewPage extends StatefulWidget {
  const ListViewPage({super.key});

  @override
  State<ListViewPage> createState() => ListViewState();
}

class ListViewState extends State<ListViewPage> {
  final _formKey = GlobalKey<FormState>();
  final gap = const SizedBox(height: 8);
  final List<DropdownMenuItem<String>> items = [
    const DropdownMenuItem(value: 'kathmandu', child: Text("Kathmandu")),
    const DropdownMenuItem(value: 'pokhara', child: Text("Pokhara")),
    const DropdownMenuItem(value: "chitwan", child: Text("Chitwan")),
  ];
  List<Student> lstStudents = [];
  String? selectedCity;
  //controllers
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  void deleteStudent(Student student) {
    setState(() {
      lstStudents.remove(student);
    });
  }

  final _gap = SizedBox(height: 8);
  @override
  // void initState(){
  //   super.initState();
  // }
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            "Student Details",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _fnameController,
                  decoration: const InputDecoration(
                    labelText: "Enter Fname",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? "Please enter a first name"
                      : null,
                ),
                _gap,
                TextFormField(
                  controller: _lnameController,
                  decoration: const InputDecoration(
                    labelText: "Enter Lname",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? "Please enter a last name"
                      : null,
                ),
                _gap,
                DropdownButtonFormField<String>(
                  items: items,
                  onChanged: (value) {
                    setState(() {
                      selectedCity = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? "Please select a city" : null,
                  decoration: const InputDecoration(
                    labelText: "Select City",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          gap,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (!_formKey.currentState!.validate()) return;
                Student student = Student(
                  fname: _fnameController.text.trim(),
                  lname: _lnameController.text.trim(),
                  city: selectedCity!,
                );
                setState(() {
                  lstStudents.add(student);
                  _fnameController.clear();
                  _lnameController.clear();
                  selectedCity = null;
                });
                _formKey.currentState!.reset();
              },
              child: const Text("Add Student"),
            ),
          ),
          gap,
          lstStudents.isEmpty
              ? const Text("NO DATA")
              : StudentListWidget(
                  lstStudents: lstStudents,
                  onDelete: deleteStudent,
                ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }
}
