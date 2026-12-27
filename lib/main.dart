
import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const FlashcardHome(),
    );
  }
}

class FlashcardHome extends StatefulWidget {
  const FlashcardHome({super.key});

  @override
  State<FlashcardHome> createState() => _FlashcardHomeState();
}

class _FlashcardHomeState extends State<FlashcardHome> {
  int currentIndex = 0;
  bool showAnswer = false;
  int score = 0;
  Set<int> answeredCards = {};
  Map<int, String> savedAnswers = {};
  String? selectedOption;
  bool answerChecked = false;
    @override
  void initState() {
    super.initState();
    _loadFlashcards();
  }

  
Future<void> _loadFlashcards() async {
  final prefs = await SharedPreferences.getInstance();
  final savedCards = prefs.getString('flashcards');

  if (!mounted) return;

  if (savedCards != null) {
    final List<dynamic> decodedCards = jsonDecode(savedCards);

    setState(() {
      flashcards = decodedCards
          .map((card) => Map<String, dynamic>.from(card))
          .toList();
    });
  } else {
    await _saveFlashcards();
  }
if (!mounted) return;

setState(() {
  currentIndex = 0;
  score = 0;
  answeredCards.clear();
  savedAnswers.clear();
  selectedOption = null;
  answerChecked = false;
  showAnswer = false;
});
}

  
Future<void> _saveFlashcards() async {
  final prefs = await SharedPreferences.getInstance();
  final result = await prefs.setString(
    'flashcards',
    jsonEncode(flashcards),
  );

  debugPrint('SAVE SUCCESS: $result');
}
Future<void> _saveQuizProgress() async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.setInt('score', score);
  await prefs.setInt('currentIndex', currentIndex);

  await prefs.setStringList(
    'answeredCards',
    answeredCards.map((e) => e.toString()).toList(),
  );

  await prefs.setString(
    'savedAnswers',
    jsonEncode(savedAnswers.map(
      (key, value) => MapEntry(key.toString(), value),
    )),
  );
}


  
 List<Map<String, dynamic>> flashcards = [
  {
    'question': 'What is Artificial Intelligence?',
    'options': [
      'A programming language',
      'Technology that enables machines to perform intelligent tasks',
      'A web browser',
      'An operating system',
    ],
    'answer': 'Technology that enables machines to perform intelligent tasks',
  },
  {
    'question': 'What is Python?',
    'options': [
      'A database',
      'A programming language',
      'An operating system',
      'A web browser',
    ],
    'answer': 'A programming language',
  },
  {
    'question': 'What is Flutter?',
    'options': [
      'A programming language',
      'A database',
      'A UI framework for building applications',
      'An operating system',
    ],
    'answer': 'A UI framework for building applications',
  },
];

  
  
