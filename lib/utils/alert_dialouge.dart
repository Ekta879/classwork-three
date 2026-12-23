import 'package:classwork_three/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

void showAlertDialog(
  BuildContext context,
  Student student,
  List<Student> lstStudents,
  VoidCallback onDelete,
) {
  AlertDialog alert = AlertDialog(
    title: const Text("Delete?"),
    content: Text("Are you sure you want to delete ${student.fname}?"),
    actions: [
      TextButton(
        child: const Text("No"),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      TextButton(
        child: const Text("Yes"),
        onPressed: () {
          onDelete();
          Navigator.pop(context);
        },
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
