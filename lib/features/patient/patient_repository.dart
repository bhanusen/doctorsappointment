import 'doctor_model.dart';

class PatientRepository {
  Future<List<DoctorModel>> getDoctors({String? query, String? specialty}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final allDoctors = [
      DoctorModel.mock('1', 'Sarah Johnson', 'Cardiologist'),
      DoctorModel.mock('2', 'Michael Chen', 'Neurologist'),
      DoctorModel.mock('3', 'Emily Davis', 'Pediatrician'),
      DoctorModel.mock('4', 'James Wilson', 'Ophthalmologist'),
      DoctorModel.mock('5', 'Robert Brown', 'General Surgeon'),
    ];

    if (query != null && query.isNotEmpty) {
      return allDoctors.where((d) => d.name.toLowerCase().contains(query.toLowerCase())).toList();
    }
    
    if (specialty != null && specialty != 'General') {
      return allDoctors.where((d) => d.specialty.contains(specialty)).toList();
    }

    return allDoctors;
  }

  Future<bool> bookAppointment({
    required String doctorId,
    required DateTime date,
    required String slot,
    required String reason,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Success
  }
}
