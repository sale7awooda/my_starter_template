import 'package:amoon_clinic_and_tc/shared/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AmoonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AmoonAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 5,
      // surfaceTintColor: AmoonColors.primary,
      backgroundColor: AmoonColors.primary,
      leading:
          // Container(
          //     height: 40,
          //     width: 40,
          //     decoration: BoxDecoration(
          //         image: DecorationImage(
          //             image: AssetImage(
          //                 'assets/images/amoon.webp')))),
          // Image(
          //     image: AssetImage(
          //         'assets/images/amoon.webp')),
          Image.asset(
        'assets/images/amoonlogo.png',
        width: 40,
        height: 40,
        fit: BoxFit.contain,
      ),
      title: const Text(
        'Amoon Clinics & Training Center',
        style: TextStyle(color: AmoonColors.secondary),
      ),
      actions: [
        _navButton(context, 'Home', '/'),
        _navButton(context, 'Appointments', '/appointments'),
        _navButton(context, 'Courses', '/courses'),
        _navButton(context, 'About Us', '/about'),
        _navButton(context, 'Contact', '/contact'),
      ],
    );
  }

  Widget _navButton(BuildContext context, String label, String route) {
    return TextButton(
      style: TextButton.styleFrom(
          // elevation: 5,
          // minimumSize: Size(120, 35)
          padding: EdgeInsets.symmetric(horizontal: 20)),
      onPressed: () => context.go(route),
      child: Text(label, 
      style: TextStyle(color: AmoonColors.secondary)
          // style: const TextStyle(color: Colors.white)
          ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
