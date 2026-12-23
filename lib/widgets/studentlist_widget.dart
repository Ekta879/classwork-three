import 'package:classwork_three/models/student_model.dart';
import 'package:classwork_three/utils/alert_dialouge.dart';
import 'package:material_ui/material_ui.dart';

class StudentListWidget extends StatelessWidget {
  const StudentListWidget({
    super.key,
    required this.lstStudents,
    required this.onDelete,
  });

  final List<Student> lstStudents;
  final Function(Student) onDelete;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return Divider(thickness: 5, color: Colors.green[100]);
        },
        itemCount: lstStudents.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.abc_outlined),
            title: Text(
              '${lstStudents[index].fname} ${lstStudents[index].lname}',
            ),
            subtitle: Text(lstStudents[index].city),
            trailing: IconButton(
              onPressed: () {
                showAlertDialog(context, lstStudents[index], lstStudents, () {
                  onDelete(lstStudents[index]);
                });
              },
              icon: const Icon(Icons.delete),
            ),
          );
        },
      ),
    );
  }
}
