import 'package:flutter/widgets.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary({super.key, required this.summaryData});

  final List<Map<String, Object>> summaryData;
  @override
  Widget build(context) {
    return Column(
      children:
          summaryData.map((data) {
            return Row(
              children: [
                Text(((data['question_index'] as int) + 1).toString(),
                style: const TextStyle(
                          fontSize: 12,
                          color: Color.fromARGB(
                            255,
                            200,
                            0,
                            0,
                          ),
                        ),),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        (data['question'] as String),
                        style: const TextStyle(
                          fontSize: 14, // smaller font
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        (data['user_answer'] as String),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color.fromARGB(
                            255,
                            200,
                            0,
                            0,
                          ), // red for wrong answer
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        (data['correct_answer'] as String),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color.fromARGB(
                            255,
                            0,
                            150,
                            0,
                          ), // green for correct answer
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
    );
  }
}
