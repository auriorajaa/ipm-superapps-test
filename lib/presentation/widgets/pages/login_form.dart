import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing_project/presentation/bloc/login/login_bloc.dart';
import 'package:testing_project/presentation/bloc/login/login_event.dart';
import 'package:testing_project/presentation/bloc/login/login_state.dart';
import 'package:testing_project/presentation/widgets/login/custom_text_field.dart';
import 'package:testing_project/presentation/widgets/login/face_id_button.dart';
import 'package:testing_project/presentation/widgets/login/login_button.dart';
import 'package:testing_project/presentation/widgets/login/login_header.dart';
import 'package:testing_project/utils/responsive_helper.dart';

class LoginForm extends StatefulWidget {
  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    _emailController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
    _validateForm();
  }

  @override
  void dispose() {
    _emailController.removeListener(_validateForm);
    _passwordController.removeListener(_validateForm);
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateForm() {
    final bool currentValidity =
        _emailController.text.isNotEmpty && _passwordController.text.isNotEmpty;
    if (currentValidity != _isFormValid) {
      setState(() {
        _isFormValid = currentValidity;
      });
    }
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      context.read<LoginBloc>().add(
        LoginButtonPressed(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final responsive = ResponsiveHelper(
      screenWidth: size.width,
      screenHeight: size.height,
    );
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        final isLoading = state is LoginLoading;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: Stack(
            children: [
              // Artboard - absolutely fixed at bottom, never moves
              if (size.height > 700)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Image.asset(
                      'assets/images/artboard.png',
                      height: responsive.getVerticalSpacing(150),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
              // Main Content
              Column(
                children: [
                  // Header
                  const LoginHeader(),
                  // App description
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: responsive.horizontalPadding,
                    ),
                    child: Text(
                      'Integrated Performance Measurement Super Apps',
                      style: TextStyle(
                        fontSize: responsive.titleFontSize,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                    ),
                  ),
                  SizedBox(height: responsive.getVerticalSpacing(20)),
                  // Scrollable form area - hanya bagian ini yang bisa scroll
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: responsive.horizontalPadding,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Login text dan welcome message
                            Text(
                              "Login",
                              style: TextStyle(
                                fontSize: responsive.headingFontSize,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: responsive.getVerticalSpacing(4)),
                            Text(
                              "Selamat datang kembali di aplikasi",
                              style: TextStyle(
                                fontSize: responsive.bodyFontSize,
                                color: Colors.grey[600],
                              ),
                            ),
                            SizedBox(height: responsive.getVerticalSpacing(24)),
                            // Form
                            Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  // Email field
                                  CustomTextField(
                                    controller: _emailController,
                                    labelText: "email",
                                    hintText: "enter your email",
                                    fontSize: responsive.inputFontSize,
                                    enabled: !isLoading,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter your email";
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(
                                    height: responsive.getVerticalSpacing(16),
                                  ),
                                  // Password field
                                  CustomTextField(
                                    controller: _passwordController,
                                    labelText: "password",
                                    hintText: "enter your password",
                                    fontSize: responsive.inputFontSize,
                                    enabled: !isLoading,
                                    obscureText: _obscurePassword,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        size: responsive.iconSize * 0.8,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter your password";
                                      }
                                      if (value.length < 6) {
                                        return "Password must be at least 6 characters";
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(
                                    height: responsive.getVerticalSpacing(28),
                                  ),
                                  // Login button dan Face ID button
                                  Row(
                                    children: [
                                      Expanded(
                                        child: LoginButton(
                                          onPressed: _onLoginPressed,
                                          isLoading: isLoading,
                                          isEnabled: _isFormValid,
                                          buttonHeight: responsive.buttonHeight,
                                          buttonFontSize:
                                              responsive.buttonFontSize,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      FaceIdButton(
                                        onTap: () {
                                          // TODO: Implement biometric authentication
                                        },
                                        size: responsive.faceIdButtonSize,
                                        iconSize: responsive.iconSize,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 24),
                                ],
                              ),
                            ),
                            // Tambahkan padding bottom untuk keyboard
                            SizedBox(
                              height: MediaQuery.of(context).viewInsets.bottom,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
