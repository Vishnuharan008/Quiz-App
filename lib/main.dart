import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF536DFE),
        ),
      ),
      home: const QuizHomePage(),
    );
  }
}

class Question {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;

  const Question({
    required this.question,
    required this.options,
    required this.answer,
    required this.explanation,
  });
}

const List<Question> questions = [
  Question(
    question: 'Which language is used to develop Flutter applications?',
    options: ['Python', 'Dart', 'Java', 'C++'],
    answer: 1,
    explanation: 'Flutter uses the Dart programming language.',
  ),
  Question(
    question: 'Which company developed Flutter?',
    options: ['Microsoft', 'Apple', 'Google', 'Amazon'],
    answer: 2,
    explanation: 'Flutter was developed by Google.',
  ),
  Question(
    question: 'What does CPU stand for?',
    options: [
      'Central Processing Unit',
      'Computer Personal Unit',
      'Central Program Utility',
      'Control Processing User'
    ],
    answer: 0,
    explanation: 'CPU stands for Central Processing Unit.',
  ),
  Question(
    question: 'Which of these is an operating system?',
    options: ['HTML', 'Windows', 'CSS', 'Flutter'],
    answer: 1,
    explanation: 'Windows is an operating system.',
  ),
  Question(
    question: 'Which symbol is used to end a statement in Dart?',
    options: [':', '.', ';', ','],
    answer: 2,
    explanation: 'A semicolon ends most Dart statements.',
  ),
  Question(
    question: 'What does HTML stand for?',
    options: [
      'Hyper Text Markup Language',
      'High Tech Modern Language',
      'Hyper Transfer Main Link',
      'Home Tool Markup Language'
    ],
    answer: 0,
    explanation: 'HTML stands for Hyper Text Markup Language.',
  ),
  Question(
    question: 'Which data type stores true or false?',
    options: ['String', 'int', 'double', 'bool'],
    answer: 3,
    explanation: 'The bool data type stores true or false values.',
  ),
  Question(
    question: 'Which widget is used for a scrollable list in Flutter?',
    options: ['Container', 'ListView', 'Text', 'Icon'],
    answer: 1,
    explanation: 'ListView displays a scrollable list of widgets.',
  ),
  Question(
    question: 'Which keyword creates a constant in Dart?',
    options: ['var', 'final', 'const', 'static'],
    answer: 2,
    explanation: 'The const keyword creates a compile-time constant.',
  ),
  Question(
    question: 'Which Git command uploads local commits to GitHub?',
    options: ['git add', 'git push', 'git init', 'git status'],
    answer: 1,
    explanation: 'git push uploads committed changes to a remote repository.',
  ),
];

class QuizHomePage extends StatefulWidget {
  const QuizHomePage({super.key});

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;
  bool quizFinished = false;

  void selectAnswer(int index) {
    if (selectedAnswer != null) return;

    setState(() {
      selectedAnswer = index;

      if (index == questions[currentQuestion].answer) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
        selectedAnswer = null;
      } else {
        quizFinished = true;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FB),
      appBar: AppBar(
        title: const Text(
          'Quiz Challenge',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF4F5FB),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: quizFinished
                ? buildResults()
                : buildQuestion(),
          ),
        ),
      ),
    );
  }

  Widget buildQuestion() {
    final question = questions[currentQuestion];
    final answered = selectedAnswer != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF536DFE), Color(0xFF7C4DFF)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TEST YOUR KNOWLEDGE',
                style: TextStyle(
                  color: Colors.white70,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Question ${currentQuestion + 1} of ${questions.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (currentQuestion + 1) / questions.length,
                  minHeight: 9,
                  backgroundColor: Colors.white30,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Score: $score / ${questions.length}',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Text(
          question.question,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 22),
        ...List.generate(question.options.length, (index) {
          final isCorrect = index == question.answer;
          final isSelected = index == selectedAnswer;

          Color borderColor = Colors.grey.shade300;
          Color backgroundColor = Colors.white;
          Color textColor = Colors.black87;

          if (answered && isCorrect) {
            borderColor = Colors.green;
            backgroundColor = Colors.green.shade50;
            textColor = Colors.green.shade900;
          } else if (isSelected && !isCorrect) {
            borderColor = Colors.red;
            backgroundColor = Colors.red.shade50;
            textColor = Colors.red.shade900;
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 13),
            child: Material(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(15),
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                onTap: answered ? null : () => selectAnswer(index),
                child: Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: borderColor,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: borderColor,
                        child: Text(
                          String.fromCharCode(65 + index),
                          style: TextStyle(
                            color: answered && (isCorrect || isSelected)
                                ? Colors.white
                                : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          question.options[index],
                          style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      if (answered && isCorrect)
                        const Icon(Icons.check_circle, color: Colors.green),
                      if (isSelected && !isCorrect)
                        const Icon(Icons.cancel, color: Colors.red),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: selectedAnswer == question.answer
                  ? Colors.green.shade50
                  : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedAnswer == question.answer
                      ? 'Correct Answer!'
                      : 'Incorrect Answer!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: selectedAnswer == question.answer
                        ? Colors.green.shade800
                        : Colors.deepOrange.shade800,
                  ),
                ),
                const SizedBox(height: 7),
                Text(question.explanation),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF536DFE),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                currentQuestion == questions.length - 1
                    ? 'View Results'
                    : 'Next Question',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget buildResults() {
    final percentage = (score / questions.length * 100).round();

    String message;
    IconData resultIcon;

    if (score >= 8) {
      message = 'Excellent work! You did amazing.';
      resultIcon = Icons.emoji_events;
    } else if (score >= 5) {
      message = 'Good job! Keep learning and improving.';
      resultIcon = Icons.thumb_up;
    } else {
      message = 'Keep practicing. You can do better!';
      resultIcon = Icons.school;
    }

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'QUIZ COMPLETED',
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 25),
          CircleAvatar(
            radius: 48,
            backgroundColor: const Color(0xFFEEF0FF),
            child: Icon(
              resultIcon,
              color: const Color(0xFF536DFE),
              size: 52,
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Your Results',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$score / ${questions.length}',
            style: const TextStyle(
              fontSize: 48,
              color: Color(0xFF536DFE),
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '$percentage% Score',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              Expanded(
                child: resultCard(
                  'Correct',
                  '$score',
                  Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: resultCard(
                  'Incorrect',
                  '${questions.length - score}',
                  Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: restartQuiz,
              icon: const Icon(Icons.refresh),
              label: const Text(
                'Restart Quiz',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF536DFE),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Back'),
          ),
        ],
      ),
    );
  }

  Widget resultCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
