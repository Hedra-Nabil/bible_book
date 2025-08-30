import 'package:equatable/equatable.dart';
import 'chapter.dart';

class Book extends Equatable {
  final String id;
  final String name;
  final String abbrev;
  final String testament;
  final List<Chapter> chapters;

  const Book({
    required this.id,
    required this.name,
    required this.abbrev,
    required this.testament,
    required this.chapters,
  });

  int get chapterCount => chapters.length;

  Chapter? getChapter(int chapterNumber) {
    try {
      return chapters.firstWhere((chapter) => chapter.number == chapterNumber);
    } catch (e) {
      return null;
    }
  }

  bool get isOldTestament => testament.toLowerCase() == 'old';
  bool get isNewTestament => testament.toLowerCase() == 'new';

  @override
  List<Object?> get props => [id, name, abbrev, testament, chapters];

  @override
  String toString() => 'Book(id: $id, name: $name, chapters: ${chapters.length})';
}
