import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:go_router/go_router.dart';

import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/router/route_names.dart';
import 'package:grabber/core/utils/responsive_helper.dart';
import 'package:grabber/core/widgets/custom_button.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/features/auth/cubit/auth_cubit.dart';
import 'package:grabber/features/auth/cubit/auth_state.dart';

class OtpView extends StatefulWidget {
  final String phone;
  final String verificationId;

  const OtpView({super.key, required this.phone, required this.verificationId});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  String _otpCode = '';

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        } else if (state is PhoneVerificationSuccess) {
          GoRouter.of(context).pushReplacement(RouteNames.home);
        } else if (state is AuthError &&
            state.message.contains('User profile not found')) {
          GoRouter.of(context).push(RouteNames.signUp);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: CustomText(
            txt: 'Verify OTP',
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              GoRouter.of(context).pop();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: AppColors.white,
              size: responsive.setFont(20),
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                txt: 'Verification',
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              SizedBox(height: 8.h),
              CustomText(
                txt: 'Enter the OTP sent to ${widget.phone}',
                fontSize: 16.sp,
                color: AppColors.grey,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32.h),
              OtpTextField(
                numberOfFields: 6,
                borderRadius: BorderRadius.circular(12.r),
                showFieldAsBox: true,
                disabledBorderColor: AppColors.grey,
                focusedBorderColor: AppColors.primary,
                textStyle: TextStyle(fontSize: 18.sp, color: AppColors.primary),
                keyboardType: TextInputType.number,
                autoFocus: true,
                onCodeChanged: (String code) {
                  setState(() {
                    _otpCode = code;
                  });
                },
                onSubmit: (String verificationCode) {
                  if (verificationCode.length == 6 &&
                      RegExp(r'^\d{6}$').hasMatch(verificationCode)) {
                    context.read<AuthCubit>().verifyOtp(
                      widget.verificationId,
                      verificationCode,
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('OTP must be 6 digits')),
                    );
                  }
                },
              ),
              SizedBox(height: 24.h),
              BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      backgroundColor: AppColors.primary,
                      content: state is AuthLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : CustomText(
                              txt: 'Verify',
                              fontSize: 18.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      onPressed: () {
                        if (_otpCode.length == 6 &&
                            RegExp(r'^\d{6}$').hasMatch(_otpCode)) {
                          context.read<AuthCubit>().verifyOtp(
                            widget.verificationId,
                            _otpCode,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('OTP must be 6 digits'),
                            ),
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
                  context.read<AuthCubit>().initiatePhoneVerification(
                    widget.phone,
                  );
                },
                child: CustomText(
                  txt: 'Resend OTP',
                  color: AppColors.primary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
