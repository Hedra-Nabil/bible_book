import 'package:equatable/equatable.dart';

class Verse extends Equatable {
  final int number;
  final String text;
  final String? footnote;

  const Verse({
    required this.number,
    required this.text,
    this.footnote,
  });

  @override
  List<Object?> get props => [number, text, footnote];

  @override
  String toString() => 'Verse(number: $number, text: $text)';
}
