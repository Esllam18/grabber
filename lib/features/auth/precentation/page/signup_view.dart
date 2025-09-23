import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/functions/validators.dart';
import 'package:grabber/core/router/route_names.dart';
import 'package:grabber/core/utils/responsive_helper.dart';
import 'package:grabber/core/widgets/custom_button.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/core/widgets/custom_text_form_field.dart';
import 'package:grabber/features/auth/cubit/auth_cubit.dart';
import 'package:grabber/features/auth/cubit/auth_state.dart';
import 'package:image_picker/image_picker.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key, this.prefilledPhone});
  final String? prefilledPhone;

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  File? _profileImage;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.prefilledPhone != null) {
      _phoneController.text = widget.prefilledPhone!;
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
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
        } else if (state is SignUpSuccess) {
          GoRouter.of(context).pushReplacement(RouteNames.login);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: CustomText(
            txt: 'Sign Up',
            color: Colors.white,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
          backgroundColor: AppColors.primary,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: responsive.setWidth(60),
                    backgroundColor: Colors.grey[200],
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!)
                        : null,
                    child: _profileImage == null
                        ? Icon(
                            Icons.camera_alt,
                            size: responsive.setFont(40),
                            color: Colors.green,
                          )
                        : null,
                  ),
                ),
                SizedBox(height: 24.h),
                CustomTextFormField(
                  controller: _firstNameController,
                  label: "First Name",
                  hint: "Enter your first name",
                  prefixIcon: Icons.person,
                  validator: Validators.validateName,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: _lastNameController,
                  label: "Last Name",
                  hint: "Enter your last name",
                  prefixIcon: Icons.person_outline,
                  validator: Validators.validateName,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: _phoneController,
                  label: "Phone Number",
                  hint: "Enter your phone",
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icons.phone,
                  validator: Validators.validatePhone,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: _addressController,
                  label: "Address",
                  hint: "Enter your address",
                  maxLines: 3,
                  prefixIcon: Icons.home,
                  validator: Validators.validateAddress,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: _emailController,
                  label: "Email",
                  hint: "example@mail.com",
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email,
                  validator: Validators.validateEmail,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: _passwordController,
                  label: "Password",
                  hint: "Enter your password",
                  obscureText: true,
                  prefixIcon: Icons.lock,
                  suffixIcon: Icons.visibility,
                  validator: Validators.validatePassword,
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
                                txt: 'Sign Up',
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            if (_profileImage == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please select a profile image',
                                  ),
                                ),
                              );
                              return;
                            }
                            context.read<AuthCubit>().signUp(
                              profileImage: _profileImage!,
                              email: _emailController.text,
                              password: _passwordController.text,
                              name:
                                  '${_firstNameController.text} ${_lastNameController.text}',
                              phone: _phoneController.text,
                              additionalInfo: _addressController.text,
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
                    GoRouter.of(context).push(RouteNames.login);
                  },
                  child: Text(
                    'Already have an account? Login',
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