Future<void> shuffleFlashcards() async {
  if (flashcards.isEmpty) {
    return;
  }

  setState(() {
    flashcards.shuffle(Random());
    currentIndex = 0;
    showAnswer = false;
    score = 0;
    answeredCards.clear();
    selectedOption = null;
    answerChecked = false;
    savedAnswers.clear();
  });

 await _saveFlashcards();
 await _saveQuizProgress();
}
void showAddFlashcardDialog() {
    final questionController = TextEditingController();
    final answerController = TextEditingController();
    final option2Controller = TextEditingController();
    final option3Controller = TextEditingController();
    final option4Controller = TextEditingController();
    String selectedCorrectOption = 'Option 1';

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
  backgroundColor: Colors.white,
  elevation: 8,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(24),
  ),
  title: const Text(
    'Add Flashcard',
    style: TextStyle(
      color: Colors.deepPurple,
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
  controller: questionController,
  maxLines: 2,
  decoration: InputDecoration(
    labelText: 'Enter Question',
    prefixIcon: const Icon(
      Icons.help_outline,
      color: Colors.deepPurple,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(
        color: Colors.deepPurple,
        width: 2,
      ),
    ),
  ),
),
              TextField(
  controller: answerController,
  decoration: InputDecoration(
    labelText: 'Option 1',
    prefixIcon: const Icon(
      Icons.looks_one,
      color: Colors.deepPurple,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(
        color: Colors.deepPurple,
        width: 2,
      ),
    ),
  ),
),TextField(
  controller: option2Controller,
  decoration: InputDecoration(
    labelText: 'Option 2',
    prefixIcon: const Icon(
      Icons.looks_two,
      color: Colors.deepPurple,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(
        color: Colors.deepPurple,
        width: 2,
      ),
    ),
  ),
),
              TextField(
  controller: option3Controller,
  decoration: InputDecoration(
    labelText: 'Option 3',
    prefixIcon: const Icon(
      Icons.looks_3,
      color: Colors.deepPurple,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(
        color: Colors.deepPurple,
        width: 2,
      ),
    ),
  ),
),
              TextField(
  controller: option4Controller,
  decoration: InputDecoration(
    labelText: 'Option 4',
    prefixIcon: const Icon(
      Icons.looks_4,
      color: Colors.deepPurple,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(
        color: Colors.deepPurple,
        width: 2,
      ),
    ),
  ),
),
              const SizedBox(height: 22),
              DropdownButtonFormField<String>(
                value: selectedCorrectOption,
                decoration: InputDecoration(
  labelText: 'Select Correct Answer',
  prefixIcon: const Icon(
    Icons.check_circle_outline,
    color: Colors.deepPurple,
  ),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: const BorderSide(
      color: Colors.deepPurple,
      width: 2,
    ),
  ),
),
                items: const [
                  DropdownMenuItem(
                    value: 'Option 1',
                    child: Text('Option 1'),
                  ),
                  DropdownMenuItem(
                    value: 'Option 2',
                    child: Text('Option 2'),
                  ),
                  DropdownMenuItem(
                    value: 'Option 3',
                    child: Text('Option 3'),
                  ),
                  DropdownMenuItem(
                    value: 'Option 4',
                    child: Text('Option 4'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    selectedCorrectOption = value;
                  }
                },
              ),
            ],
          ),
        ),
        actions: [
          OutlinedButton(
  style: OutlinedButton.styleFrom(
    foregroundColor: Colors.deepPurple,
    side: const BorderSide(
      color: Colors.deepPurple,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 12,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  onPressed: () => Navigator.pop(dialogContext),
  child: const Text('Cancel'),
),
         ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepPurple,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 12,
    ),
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  onPressed: () async {
              final question = questionController.text.trim();
              final option1 = answerController.text.trim();
              final option2 = option2Controller.text.trim();
              final option3 = option3Controller.text.trim();
              final option4 = option4Controller.text.trim();

              if (question.isEmpty ||
    option1.isEmpty ||
    option2.isEmpty ||
    option3.isEmpty ||
    option4.isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Please fill all fields!'),
      backgroundColor: Colors.red,
    ),
  );
  return;
}


if ([option1, option2, option3, option4].toSet().length != 4) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Options should be different!'),
      backgroundColor: Colors.red,
    ),
  );
  return;
}

final isDuplicateQuestion = flashcards.any(
  (card) =>
      card['question'].toString().trim().toLowerCase() ==
      question.toLowerCase(),
);

if (isDuplicateQuestion) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('This question already exists!'),
      backgroundColor: Colors.red,
    ),
  );
  return;
}


              final options = [
                option1,
                option2,
                option3,
                option4,
              ];

              final correctAnswer = options[
                int.parse(selectedCorrectOption.split(' ').last) - 1
              ];

              setState(() {
                flashcards.add({
                  'question': question,
                  'options': options,
                  'answer': correctAnswer,
                });
              });

              await _saveFlashcards();

              if (!mounted) return;

              setState(() {
                currentIndex = flashcards.length - 1;
                selectedOption = null;
                answerChecked = false;
                showAnswer = false;
              });

              Navigator.pop(dialogContext);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    if (flashcards.isEmpty) {
  return Scaffold(
    appBar: AppBar(
  title: const Text(
    'Flashcard Quiz',
    style: TextStyle(
      fontWeight: FontWeight.bold,
      letterSpacing: 0.5,
    ),
  ),
  centerTitle: true,
  backgroundColor: Colors.deepPurple,
  foregroundColor: Colors.white,
  elevation: 0,
),
    backgroundColor: const Color(0xFFF5F3FF),
body: Center(
  child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
  padding: const EdgeInsets.all(22),
  decoration: const BoxDecoration(
    color: Color(0xFFEDE7F6),
    shape: BoxShape.circle,
  ),
  child: const Icon(
    Icons.style_outlined,
    size: 65,
    color: Colors.deepPurple,
  ),
),
          const SizedBox(height: 16),
          const Text(
  'No Flashcards Yet!',
  textAlign: TextAlign.center,
  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Color(0xFF29204F),
  ),
),
         const SizedBox(height: 10),
const Padding(
  padding: EdgeInsets.symmetric(horizontal: 12),
  child: Text(
    'Add your first flashcard to start learning!',
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 15,
      color: Colors.black54,
    ),
  ),
),
const SizedBox(height: 24),
          ElevatedButton.icon(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepPurple,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 14,
    ),
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
  ),
  onPressed: showAddFlashcardDialog,
  icon: const Icon(Icons.add),
  label: const Text(
    'Add Flashcard',
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
  ),
),
        ],
      ),
     ),
    ),
  );
}
    final card = flashcards[currentIndex];
    final totalCards = flashcards.length;
    final completedCards = answeredCards.length;
    final progress = totalCards == 0
        ? 0.0
        : completedCards / totalCards;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        title: const Text('Flashcard Quiz'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.deepPurple.withValues(alpha: 0.08),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Card ${currentIndex + 1} of $totalCards',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29204F),
            ),
          ),
          Text(
            '$completedCards / $totalCards completed',
            style: const TextStyle(
              fontSize: 13,
              color: Colors.deepPurple,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      const SizedBox(height: 14),
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: progress.clamp(0.0, 1.0),
          minHeight: 10,
          backgroundColor: Colors.deepPurple.shade100,
          valueColor: const AlwaysStoppedAnimation<Color>(
            Colors.deepPurple,
          ),
        ),
      ),
    ],
  ),
),
            const SizedBox(height: 24),

