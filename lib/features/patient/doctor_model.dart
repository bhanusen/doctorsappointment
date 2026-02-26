class DoctorModel {
  final String id;
  final String name;
  final String specialty;
  final String rating;
  final String reviews;
  final String experience;
  final String profileImage;
  final String about;
  final List<String> availableSlots;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.profileImage,
    required this.about,
    required this.availableSlots,
  });

  factory DoctorModel.mock(String id, String name, String specialty) {
    return DoctorModel(
      id: id,
      name: name,
      specialty: specialty,
      rating: '4.${id.codeUnitAt(0) % 10}',
      reviews: '${(id.codeUnitAt(0) * 10) % 500} Reviews',
      experience: '${(id.codeUnitAt(0) % 15) + 5} Years',
      profileImage: '',
      about: 'Dr. $name is a leading expert in $specialty with over a decade of experience in providing world-class healthcare.',
      availableSlots: ['09:00 AM', '10:30 AM', '02:00 PM', '04:30 PM'],
    );
  }
}
