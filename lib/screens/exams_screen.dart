import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_item.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Exam> exams = [
      Exam(subjectName: 'Структурно програмирање', date: DateTime(2027, 1, 22, 10, 0), rooms: ['Лаб 2']),
      Exam(subjectName: 'Калкулус', date: DateTime(2026, 12, 3, 9, 0), rooms: ['Амфитеатар', '315']),
      Exam(subjectName: 'Компјутерска графика', date: DateTime(2027, 1, 14, 13, 0), rooms: ['Лаб 138']),
      Exam(subjectName: 'Електронска и мобилна трговија', date: DateTime(2027, 1, 27, 12, 0), rooms: ['Б2.2']),
      Exam(subjectName: 'Веројатност и статистика', date: DateTime(2026, 11, 25, 8, 30), rooms: ['223', '225']),
      Exam(subjectName: 'Компјутерски архитектури', date: DateTime(2027, 2, 1, 9, 0), rooms: ['Лаб 13', 'Лаб 12']),
      Exam(subjectName: 'Дизајн на интеракција човек-компјутер', date: DateTime(2026, 12, 16, 14, 0), rooms: ['Лаб 215']),
      Exam(subjectName: 'Напредно програмирање', date: DateTime(2027, 1, 19, 11, 0), rooms: ['Лаб 200АБ', 'Лаб 200В']),
      Exam(subjectName: 'Менаџмент информациски системи', date: DateTime(2026, 12, 8, 15, 0), rooms: ['Б1']),
      Exam(subjectName: 'Машинско учење', date: DateTime(2027, 2, 4, 10, 0), rooms: ['Лаб 117']),
      Exam(subjectName: 'Мрежна безбедност', date: DateTime(2027, 1, 12, 9, 30), rooms: ['Лаб 3']),
    ];

    exams.sort((a, b) => a.date.compareTo(b.date));

    return Scaffold(
      backgroundColor: Colors.teal[50],
      appBar: AppBar(
        title: const Text('Распоред за испити - 231072'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamItem(exam: exams[index]);
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Вкупно испити ', style: TextStyle(fontSize: 18)),
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.orange,
                child: Text(
                  '${exams.length}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
