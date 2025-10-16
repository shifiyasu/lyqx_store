import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/head_line_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/logic/auth/auth_cubit.dart';
import 'package:lyqx_store/services/di/injection.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const routeName = '/login-screen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  // Focus nodes
  final FocusNode _usernameFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  final double kFieldHeight = 56;
  final Color kFieldBackgroundColor = Color(0xFFF7F8F9);
  final Color kFieldBorderColor = Color(0xFFE8ECF4);
  final double kFieldBorderRadius = 8;
  final EdgeInsets kFieldPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 0,
  );

  InputDecoration buildInputDecoration({
    required String hintText,
    Widget? suffixIcon,
    FontFamilyType fontFamilyType = FontFamilyType.urbanist,
    double fontSize = 15,
    FontWeight fontWeight = FontWeight.w500, // Medium
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontFamily: fontFamilyType.name,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: Colors.grey.shade500,
      ),
      filled: true,
      fillColor: kFieldBackgroundColor,
      contentPadding: kFieldPadding,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kFieldBorderRadius),
        borderSide: BorderSide(color: kFieldBorderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kFieldBorderRadius),
        borderSide: BorderSide(color: kFieldBorderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kFieldBorderRadius),
        borderSide: BorderSide(color: kFieldBorderColor, width: 1.5),
      ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _usernameFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final isLoggedIn = await getIt<AuthCubit>().login(
      username: _usernameController.text,
      password: _passwordController.text,
    );
    if (!mounted) {
      return;
    }
    if (isLoggedIn) {
      context.go('/');
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          child: Container(
            margin: EdgeInsets.only(left: 22),
            child: SvgPicture.asset(
              'assets/icons/back.svg',
              height: 19,
              width: 19,
            ),
          ),
          onTap: () {},
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 28),
            HeadLineText(
              text: 'Welcome back! Glad \nto see you, Again!',
              fontFamilyType: FontFamilyType.urbanist,
              fontSize: 30,
              maxLines: 2,
            ),
            SizedBox(height: 40),
            Form(
              autovalidateMode: AutovalidateMode.onUnfocus,
              key: _formKey,
              child: Column(
                children: [
                  // Username
                  SizedBox(
                    height: kFieldHeight,
                    child: TextFormField(
                      controller: _usernameController,
                      focusNode: _usernameFocus,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) {
                        _passwordFocus.requestFocus();
                      },
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Urbanist',
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: buildInputDecoration(
                        hintText: 'Enter your username',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Username cannot be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Password
                  SizedBox(
                    height: kFieldHeight,
                    child: TextFormField(
                      controller: _passwordController,
                      focusNode: _passwordFocus,
                      textInputAction: TextInputAction.done,
                      obscureText: _obscurePassword,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Urbanist',
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: buildInputDecoration(
                        hintText: 'Enter your password',
                        suffixIcon: IconButton(
                          icon: SvgPicture.asset(
                            'assets/icons/eye.svg',
                            colorFilter: ColorFilter.mode(
                              _obscurePassword
                                  ? Colors.black
                                  : const Color(0xFFCBCBD4),
                              BlendMode.srcIn,
                            ),
                          ),
                          onPressed: _togglePasswordVisibility,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password cannot be empty';
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _submit(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      return state is AuthLoading
                          ? const Center(child: CircularProgressIndicator())
                          : CustomButton(label: 'Login', onPressed: _submit);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
