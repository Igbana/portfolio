import 'package:flutter/material.dart';

class ExamPage extends StatelessWidget {
  const ExamPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.7,
          height: MediaQuery.of(context).size.height * 0.7,
          padding: EdgeInsets.all(36),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Flexible(flex: 3, child: Center(child: Text("IGBANA AI"))),
              Flexible(
                flex: 2,
                child: ListView.separated(
                  itemCount: 4,
                  separatorBuilder: (context, index) => SizedBox(height: 24),
                  itemBuilder: (context, index) =>
                      AnswerWidget(text: "Answer $index", onTap: () {}),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnswerWidget extends StatelessWidget {
  const AnswerWidget({super.key, required this.text, required this.onTap});

  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 36, vertical: 24),
        child: Row(
          spacing: 24,
          children: [
            Icon(Icons.check_circle_outline_outlined, size: 28),
            Text(
              text,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
