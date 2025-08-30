import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/verse.dart';

part 'verse_model.g.dart';

@JsonSerializable()
class VerseModel extends Verse {
  const VerseModel({
    required super.number,
    required super.text,
    super.footnote,
  });

  factory VerseModel.fromJson(Map<String, dynamic> json) =>
      _$VerseModelFromJson(json);

  Map<String, dynamic> toJson() => _$VerseModelToJson(this);

  factory VerseModel.fromEntity(Verse verse) {
    return VerseModel(
      number: verse.number,
      text: verse.text,
      footnote: verse.footnote,
    );
  }

  Verse toEntity() {
    return Verse(
      number: number,
      text: text,
      footnote: footnote,
    );
  }
}
