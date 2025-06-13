import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_bar.dart';
import '../../../../shared/widgets/footer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AmoonAppBar(),
      body: SingleChildScrollView(
        child: Container(
          // decoration: BoxDecoration(
          //     image: DecorationImage(opacity: 0.2,
          //   image:AssetImage('assets/images/amoonlogo.jpeg',),
          //   fit: BoxFit.cover,
          // )),
          width: MediaQuery.sizeOf(context).width,
          height: MediaQuery.sizeOf(context).height,
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      'Welcome to Amoon Clinics & Training Center',
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Your health and learning journey start here.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const AmoonFooter(),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: const AmoonFooter(),
    );
  }
}
