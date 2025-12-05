import 'dart:convert';

class StylistQuestionnaireModel {
  final String? question;
  final List<String>? options;
  final int answer;
  StylistQuestionnaireModel({required this.question, required this.options, this.answer = -1});

  factory StylistQuestionnaireModel.fromRawJson(String str) => StylistQuestionnaireModel.fromJson(json.decode(str));
  String toRawJson() => json.encode(toJson());

  factory StylistQuestionnaireModel.fromJson(Map<String, dynamic> json) => StylistQuestionnaireModel(
        question: json['question'] == null ? null : json['question'].toString(),
        options: json['options'] == null ? [] : List<String>.from(json['options']!.map((x) => x)),
        answer: json['answer'] == null ? null : json['answer'],
      );
  Map<String, dynamic> toJson() => {
        'question': question == null ? null : question,
        'options': options == null ? [] : List<dynamic>.from(options!.map((x) => x)),
        'answer': answer,
      };
}
