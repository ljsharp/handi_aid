import 'dart:developer';

import 'package:handi_ai/feature/learn_gsl/data/models/lesson_model.dart';
import 'package:hive/hive.dart';

class LessonSeeder {
  static Future<void> seedIfEmpty(Box<LessonModel> box) async {
    // if (box.isNotEmpty) return;
    log('Lesson box is empty. Seeding initial lessons...');

    final lessons = [
      LessonModel(
        id: '1',
        title: 'Greetings in GSL',
        description: 'Learn how to greet someone using Ghanaian Sign Language.',
        videoPath: 'assets/videos/alphabets.mp4',
        category: 'Basics',
        thumbnail: 'assets/thumbnails/greetings.png',
        duration: '4 min',
        keySigns: ['Hello', 'Good morning', 'How are you?'],
      ),
      LessonModel(
        id: '2',
        title: 'Numbers 1–10',
        description: 'Master counting numbers from 1 to 10 in GSL.',
        videoPath: 'assets/videos/numerals.mp4',
        category: 'Numbers',
        thumbnail: 'assets/thumbnails/numbers_1_10.png',
        duration: '5 min',
        keySigns: ['One', 'Two', 'Three', 'Ten'],
      ),
      LessonModel(
        id: '3',
        title: 'Common Phrases',
        description: 'Practice everyday GSL expressions and common signs.',
        videoPath: 'assets/videos/common_phrases.mp4',
        category: 'Daily Conversation',
        thumbnail: 'assets/thumbnails/common_phrases.png',
        duration: '6 min',
        keySigns: ['Thank you', 'Sorry', 'Please', 'Goodbye'],
      ),
      // New lessons added below
      LessonModel(
        id: '4',
        title: 'Colors in GSL',
        description:
            'Identify and sign common colors in Ghanaian Sign Language.',
        videoPath: 'assets/videos/colors.mp4',
        category: 'Basics',
        thumbnail: 'assets/thumbnails/colors.png',
        duration: '4 min',
        keySigns: ['Red', 'Blue', 'Green', 'Yellow'],
      ),
      LessonModel(
        id: '5',
        title: 'Daily Activities',
        description: 'Learn how to sign common daily activities and routines.',
        videoPath: 'assets/videos/daily_activities.mp4',
        category: 'Daily Conversation',
        thumbnail: 'assets/thumbnails/daily_activities.png',
        duration: '7 min',
        keySigns: ['Eat', 'Sleep', 'Work', 'Play'],
      ),
    ];

    for (final lesson in lessons) {
      await box.put(lesson.id, lesson);
    }
  }
}
