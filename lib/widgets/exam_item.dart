import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_details_screen.dart';

class ExamItem extends StatelessWidget {
  final Exam exam;

  const ExamItem({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    bool isPast = exam.date.isBefore(DateTime.now());
    Color mainColor = isPast ? Colors.red.shade300 : Colors.teal;

    String month = exam.date.month.toString().padLeft(2, '0');
    String hour = exam.date.hour.toString().padLeft(2, '0');
    String minute = exam.date.minute.toString().padLeft(2, '0');

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ExamDetailsScreen(exam: exam)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: mainColor,
                child: Text(
                  '${exam.date.day}.$month',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subjectName,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: mainColor),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.event, size: 16, color: Colors.grey),
                        Text(' ${exam.date.day}.$month.${exam.date.year}'),
                        const SizedBox(width: 12),
                        const Icon(Icons.schedule, size: 16, color: Colors.grey),
                        Text(' $hour:$minute'),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: Colors.grey),
                        Expanded(child: Text(' ${exam.rooms.join(', ')}')),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(isPast ? Icons.check_circle : Icons.arrow_forward_ios, color: mainColor),
            ],
          ),
        ),
      ),
    );
  }
}
