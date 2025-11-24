// import 'package:chainly/Core/helpers/exports.dart';
// import 'package:chainly/Core/helpers/show_custom_dialog.dart';
// import 'package:chainly/Core/helpers/ui_helpers.dart';
// import 'package:chainly/Core/utils/custom_text_field.dart';
// import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
// import 'package:chainly/Feature/Shared/Auth/data/models/Signup/customer_sign_up_request.dart';
// import 'package:chainly/Config/routes/routes.dart';
// import 'package:chainly/Feature/Shared/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';

// class RegisterCustomerScreen extends StatefulWidget {
//   final String? initialEmail;
//   final String? initialFullName;
//   final String? initialPhone;

//   const RegisterCustomerScreen({
//     super.key,
//     this.initialEmail,
//     this.initialFullName,
//     this.initialPhone,
//   });

//   @override
//   State<RegisterCustomerScreen> createState() => _RegisterCustomerScreenState();
// }

// class _RegisterCustomerScreenState extends State<RegisterCustomerScreen> {
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     // populate initial values if provided
//     if (widget.initialFullName != null) {
//       fullNameController.text = widget.initialFullName!;
//     }
//     if (widget.initialEmail != null) {
//       emailController.text = widget.initialEmail!;
//     }
//     if (widget.initialPhone != null) {
//       phoneController.text = widget.initialPhone!;
//     }
//   }

//   @override
//   void dispose() {
//     fullNameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     passwordController.dispose();
//     confirmPasswordController.dispose();
//     super.dispose();
//   }

//   bool _validate() {
//     if (fullNameController.text.isEmpty ||
//         emailController.text.isEmpty ||
//         phoneController.text.isEmpty ||
//         passwordController.text.isEmpty ||
//         confirmPasswordController.text.isEmpty) {
//       showCustomDialog(
//         context,
//         title: 'Error',
//         message: 'Please fill in all fields',
//         isSuccess: false,
//         onPressed: () => Navigator.pop(context),
//       );
//       return false;
//     }

//     if (passwordController.text != confirmPasswordController.text) {
//       showCustomDialog(
//         context,
//         title: 'Error',
//         message: 'Passwords do not match',
//         isSuccess: false,
//         onPressed: () => Navigator.pop(context),
//       );
//       return false;
//     }

//     if (passwordController.text.length < 6) {
//       showCustomDialog(
//         context,
//         title: 'Error',
//         message: 'Password must be at least 6 characters',
//         isSuccess: false,
//         onPressed: () => Navigator.pop(context),
//       );
//       return false;
//     }

//     return true;
//   }

//   void _onContinue() {
//     if (_validate()) {
//       context.read<SignUpCubit>().registerCustomer(
//         CustomerSignUpRequest(
//           fullName: fullNameController.text.trim(),
//           email: emailController.text.trim(),
//           phone: phoneController.text.trim(),
//           password: passwordController.text.trim(),
//           confirmPassword: confirmPasswordController.text.trim(),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: BlocConsumer<SignUpCubit, SignUpState>(
//         listener: (context, state) {
//           if (state is SignUpLoading) {
//             showDialog(
//               context: context,
//               barrierDismissible: false,
//               builder: (_) => centeredCupertinoLoader(color: AppColors.white),
//             );
//           } else if (state is SignUpSuccess) {
//             if (Navigator.canPop(context)) Navigator.pop(context);
//             Navigator.pushNamedAndRemoveUntil(
//               context,
//               Routes.signUpConfirmation,
//               (route) => false,
//               arguments: state.email,
//             );
//           } else if (state is SignUpFailure) {
//             if (Navigator.canPop(context)) Navigator.pop(context);
//             showCustomDialog(
//               context,
//               title: 'Error',
//               message: state.error,
//               isSuccess: false,
//               onPressed: () => Navigator.pop(context),
//             );
//           }
//         },
//         builder: (context, state) {
//           return SafeArea(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 24.0,
//                 vertical: 24,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 20),
//                   const Text('Customer Sign Up', style: AppTextStyles.Title),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'Create a customer account',
//                     style: AppTextStyles.Subtitle,
//                   ),
//                   const SizedBox(height: 24),

//                   CustomTextFormField(
//                     hintText: 'Full name',
//                     controller: fullNameController,
//                     prefixIcon: AppImages.person,
//                   ),
//                   const SizedBox(height: 12),
//                   CustomTextFormField(
//                     hintText: 'Email',
//                     controller: emailController,
//                     prefixIcon: AppImages.email,
//                   ),
//                   const SizedBox(height: 12),
//                   CustomTextFormField(
//                     hintText: 'Phone',
//                     controller: phoneController,
//                     prefixIcon: AppImages.phone,
//                   ),
//                   const SizedBox(height: 12),
//                   CustomTextFormField(
//                     hintText: 'Password',
//                     controller: passwordController,
//                     prefixIcon: AppImages.lock,
//                     isObsecureText: true,
//                   ),
//                   const SizedBox(height: 12),
//                   CustomTextFormField(
//                     hintText: 'Confirm Password',
//                     controller: confirmPasswordController,
//                     prefixIcon: AppImages.lock,
//                     isObsecureText: true,
//                   ),

//                   const SizedBox(height: 24),
//                   CustomButton(text: 'Continue', onPressed: _onContinue),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
