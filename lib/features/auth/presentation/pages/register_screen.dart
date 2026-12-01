import 'package:evently_app_abbas/core/sources/assets_manager.dart';
import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/core/sources/validator.dart';
import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:evently_app_abbas/core/widgets/custom_elevted_button.dart';
import 'package:evently_app_abbas/core/widgets/custom_text_form_field.dart';
import 'package:evently_app_abbas/core/widgets/cutom_text_button.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_state.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController passwordConfirmationController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    passwordConfirmationController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    passwordConfirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated &&
            state.successMessage != null) {
          ToastHelper.showSuccess(state.successMessage!);
          Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
        } else if (state.status == AuthStatus.error &&
            state.errorMessage != null) {
          ToastHelper.showError(state.errorMessage!);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      ImageAssets.eventlyLogo,
                      color: Theme.of(context).primaryColor,
                    ),
                    Text(
                      AppLocalizations.of(context)!.createYourAccount,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      validator: Validator.validateName,
                      controller: nameController,
                      hintText: AppLocalizations.of(context)!.enterYourName,
                      prefixIcon: const Icon(Icons.person),
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      validator: Validator.validateEmail,
                      controller: emailController,
                      hintText: AppLocalizations.of(context)!.enterYourEmail,
                      prefixIcon: const Icon(Icons.email),
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      validator: Validator.validatePassword,
                      controller: passwordController,
                      isObscured: true,
                      hintText: AppLocalizations.of(context)!.enterYourPassword,
                      prefixIcon: const Icon(Icons.lock),
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      validator: (input) {
                        if (input != passwordController.text) {
                          return AppLocalizations.of(
                            context,
                          )!.passwordDoesNotMatch;
                        }
                        return null;
                      },
                      controller: passwordConfirmationController,
                      hintText: AppLocalizations.of(
                        context,
                      )!.enterYourPasswordConfirmation,
                      isObscured: true,
                      prefixIcon: const Icon(Icons.lock),
                    ),
                    const SizedBox(height: 52),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        if (state.status == AuthStatus.loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return CustomElevatedButton(
                          title: AppLocalizations.of(context)!.signUp,
                          onPress: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              context.read<AuthCubit>().register(
                                    nameController.text.trim(),
                                    emailController.text.trim(),
                                    passwordController.text,
                                  );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.alreadyHaveAnAccount,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        CustomTextButton(
                          text: AppLocalizations.of(context)!.login,
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              RoutesManager.login,
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    OutlinedButton(
                      onPressed: () =>
                          context.read<AuthCubit>().loginWithGoogle(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: ColorsManager.darkBlue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.all(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(ImageAssets.googleDark),
                          const SizedBox(width: 24),
                          const Text(
                            'SignUp With Google',
                            style: TextStyle(color: ColorsManager.blue),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
