import 'package:equatable/equatable.dart';
import 'verse.dart';

class Chapter extends Equatable {
  final int number;
  final String title;
  final List<Verse> verses;

  const Chapter({
    required this.number,
    required this.title,
    required this.verses,
  });

  int get verseCount => verses.length;

  Verse? getVerse(int verseNumber) {
    try {
      return verses.firstWhere((verse) => verse.number == verseNumber);
    } catch (e) {
      return null;
    }
  }

  @override
  List<Object?> get props => [number, title, verses];

  @override
  String toString() => 'Chapter(number: $number, title: $title, verses: ${verses.length})';
}
