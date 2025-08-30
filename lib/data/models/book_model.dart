import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/book.dart';
import 'chapter_model.dart';

part 'book_model.g.dart';

@JsonSerializable()
class BookModel extends Book {
  @JsonKey(name: 'chapters')
  final List<ChapterModel> chapterModels;

  const BookModel({
    required super.id,
    required super.name,
    required super.abbrev,
    required super.testament,
    required this.chapterModels,
  }) : super(chapters: chapterModels);

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookModelToJson(this);

  factory BookModel.fromEntity(Book book) {
    return BookModel(
      id: book.id,
      name: book.name,
      abbrev: book.abbrev,
      testament: book.testament,
      chapterModels: book.chapters
          .map((chapter) => ChapterModel.fromEntity(chapter))
          .toList(),
    );
  }

  Book toEntity() {
    return Book(
      id: id,
      name: name,
      abbrev: abbrev,
      testament: testament,
      chapters: chapterModels.map((model) => model.toEntity()).toList(),
    );
  }
}
