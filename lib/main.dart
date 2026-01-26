import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizPage(),
    );
  }
}

enum QuizStage { start, quiz, end }

class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  QuizStage stage = QuizStage.start;

  int currentQuestion = 0;
  int score = 0;
  bool answered = false;

  final List<Map<String, dynamic>> questions = [
    {
      "question":
          "Which mobile app feature would help NCF Cafeteria in Naga City the most?",
      "options": [
        "Online food pre-ordering",
        "Digital queue number system",
        "Loyalty points tracker",
        "Customer feedback form",
      ],
      "answerIndex": 1,
    }
  ];

  void startQuiz() {
    setState(() {
      stage = QuizStage.quiz;
      currentQuestion = 0;
      score = 0;
      answered = false;
    });
  }

  void selectAnswer(int index) {
    if (answered) return;

    setState(() {
      answered = true;
      if (index == questions[currentQuestion]["answerIndex"]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
        answered = false;
      } else {
        stage = QuizStage.end;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      stage = QuizStage.start;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Quiz App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    switch (stage) {
      case QuizStage.start:
        return _buildStartView();
      case QuizStage.quiz:
        return _buildQuizView();
      case QuizStage.end:
        return _buildEndView();
    }
  }

  Widget _buildStartView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Welcome to the Quiz",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: startQuiz,
            child: const Text("Start Quiz"),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizView() {
    final question = questions[currentQuestion];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question["question"],
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        ...List.generate(question["options"].length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ElevatedButton(
              onPressed: answered ? null : () => selectAnswer(index),
              child: Text(question["options"][index]),
            ),
          );
        }),
        if (answered)
          Center(
            child: ElevatedButton(
              onPressed: nextQuestion,
              child: const Text("Next"),
            ),
          ),
      ],
    );
  }

  Widget _buildEndView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Your Score: $score / ${questions.length}",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: restartQuiz,
            child: const Text("Restart"),
          ),
        ],
      ),
    );
  }
}
