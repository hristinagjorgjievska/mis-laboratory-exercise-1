import 'package:material_ui/material_ui.dart';
import '../models/Exam.dart';
import 'info_row.dart';
import '../screens/details.dart';

class ExamCard extends StatelessWidget{
  final Exam exam;

  const ExamCard({
    super.key,
    required this.exam
  });

  @override
  Widget build(BuildContext context){
    return Card(
      color: exam.isFinished ? Colors.blueGrey.shade100 : Colors.teal.shade100,
      child: ListTile(
        title: Text(exam.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          children: [
            InfoRow(iconData: Icons.calendar_month, text: exam.date),
            InfoRow(iconData: Icons.access_time, text: exam.time),
            InfoRow(iconData: Icons.meeting_room, text: exam.rooms.join(", ")),
          ],
        ),
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(exam: exam)));
        }
      ),
    );
  }
}