import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/bookmark.dart';

part 'bookmark_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class BookmarkModel extends Bookmark {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String bookId;

  @HiveField(2)
  @override
  final int chapterNumber;

  @HiveField(3)
  @override
  final int verseNumber;

  @HiveField(4)
  @override
  final String title;

  @HiveField(5)
  @override
  final String? note;

  @HiveField(6)
  @override
  final DateTime createdAt;

  const BookmarkModel({
    required this.id,
    required this.bookId,
    required this.chapterNumber,
    required this.verseNumber,
    required this.title,
    this.note,
    required this.createdAt,
  }) : super(
          id: id,
          bookId: bookId,
          chapterNumber: chapterNumber,
          verseNumber: verseNumber,
          title: title,
          note: note,
          createdAt: createdAt,
        );

  factory BookmarkModel.fromJson(Map<String, dynamic> json) =>
      _$BookmarkModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookmarkModelToJson(this);

  factory BookmarkModel.fromEntity(Bookmark bookmark) {
    return BookmarkModel(
      id: bookmark.id,
      bookId: bookmark.bookId,
      chapterNumber: bookmark.chapterNumber,
      verseNumber: bookmark.verseNumber,
      title: bookmark.title,
      note: bookmark.note,
      createdAt: bookmark.createdAt,
    );
  }

  Bookmark toEntity() {
    return Bookmark(
      id: id,
      bookId: bookId,
      chapterNumber: chapterNumber,
      verseNumber: verseNumber,
      title: title,
      note: note,
      createdAt: createdAt,
    );
  }
}
