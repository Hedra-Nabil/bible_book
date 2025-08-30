import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/bible.dart';
import 'book_model.dart';

part 'bible_model.g.dart';

@JsonSerializable()
class BibleModel extends Bible {
  @JsonKey(name: 'books')
  final List<BookModel> bookModels;

  const BibleModel({
    required super.version,
    required super.language,
    required this.bookModels,
  }) : super(books: bookModels);

  factory BibleModel.fromJson(Map<String, dynamic> json) =>
      _$BibleModelFromJson(json);

  Map<String, dynamic> toJson() => _$BibleModelToJson(this);

  factory BibleModel.fromEntity(Bible bible) {
    return BibleModel(
      version: bible.version,
      language: bible.language,
      bookModels: bible.books
          .map((book) => BookModel.fromEntity(book))
          .toList(),
    );
  }

  Bible toEntity() {
    return Bible(
      version: version,
      language: language,
      books: bookModels.map((model) => model.toEntity()).toList(),
    );
  }
}
