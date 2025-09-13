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
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:table_calendar/table_calendar.dart';

// import 'package:amoon_clinic_and_tc/core/config/supabase_config.dart';

import '../../../../shared/widgets/app_bar.dart';
import '../../../../shared/widgets/footer.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final supabase = Supabase.instance.client;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<String> _timeSlots = [];

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _generateTimeSlots();
  }

  void _generateTimeSlots() {
    _timeSlots = [
      '09:00 AM',
      '10:00 AM',
      '11:00 PM',
      '01:00 PM',
      '02:00 PM',
      '03:00 PM'
    ];
  }

  void _bookSlot(String time) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      _showLoginPrompt();
      return;
    }

    final existing = await supabase
        .from('appointments')
        .select()
        .eq('user_id', user.id)
        .eq('date', _selectedDay!.toIso8601String().split('T').first)
        .eq('time', time);

    if (existing.isNotEmpty) {
      EasyLoading.showError('You already booked this slot.');
      return;
    }

    _showBookingForm(time);
  }

  void _showLoginPrompt() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Login Required"),
        content: const Text("Please log in or create an account to book."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Navigate to your login/signup page
            },
            child: const Text("Login / Sign Up"),
          ),
        ],
      ),
    );
  }

  void _showBookingForm(String time) {
    final formKey = GlobalKey<FormState>();
    final name = TextEditingController();
    final age = TextEditingController();
    String gender = 'male';
    final phone = TextEditingController();
    final address = TextEditingController();
    final complaints = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Appointment Info"),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                      controller: name,
                      decoration: const InputDecoration(labelText: "Name"),
                      validator: _required),
                  TextFormField(
                      controller: age,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: "Age"),
                      validator: _required),
                  DropdownButtonFormField(
                    value: gender,
                    items: const [
                      DropdownMenuItem(value: 'male', child: Text("Male")),
                      DropdownMenuItem(value: 'female', child: Text("Female")),
                    ],
                    onChanged: (value) => gender = value!,
                    decoration: const InputDecoration(labelText: "Gender"),
                  ),
                  TextFormField(
                      controller: phone,
                      decoration: const InputDecoration(labelText: "Phone"),
                      validator: _required),
                  TextFormField(
                      controller: address,
                      decoration: const InputDecoration(labelText: "Address"),
                      validator: _required),
                  TextFormField(
                      controller: complaints,
                      decoration:
                          const InputDecoration(labelText: "Complaints"),
                      maxLines: 3),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel")),
            ElevatedButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;

                  await _submitAppointment(
                    name: name.text,
                    age: int.tryParse(age.text) ?? 0,
                    gender: gender,
                    phone: phone.text,
                    address: address.text,
                    complaints: complaints.text,
                    time: time,
                  );
                  Navigator.pop(context);
                },
                child: const Text("Confirm")),
          ],
        );
      },
    );
  }

  Future<void> _submitAppointment({
    required String name,
    required int age,
    required String gender,
    required String phone,
    required String address,
    required String complaints,
    required String time,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    try {
      await supabase.from('appointments').insert({
        'user_id': user.id,
        'name': name,
        'age': age,
        'gender': gender,
        'phone': phone,
        'address': address,
        'complaints': complaints,
        'date': _selectedDay!.toIso8601String().split('T')[0],
        'time': time,
      });

      EasyLoading.showSuccess("Appointment booked successfully");
    } catch (e) {
      EasyLoading.showError("Failed to book appointment");
    }
  }

  String? _required(String? value) =>
      value == null || value.isEmpty ? 'Required' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AmoonAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 20),
          _buildCalendar(),
          const SizedBox(height: 20),
          _buildAvailableSlots(),
          const SizedBox(height: 50),
          const AmoonFooter(),
        ],
      ),
      // bottomNavigationBar: const AmoonFooter(),
    );
  }

  Widget _buildCalendar() {
    return Container(
      // height: 300,
      padding: const EdgeInsets.symmetric(horizontal: 50),
      // margin: const EdgeInsets.symmetric(vertical: 50),
      child: TableCalendar(
        firstDay: DateTime.now(),
        lastDay: DateTime.now().add(const Duration(days: 365)),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
        calendarStyle: const CalendarStyle(
          todayDecoration:
              BoxDecoration(color: Colors.blueAccent, shape: BoxShape.circle),
          selectedDecoration:
              BoxDecoration(color: Color(0xFF1E88E5), shape: BoxShape.circle),
        ),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
            _generateTimeSlots();
          });
        },
      ),
    );
  }

  Widget _buildAvailableSlots() {
    return Expanded(
      child: ListView.builder(
        itemCount: _timeSlots.length,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemBuilder: (context, index) {
          final time = _timeSlots[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.schedule),
              title: Text(time),
              trailing: ElevatedButton(
                onPressed: () => _bookSlot(time),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E88E5)),
                child: const Text('Book'),
              ),
            ),
          );
        },
      ),
    );
  }
}
