import 'dart:io';

class MedicalRecordModel {
  final String id;
  final String title;
  final String date;
  final String type; // Lab Result, Prescription, Referral
  final String? filePath;
  final String doctorName;

  MedicalRecordModel({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
    this.filePath,
    required this.doctorName,
  });

  factory MedicalRecordModel.mock(String id, String title, String type) {
    return MedicalRecordModel(
      id: id,
      title: title,
      date: 'Feb 15, 2024',
      type: type,
      doctorName: 'Dr. Sarah Johnson',
    );
  }
}
