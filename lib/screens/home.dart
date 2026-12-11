import 'package:lab1_exam_schedule/data/exams.dart';
import 'package:material_ui/material_ui.dart';
import '../models/Exam.dart';
import '../widgets/exam_card.dart';

class HomePage extends StatelessWidget{

  const HomePage({
    super.key
  });

  @override
  Widget build(BuildContext context){
    exams.sort((a, b) => a.dateAndTime.compareTo(b.dateAndTime));

    return Scaffold(
      appBar: AppBar(title: const Text('Распоред на испити - 233215'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
          itemCount: exams.length,
          itemBuilder: (context, index) => ExamCard(exam: exams[index])
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.teal.shade50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Вкупно испити'),
            const SizedBox(width: 12),
            Badge(
              backgroundColor: Colors.teal,
              label: Text('${exams.length}'),
              child: const Icon(Icons.school, size: 32),
            ),
          ],
        ),
      ),
    );
  }
}