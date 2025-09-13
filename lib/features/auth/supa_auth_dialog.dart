// import 'package:flutter/material.dart';
// import 'package:supabase_auth_ui/supabase_auth_ui.dart';
// // import 'package:supabase_flutter/supabase_flutter.dart';
// // import 'package:supabase_auth_ui/supabase_auth_ui.dart';

// class SupaAuthDialog extends StatelessWidget {
//   final SupaAuthAction action;

//   const SupaAuthDialog({super.key, required this.action});

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       child: SupabaseAuthUI(
//         supabaseClient: Supabase.instance.client,
//         authAction: action,
//         redirectUrl: Uri.parse('io.supabase.flutter://login-callback'),
//         onSignedIn: (session) {
//           Navigator.of(context).pop();
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Login successful')),
//           );
//         },
//         onSignUpComplete: (session) {
//           Navigator.of(context).pop();
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Account created! Please check your email')),
//           );
//         },
//         onPasswordRecoverySent: () {
//           Navigator.of(context).pop();
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Password reset email sent')),
//           );
//         },
//         emailAuthOptions: EmailAuthOptions(
//           requireEmailConfirm: true,
//         ),
//         metadataFields: [
//           MetaDataField(label: 'Full Name', key: 'name'),
//         ],
//         magicLink: false,
//         socialProviders: const [], // Add Google/Facebook/etc. if needed
//       ),
//     );
//   }
// }
