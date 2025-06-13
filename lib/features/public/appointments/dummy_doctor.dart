class Doctor {
  final String name;
  final String specialty;
  final String imageUrl;
  final List<String> availableDays;
  final List<String> availableTimes;

  Doctor({
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.availableDays,
    required this.availableTimes,
  });
}

final dummyDoctors = [
  Doctor(
    name: "Dr. Amina Khaled",
    specialty: "Dermatologist",
    imageUrl: "https://via.placeholder.com/150",
    availableDays: ["Monday", "Wednesday", "Friday"],
    availableTimes: ["10:00 AM", "1:00 PM", "3:00 PM"],
  ),
  Doctor(
    name: "Dr. Omar Nour",
    specialty: "Cardiologist",
    imageUrl: "https://via.placeholder.com/150",
    availableDays: ["Tuesday", "Thursday"],
    availableTimes: ["9:00 AM", "12:00 PM", "2:00 PM"],
  ),
  Doctor(
    name: "Dr. Amina Khaled",
    specialty: "Dermatologist",
    imageUrl: "https://via.placeholder.com/150",
    availableDays: ["Monday", "Wednesday", "Friday"],
    availableTimes: ["10:00 AM", "1:00 PM", "3:00 PM"],
  ),
  Doctor(
    name: "Dr. Omar Nour",
    specialty: "Cardiologist",
    imageUrl: "https://via.placeholder.com/150",
    availableDays: ["Tuesday", "Thursday"],
    availableTimes: ["9:00 AM", "12:00 PM", "2:00 PM"],
  ),
];
