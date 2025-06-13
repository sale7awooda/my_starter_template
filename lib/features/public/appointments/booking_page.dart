import 'package:amoon_clinic_and_tc/features/public/appointments/dummy_doctor.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookAppointmentPage extends StatefulWidget {
  final Doctor doctor;

  const BookAppointmentPage({super.key, required this.doctor});

  @override
  State<BookAppointmentPage> createState() => _BookAppointmentPageState();
}

class _BookAppointmentPageState extends State<BookAppointmentPage> {
  String? selectedDay;
  String? selectedTime;

  @override
  Widget build(BuildContext context) {
    final doctor = widget.doctor;

    return Scaffold(
      appBar: AppBar(title: const Text("Book Appointment")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Doctor: ${doctor.name}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              hint: const Text("Select Day"),
              value: selectedDay,
              items: doctor.availableDays
                  .map((day) => DropdownMenuItem(value: day, child: Text(day)))
                  .toList(),
              onChanged: (val) => setState(() => selectedDay = val),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              hint: const Text("Select Time"),
              value: selectedTime,
              items: doctor.availableTimes
                  .map((time) =>
                      DropdownMenuItem(value: time, child: Text(time)))
                  .toList(),
              onChanged: (val) => setState(() => selectedTime = val),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: (selectedDay != null && selectedTime != null)
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text("Appointment booked successfully!"),
                      ));
                      context.go('/');
                      // Navigator.pop(context);
                    }
                  : null,
              child: const Text("Confirm Booking"),
            ),
          ],
        ),
      ),
    );
  }
}
