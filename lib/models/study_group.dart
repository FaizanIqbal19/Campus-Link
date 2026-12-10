import 'package:flutter/material.dart';

class StudyGroup {
  const StudyGroup({
    required this.id,
    required this.title,
    required this.subject,
    required this.memberCount,
    required this.mode,
    required this.color,
    this.description = '',
  });

  final String id;
  final String title;
  final String subject;
  final int memberCount;
  final String mode;
  final Color color;
  final String description;

  String get members => '$memberCount members';

  Map<String, Object> toJson() => {
    'id': id,
    'title': title,
    'subject': subject,
    'memberCount': memberCount,
    'mode': mode,
    'color': color.toARGB32(),
    'description': description,
  };

  factory StudyGroup.fromJson(Map<String, dynamic> json) => StudyGroup(
    id: json['id'] as String,
    title: json['title'] as String,
    subject: json['subject'] as String,
    memberCount: json['memberCount'] as int,
    mode: json['mode'] as String,
    color: Color(json['color'] as int),
    description: json['description'] as String? ?? '',
  );
}

const initialStudyGroups = [
  StudyGroup(
    id: 'dsa-problem-solvers',
    title: 'DSA Problem Solvers',
    subject: 'Data Structures',
    memberCount: 12,
    mode: 'On-campus',
    color: Color(0xFF246BFD),
    description:
        'Practice together, solve difficult problems and prepare for quizzes.',
  ),
  StudyGroup(
    id: 'probability-circle',
    title: 'Probability Study Circle',
    subject: 'Probability & Statistics',
    memberCount: 8,
    mode: 'Online',
    color: Color(0xFF8C67E8),
    description: 'Build confidence with probability and statistics through group practice.',
  ),
  StudyGroup(
    id: 'flutter-builders',
    title: 'Flutter Builders',
    subject: 'Mobile App Development',
    memberCount: 15,
    mode: 'On-campus',
    color: Color(0xFF36A87A),
    description:
        'Learn Flutter by building mobile apps and sharing your progress.',
  ),
];
