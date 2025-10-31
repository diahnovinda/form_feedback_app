
import 'package:flutter/material.dart';
import 'feedback_item.dart';
import 'feedback_form_page.dart';
import 'feedback_display_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  final List<FeedbackItem> _feedbackList = [];


  void _addFeedback(String name, String comment, int? rating) {
    setState(() {
      _feedbackList.add(FeedbackItem(
        name: name,
        comment: comment,
        rating: rating,
      ));
    });
  }

  void _deleteFeedback(FeedbackItem item) {
    setState(() {
      _feedbackList.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Feedback App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Halaman 1: Formulir. Meneruskan fungsi _addFeedback.
      home: FeedbackFormPage(onAddFeedback: _addFeedback),
      routes: {
        '/list': (context) => FeedbackDisplayPage(
          feedbackList: _feedbackList,
          onDeleteFeedback: _deleteFeedback,
        ),

      },
    );
  }
}