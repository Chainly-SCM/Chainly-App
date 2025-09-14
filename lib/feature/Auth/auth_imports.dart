import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/personal_info_validator.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/feature/Auth/data/models/Signup/sign_up_request_model.dart';
import 'package:chainly/feature/Auth/data/models/otp/otp_request.dart';
import 'package:chainly/feature/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:chainly/feature/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import 'package:chainly/feature/Auth/presentation/widgets/dialogs_handler.dart';
import 'package:chainly/feature/Auth/presentation/widgets/forget_password_form.dart';
import 'package:chainly/feature/Auth/presentation/widgets/password_filelds.dart';
import 'package:chainly/feature/Auth/presentation/widgets/personal_info_fields.dart';
import 'package:chainly/feature/Auth/presentation/widgets/summary_card.dart';
import 'package:email_validator/email_validator.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';



import 'package:flutter/gestures.dart';

import 'package:pinput/pinput.dart';
//Intro Screens
//part 'presentation/Intro/welcome_screen.dart';
//part 'presentation/Intro/signup_role.dart';
//Sign Up Screens

part 'presentation/SignUp/signup_confirmation.dart';
part 'presentation/SignUp/signup_personal_info.dart';
part 'presentation/SignUp/signup_location_screen.dart';
part 'presentation/SignUp/otp_screen.dart';

//login screens
//part 'presentation/Login/login_screen.dart';
//forgot password screens
part 'presentation/Forget_Password/forget_pass_screen.dart';

// Auth Widgets
part 'presentation/widgets/custom_stepper.dart';
part 'presentation/widgets/custom_auth_text.dart';
part 'presentation/widgets/custom_button.dart';
part 'presentation/widgets/otp_input_field.dart';
part 'presentation/SignUp/personal_info_form.dart';
part 'presentation/widgets/remember_me_row.dart';
part 'presentation/widgets/role_option.dart';
part 'presentation/widgets/signUp_Header.dart';

part 'presentation/widgets/location_search_bar.dart';
part 'presentation/widgets/location_address_card.dart';
