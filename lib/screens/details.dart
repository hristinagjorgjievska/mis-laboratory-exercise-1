import 'package:material_ui/material_ui.dart';
import '../models/Exam.dart';
import '../widgets/info_row.dart';

class DetailsPage extends StatelessWidget{

  final Exam exam;

  const DetailsPage({
    super.key,
    required this.exam
  });

  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Детали за испитот: ${exam.name}'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(exam.name, style: const TextStyle(fontSize: 24)),
              InfoRow(iconData: Icons.calendar_month, text: 'Датум на испит: ${exam.date}'),
              InfoRow(iconData: Icons.access_time, text: 'Време: ${exam.time}'),
              InfoRow(iconData: Icons.meeting_room, text: 'Лаборатории: ${exam.rooms.join(", ")}'),
              InfoRow(iconData: Icons.hourglass_bottom, text: exam.isFinished ? 'Испитот е завршен' : 'Испитот е за ${exam.timeLeft}'),
            ],
          )
      )
    );
  }
}