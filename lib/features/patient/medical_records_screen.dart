import 'package:flutter/material.dart';
import 'medical_record_model.dart';
import '../../core/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

class MedicalRecordsScreen extends StatelessWidget {
  const MedicalRecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = [
      MedicalRecordModel.mock('1', 'Blood Test Results', 'Lab Result'),
      MedicalRecordModel.mock('2', 'X-Ray Report', 'Imaging'),
      MedicalRecordModel.mock('3', 'Dental Checkup', 'Checkup'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Medical Records')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: records.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final record = records[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_getIconForType(record.type), color: AppColors.primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(record.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('${record.type} • ${record.date}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),
                ),
                const Icon(Icons.download_rounded, color: AppColors.primary),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/upload-record'),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'Lab Result': return Icons.science_outlined;
      case 'Imaging': return Icons.settings_accessibility_outlined;
      default: return Icons.description_outlined;
    }
  }
}
