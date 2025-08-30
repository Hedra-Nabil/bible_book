import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/chapter.dart';
import 'verse_model.dart';

part 'chapter_model.g.dart';

@JsonSerializable()
class ChapterModel extends Chapter {
  @JsonKey(name: 'verses')
  final List<VerseModel> verseModels;

  const ChapterModel({
    required super.number,
    required super.title,
    required this.verseModels,
  }) : super(verses: verseModels);

  factory ChapterModel.fromJson(Map<String, dynamic> json) =>
      _$ChapterModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChapterModelToJson(this);

  factory ChapterModel.fromEntity(Chapter chapter) {
    return ChapterModel(
      number: chapter.number,
      title: chapter.title,
      verseModels: chapter.verses
          .map((verse) => VerseModel.fromEntity(verse))
          .toList(),
    );
  }

  Chapter toEntity() {
    return Chapter(
      number: number,
      title: title,
      verses: verseModels.map((model) => model.toEntity()).toList(),
    );
  }
}