Container(
  width: double.infinity,
  constraints: const BoxConstraints(minHeight: 240),
  padding: const EdgeInsets.all(26),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        Colors.white,
        Color(0xFFF9F6FF),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(26),
    border: Border.all(
      color: Colors.deepPurple.shade100,
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.deepPurple.withValues(alpha: 0.10),
        blurRadius: 18,
        offset: const Offset(0, 7),
      ),
    ],
  ),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFEDE7F6),
          shape: BoxShape.circle,
        ),
        child: Icon(
          showAnswer ? Icons.lightbulb : Icons.quiz,
          size: 38,
          color: Colors.deepPurple,
        ),
      ),
      const SizedBox(height: 18),
      Text(
        showAnswer ? 'ANSWER' : 'QUESTION',
        style: const TextStyle(
          fontSize: 14,
          letterSpacing: 2,
          color: Colors.deepPurple,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 14),
      Text(
        card['question'],
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.bold,
          color: Color(0xFF29204F),
          height: 1.4,
        ),
      ),
      const SizedBox(height: 24),
      ...List.generate(
        (card['options'] as List).length,
        (index) {
          final option = card['options'][index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: AnimatedScale(
  scale: selectedOption == option ? 1.03 : 1.0,
  duration: const Duration(milliseconds: 200),
  curve: Curves.easeOut,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedOption == option
                      ? Colors.deepPurple
                      : Colors.white,
                  foregroundColor: selectedOption == option
                      ? Colors.white
                      : Colors.deepPurple,
                  elevation: selectedOption == option ? 6 : 0,
                  shadowColor: Colors.deepPurple.withValues(alpha: 0.3),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
  color: selectedOption == option
      ? Colors.deepPurple.shade700
      : Colors.deepPurple.shade100,
  width: selectedOption == option ? 2 : 1,
),
                  ),
                ),
                onPressed: () async {
                  setState(() {
                    selectedOption = option;
                    savedAnswers[currentIndex] = option;

                    if (!answeredCards.contains(currentIndex)) {
                      answeredCards.add(currentIndex);
                    }
                  });

                  await _saveQuizProgress();
                },
                child: Text(
                  option,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
             ),
            ),
          );
        },
      ),
    ],
  ),
),

            

            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
  style: OutlinedButton.styleFrom(
  foregroundColor: Colors.deepPurple,
  disabledForegroundColor: Colors.grey.shade400,
  side: BorderSide(
    color: currentIndex > 0
        ? Colors.deepPurple.shade300
        : Colors.grey.shade300,
  ),
  minimumSize: const Size(double.infinity, 52),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),
),
  onPressed: currentIndex > 0
                  
    ? () async {
        setState(() {
          currentIndex--;
          selectedOption = savedAnswers[currentIndex];
          answerChecked = answeredCards.contains(currentIndex);
          showAnswer = false;
        });

        await _saveQuizProgress();
      }
    : null,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepPurple,
    foregroundColor: Colors.white,
    disabledBackgroundColor: Colors.deepPurple.shade100,
    minimumSize: const Size(double.infinity, 52),
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
                    
