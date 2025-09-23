import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grabber/core/consts/app_assets.dart';

import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/functions/validators.dart';
import 'package:grabber/core/router/route_names.dart';
import 'package:grabber/core/utils/responsive_helper.dart';
import 'package:grabber/core/widgets/custom_button.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/core/widgets/custom_text_form_field.dart';
import 'package:grabber/features/auth/cubit/auth_cubit.dart';
import 'package:grabber/features/auth/cubit/auth_state.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _phoneController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        } else if (state is PhoneVerificationInitiated) {
          GoRouter.of(context).pushNamed(
            RouteNames.otp,
            extra: {
              'phone': _phoneController.text,
              'verificationId': state.verificationId,
            },
          );
        }
      },
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AppImages.logo,
                  height: responsive.setHeight(81),
                  width: responsive.setWidth(180),
                ),
                SizedBox(height: 40.h),
                CustomText(
                  txt: 'Login',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
                SizedBox(height: 8.h),
                CustomText(
                  txt: 'Enter your phone number to login',
                  fontSize: 16.sp,
                  color: AppColors.grey,
                ),
                SizedBox(height: 32.h),
                CustomTextFormField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  hint: 'Enter your phone number',
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icons.phone,
                  validator: Validators.validatePhone,
                ),
                SizedBox(height: 24.h),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        backgroundColor: AppColors.primary,
                        content: state is AuthLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : CustomText(
                                txt: 'Send OTP',
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthCubit>().initiatePhoneVerification(
                              _phoneController.text,
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
                SizedBox(height: 16.h),
                TextButton(
                  onPressed: () {
                    GoRouter.of(context).push(RouteNames.signUp);
                  },
                  child: Text(
                    'Don\'t have an account? Sign Up',
                    style: TextStyle(color: AppColors.primary, fontSize: 14.sp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
