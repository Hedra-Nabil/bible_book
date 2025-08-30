import 'package:equatable/equatable.dart';
import 'book.dart';

class Bible extends Equatable {
  final String version;
  final String language;
  final List<Book> books;

  const Bible({
    required this.version,
    required this.language,
    required this.books,
  });

  List<Book> get oldTestament => 
      books.where((book) => book.isOldTestament).toList();

  List<Book> get newTestament => 
      books.where((book) => book.isNewTestament).toList();

  Book? getBook(String bookId) {
    try {
      return books.firstWhere((book) => book.id == bookId);
    } catch (e) {
      return null;
    }
  }

  Book? getBookByName(String name) {
    try {
      return books.firstWhere((book) => 
          book.name.toLowerCase() == name.toLowerCase() ||
          book.abbrev.toLowerCase() == name.toLowerCase());
    } catch (e) {
      return null;
    }
  }

  @override
  List<Object?> get props => [version, language, books];

  @override
  String toString() => 'Bible(version: $version, language: $language, books: ${books.length})';
}