onPressed: selectedOption == null
    ? null
    : () async {
        if (currentIndex < flashcards.length - 1) {
          setState(() {
            currentIndex++;
            selectedOption = savedAnswers[currentIndex];
            answerChecked = false;
            showAnswer = false;
          });

          await _saveQuizProgress();
        } else {
          setState(() {
            savedAnswers[currentIndex] = selectedOption!;
          });

          score = 0;

          for (int i = 0; i < flashcards.length; i++) {
            if (savedAnswers[i] == flashcards[i]['answer']) {
              score++;
            }
          }

          await _saveQuizProgress();

          final percentage =
              (score / flashcards.length) * 100;

          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: Colors.white,
shape: RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(24),
),
titleTextStyle: const TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: Colors.deepPurple,
),
              title: const Text(
  'Quiz Completed!',
  textAlign: TextAlign.center,
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.deepPurple,
  ),
),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
  width: double.infinity,
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: const Color(0xFFF3EEFF),
    borderRadius: BorderRadius.circular(18),
  ),
  child: Column(
    children: [
      const Icon(
        Icons.emoji_events,
        color: Colors.deepPurple,
        size: 42,
      ),
      const SizedBox(height: 10),
      const Text(
        'Your Score',
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: Colors.deepPurple,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        '$score / ${flashcards.length}',
        style: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Color(0xFF29204F),
        ),
      ),
    ],
  ),
),
                  const SizedBox(height: 16),
const Divider(
  color: Color(0xFFE6DFF5),
  thickness: 1,
),
const SizedBox(height: 12),
Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 18,
    vertical: 8,
  ),
  decoration: BoxDecoration(
    color: const Color(0xFFEDE7F6),
    borderRadius: BorderRadius.circular(30),
  ),
  child: Text(
    '${percentage.toStringAsFixed(1)}%',
    style: const TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.deepPurple,
    ),
  ),
),
const SizedBox(height: 6),
const Text(
  'Overall Performance',
  style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black54,
  ),
),
                ],
              ),
              actions: [
                FilledButton(
  style: FilledButton.styleFrom(
    backgroundColor: Colors.deepPurple,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 12,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  onPressed: () async {
    Navigator.pop(context);

    setState(() {
      currentIndex = 0;
      score = 0;
      selectedOption = null;
      answerChecked = false;
      showAnswer = false;
      answeredCards.clear();
      savedAnswers.clear();
    });

    await _saveQuizProgress();
  },
  child: const Text(
  'Play Again',
  style: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  ),
),
),
                OutlinedButton(
  style: OutlinedButton.styleFrom(
    foregroundColor: Colors.deepPurple,
    side: const BorderSide(
      color: Colors.deepPurple,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 12,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  onPressed: () => Navigator.pop(context),
  child: const Text(
  'Close',
  style: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  ),
),
),
              ],
            ),
          );
        }
      },
child: Text(
  currentIndex == flashcards.length - 1
      ? 'Submit Quiz'
      : 'Next',
),
                  ),
                ),  
              ],
            ),
            


const SizedBox(height: 20),

OutlinedButton.icon(
  style: OutlinedButton.styleFrom(
    foregroundColor: Colors.deepPurple,
    side: BorderSide(
      color: Colors.deepPurple.shade300,
    ),
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
  onPressed: showAddFlashcardDialog,
  icon: const Icon(Icons.add),
  label: const Text(
    'Add Flashcard',
    style: TextStyle(fontWeight: FontWeight.w600),
  ),
),

const SizedBox(height: 12),


OutlinedButton.icon(
    style: OutlinedButton.styleFrom(
    foregroundColor: Colors.deepPurple,
    side: BorderSide(
      color: Colors.deepPurple.shade300,
    ),
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
 onPressed: () async {
  if (flashcards.isEmpty) {
    return;
  }

  final confirmDelete = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: Colors.white,
shape: RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(24),
),
titleTextStyle: const TextStyle(
  fontSize: 21,
  fontWeight: FontWeight.bold,
  color: Colors.deepPurple,
),
contentTextStyle: const TextStyle(
  fontSize: 15,
  color: Color(0xFF29204F),
),
      title: const Text('Delete Flashcard?'),
      content: const Text(
        'Are you sure you want to delete this flashcard?',
      ),
      actions: [
OutlinedButton(
  style: OutlinedButton.styleFrom(
    foregroundColor: Colors.deepPurple,
    side: const BorderSide(
      color: Colors.deepPurple,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  onPressed: () {
    Navigator.pop(dialogContext, false);
  },
  child: const Text('Cancel'),
),
        TextButton(
          style: TextButton.styleFrom(
  foregroundColor: Colors.red,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
),
          onPressed: () {
            Navigator.pop(dialogContext, true);
          },
          child: const Text('Delete'),
        ),
      ],
    ),
  );

  if (confirmDelete != true) {
    return;
  }

  setState(() {
    flashcards.removeAt(currentIndex);
    currentIndex = 0;
    score = 0;
    showAnswer = false;
    selectedOption = null;
    answerChecked = false;
    answeredCards.clear();
    savedAnswers.clear();
  });

  await _saveFlashcards();
  await _saveQuizProgress();
},
  icon: const Icon(Icons.delete_outline),
  label: const Text('Delete Flashcard'),
),


          ],
        ),
      ),
    );
  }
}
