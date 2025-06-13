import 'package:amoon_clinic_and_tc/features/public/appointments/dummy_doctor.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// class DoctorCard extends StatelessWidget {
//   final Doctor doctor;

//   const DoctorCard({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(10),
//       height: 200,
//       child: Card(
//         margin: const EdgeInsets.symmetric(vertical: 10),
//         elevation: 3,
//         child: ListTile(
//           leading:
//               CircleAvatar(backgroundImage: AssetImage('assets/images/doc.webp')
//                   // NetworkImage(doctor.imageUrl)
//                   ),
//           title: Text(doctor.name),
//           subtitle: Text(doctor.specialty),
//           trailing: ElevatedButton(
//             onPressed: () {
//               context.go('/appointments/book', extra: doctor);
//             },
//             child: const Text('Book'),
//           ),
//         ),
//       ),
//     );
//   }
// }
class DoctorCard extends StatelessWidget {
  final Doctor doctor;

  const DoctorCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(height: 200,
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Doctor image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/doc.webp', // Placeholder image
                  width: 80, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    doctor.specialty,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: doctor.availableDays
                        .map(
                          (day) => Chip(
                            label: Text(day),
                            backgroundColor: Colors.blue.shade50,
                            labelStyle: const TextStyle(color: Colors.blue),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
