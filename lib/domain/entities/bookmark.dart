import 'package:equatable/equatable.dart';

class Bookmark extends Equatable {
  final String id;
  final String bookId;
  final int chapterNumber;
  final int verseNumber;
  final String title;
  final String? note;
  final DateTime createdAt;

  const Bookmark({
    required this.id,
    required this.bookId,
    required this.chapterNumber,
    required this.verseNumber,
    required this.title,
    this.note,
    required this.createdAt,
  });

  String get reference => '$bookId $chapterNumber:$verseNumber';

  @override
  List<Object?> get props => [
        id,
        bookId,
        chapterNumber,
        verseNumber,
        title,
        note,
        createdAt,
      ];

  @override
  String toString() => 'Bookmark(reference: $reference, title: $title)';
}
