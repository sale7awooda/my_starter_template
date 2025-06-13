// import 'package:amoon_clinic_and_tc/features/public/appointments/doctor_card.dart';
// import 'package:amoon_clinic_and_tc/features/public/appointments/dummy_doctor.dart';
// import 'package:flutter/material.dart';
// import '../../../../shared/widgets/app_bar.dart';
// import '../../../../shared/widgets/footer.dart';

// class AppointmentsPage extends StatelessWidget {
//   const AppointmentsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AmoonAppBar(),
//       body: SingleChildScrollView(
//         child: Container(
//           width: MediaQuery.sizeOf(context).width,
//           height: MediaQuery.sizeOf(context).height,
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: ListView(
//                   shrinkWrap: true,
//                   scrollDirection: Axis.vertical,
//                   children: [
//                     Text("Book an Appointment",
//                         style: Theme.of(context).textTheme.headlineSmall),
//                     const SizedBox(height: 20),
//                     GridView.builder(
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2),
//                       shrinkWrap: true,
//                       itemCount: dummyDoctors.length,
//                       itemBuilder: (_, i) =>
//                           DoctorCard(doctor: dummyDoctors[i]),
//                     ),
//                   ],
//                 ),
//               ),
//               const AmoonFooter(),
//             ],
//           ),
//         ),
//       ),
//       // bottomNavigationBar: const AmoonFooter(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../../shared/widgets/app_bar.dart';
import '../../../../shared/widgets/footer.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Map of time -> number of bookings (0 to 3)
  Map<String, int> _slotBookings = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _generateTimeSlots(_selectedDay!);
  }

  void _generateTimeSlots(DateTime day) {
    // Dummy data for now
    _slotBookings = {
      '09:00 AM': 0,
      '10:00 AM': 1,
      '11:30 AM': 2,
      '01:00 PM': 3,
      '03:00 PM': 1,
      '04:30 PM': 0,
    };
  }

  void _bookSlot(String time) {
    final current = _slotBookings[time] ?? 0;
    if (current >= 3) return;

    setState(() {
      _slotBookings[time] = current + 1;
    });

    EasyLoading.showSuccess(
        'Booked $time on ${_selectedDay!.toLocal().toString().split(' ')[0]}');
  }

  Color _getSlotColor(int bookedCount) {
    switch (bookedCount) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.yellow[700]!;
      case 2:
        return Colors.orange;
      case 3:
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AmoonAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              _buildCalendar(),
              const SizedBox(height: 20),
              _buildAvailableSlots(),
              const SizedBox(height: 30),
              const AmoonFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TableCalendar(
        firstDay: DateTime.now(),
        lastDay: DateTime.now().add(const Duration(days: 365)),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
        calendarStyle: const CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Colors.blueAccent,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Color(0xFF1E88E5),
            shape: BoxShape.circle,
          ),
        ),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
            _generateTimeSlots(selectedDay); // Replace with real data
          });
        },
      ),
    );
  }

  Widget _buildAvailableSlots() {
    if (_slotBookings.isEmpty) {
      return const Center(child: Text('No available slots for this day.'));
    }

    return GridView.builder(
      itemCount: _slotBookings.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 4.8,
      ),
      itemBuilder: (context, index) {
        final time = _slotBookings.keys.elementAt(index);
        final booked = _slotBookings[time]!;
        final color = _getSlotColor(booked);

        return Container(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            border: Border.all(color: color, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.schedule, size: 20),
                  const SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        time,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "$booked/3 booked",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: booked >= 3 ? null : () => _bookSlot(time),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  minimumSize: const Size(0, 36),
                ),
                child: const Text("Book", style: TextStyle(fontSize: 12)),
              )
            ],
          ),
        );
      },
    );
  }
}
