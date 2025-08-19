import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary({super.key, required this.summaryData});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.4,
      width: double.infinity,
      child: ListView.builder(
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor:
                  summaryData[index]['user_answer'] as String ==
                      summaryData[index]['correct_answer'] as String
                  ? Colors.blue.shade300
                  : Colors.red.shade300,
              child: Text(
                '${(summaryData[index]['question_index'] as int) + 1}',
              ),
            ),
            title: Text(
              summaryData[index]['question'] as String,
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  summaryData[index]['user_answer'] as String,
                  style: TextStyle(color: Colors.purple.shade300),
                ),
                Text(
                  summaryData[index]['correct_answer'] as String,
                  style: TextStyle(color: Colors.lightBlue.shade300),
                ),
              ],
            ),
          );
        },
        itemCount: summaryData.length,
      ),
    );
  }
}
