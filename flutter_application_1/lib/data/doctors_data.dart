class Doctor {
  final String name;
  final String specialty;
  final String imagePath;
  final String? rating;
  final String? comments;
  final bool showInfoButton;
  final bool? female;
  final bool? male;

  const Doctor({
    required this.name,
    required this.specialty,
    required this.imagePath,
    this.rating,
    this.comments,
    this.showInfoButton = false,
    this.female = false,
    this.male = false,
  });
}

final List<Doctor> doctors = [
  Doctor(
    name: 'Dr. Olivia Turner, M.D.',
    specialty: 'Dermato-Endocrinology',
    imagePath: 'assets/images/logos/doctor-1.jpg',
    rating: '5',
    comments: '60',
    female: true,
  ),
  Doctor(
    name: 'Dr. Alexander Bennett, Ph.D.',
    specialty: 'Dermato-Genetics',
    imagePath: 'assets/images/logos/doctor-2.jpg',
    rating: '4,5',
    comments: '40',
    male: true,
  ),
  Doctor(
    name: 'Dr. Sophia Martinez, Ph.D.',
    specialty: 'Cosmetic Bioengineering',
    imagePath: 'assets/images/logos/doctor-3.jpg',
    rating: '5',
    comments: '150',
    female: true,
  ),
  Doctor(
    name: 'Dr. Michael Davidson, M.D.',
    specialty: 'Nano-Dermatology',
    imagePath: 'assets/images/logos/doctor-4.jpg',
    rating: '4,8',
    comments: '90',
    male: true,
  ),
];

enum AppointmentStatus { complete, upcoming, cancelled }

class Appointment {
  final Doctor doctor;
  final DateTime dateTime;
  final DateTime endTime;
  // final AppointmentStatus status;

  const Appointment({
    required this.doctor,
    required this.dateTime,
    required this.endTime,
    // required this.status,
  });
}

final List<Appointment> appointments = [
  Appointment(
    doctor: doctors[0],
    dateTime: DateTime(2025, 6, 12, 9, 30),
    endTime: DateTime(2025, 6, 12, 10, 0),
    // status: AppointmentStatus.complete,
  ),
  Appointment(
    doctor: doctors[1],
    dateTime: DateTime(2025, 6, 20, 14, 30),
    endTime: DateTime(2025, 6, 20, 15, 0),
    // status: AppointmentStatus.complete,
  ),
  Appointment(
    doctor: doctors[2],
    dateTime: DateTime(2025, 6, 15, 9, 30),
    endTime: DateTime(2025, 6, 15, 10, 0),
    // status: AppointmentStatus.complete,
  ),
  Appointment(
    doctor: doctors[3],
    dateTime: DateTime(2025, 6, 18, 11, 0),
    endTime: DateTime(2025, 6, 18, 11, 30),
    // status: AppointmentStatus.complete,
  ),
];
