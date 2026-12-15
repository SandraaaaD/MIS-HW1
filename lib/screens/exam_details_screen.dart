import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({super.key, required this.exam});

  String getTimeLeft() {
    Duration diff = exam.date.difference(DateTime.now());
    if (diff.isNegative) {
      return 'Испитот е поминат';
    }
    return '${diff.inDays} дена, ${diff.inHours % 24} часа';
  }

  @override
  Widget build(BuildContext context) {
    bool isPast = exam.date.isBefore(DateTime.now());
    String month = exam.date.month.toString().padLeft(2, '0');
    String hour = exam.date.hour.toString().padLeft(2, '0');
    String minute = exam.date.minute.toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: Colors.teal[50],
      appBar: AppBar(
        title: const Text('Детали'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Icon(Icons.menu_book, size: 70, color: isPast ? Colors.red.shade300 : Colors.teal),
          const SizedBox(height: 10),
          Text(
            exam.subjectName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event, color: Colors.teal),
              title: const Text('Датум'),
              subtitle: Text('${exam.date.day}.$month.${exam.date.year}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.schedule, color: Colors.teal),
              title: const Text('Време'),
              subtitle: Text('$hour:$minute'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.teal),
              title: const Text('Простории'),
              subtitle: Text(exam.rooms.join(', ')),
            ),
          ),
          Card(
            color: isPast ? Colors.red[50] : Colors.orange[50],
            child: ListTile(
              leading: const Icon(Icons.hourglass_bottom, color: Colors.orange),
              title: const Text('Преостанато време'),
              subtitle: Text(
                getTimeLeft(),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
