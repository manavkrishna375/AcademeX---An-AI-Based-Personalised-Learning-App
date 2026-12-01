import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_login/model/modelclass.dart';

class MainProvider extends ChangeNotifier {
  MainProvider({FirebaseFirestore? firestore})
      : db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore db;

  final TextEditingController categorycontroller = TextEditingController();
  final TextEditingController categoryct = TextEditingController();
  final TextEditingController questioncontroller = TextEditingController();
  final TextEditingController answercontroller = TextEditingController();
  final TextEditingController option1controller = TextEditingController();
  final TextEditingController option2controller = TextEditingController();
  final TextEditingController option3controller = TextEditingController();
  final TextEditingController option4controller = TextEditingController();

  final List<category> categorylist = [];
  String selectcategoryid = '';
  bool isLoading = false;

  Future<void> addcategory() async {
    final name = categorycontroller.text.trim();
    if (name.isEmpty) {
      throw ArgumentError('Category name cannot be empty.');
    }

    final document = db.collection('COURSES').doc();
    await document.set({
      'CATEGORY_ID': document.id,
      'CATEGORY_NAME': name,
    });

    categorycontroller.clear();
    await getcategor();
  }

  Future<void> getcategor() async {
    isLoading = true;
    notifyListeners();
    try {
      final snapshot = await db.collection('COURSES').orderBy('CATEGORY_NAME').get();
      categorylist
        ..clear()
        ..addAll(snapshot.docs.map((doc) {
          final data = doc.data();
          return category(
            (data['CATEGORY_ID'] ?? doc.id).toString(),
            (data['CATEGORY_NAME'] ?? '').toString(),
          );
        }));
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addquestions() async {
    final question = questioncontroller.text.trim();
    final answer = answercontroller.text.trim();
    final options = [
      option1controller.text.trim(),
      option2controller.text.trim(),
      option3controller.text.trim(),
      option4controller.text.trim(),
    ];

    if (selectcategoryid.isEmpty || categoryct.text.trim().isEmpty) {
      throw ArgumentError('Select a category before adding a question.');
    }
    if (question.isEmpty || answer.isEmpty || options.any((item) => item.isEmpty)) {
      throw ArgumentError('Complete the question, answer and all four options.');
    }
    if (!options.contains(answer)) {
      throw ArgumentError('The correct answer must match one of the four options.');
    }

    final document = db.collection('QUESTIONS').doc();
    await document.set({
      'QUESTION_ID': document.id,
      'QUESTIONS': question,
      'ANSWER': answer,
      'CATEGORY_NAME': categoryct.text.trim(),
      'CATEGORY_ID': selectcategoryid,
      'OPTIONS': options,
    });

    questioncontroller.clear();
    answercontroller.clear();
    option1controller.clear();
    option2controller.clear();
    option3controller.clear();
    option4controller.clear();
  }

  @override
  void dispose() {
    categorycontroller.dispose();
    categoryct.dispose();
    questioncontroller.dispose();
    answercontroller.dispose();
    option1controller.dispose();
    option2controller.dispose();
    option3controller.dispose();
    option4controller.dispose();
    super.dispose();
  }
}
