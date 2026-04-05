import 'dart:ui';
import 'package:daleelak/features/auth/presentation/forms/form_group_sign_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(),
      ),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم إنشاء الحساب بنجاح!')),
            );
            context.go('/signin');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: colorScheme.error,
              ),
            );
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      colorScheme.primaryContainer.withAlpha(200),
                      colorScheme.surface,
                      colorScheme.secondaryContainer.withAlpha(150),
                    ],
                  ),
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: ReactiveForm(
                    formGroup: formUp,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Lottie.asset(
                          'assets/animations/Login.json',
                          width: 250,
                          height: 250,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.search_off_rounded,
                            size: 150,
                            color: theme.primaryColor.withOpacity(0.2),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'إنشاء حساب جديد',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'انضم إلينا واستكشف أفضل الأماكن في سوريا',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 30),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                            child: Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.black.withAlpha(40)
                                    : Colors.white.withAlpha(120),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: colorScheme.outline.withAlpha(60),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ReactiveTextField<String>(
                                          formControlName: 'firstName',
                                          decoration: const InputDecoration(
                                            labelText: 'الاسم الأول',
                                            prefixIcon: Icon(
                                              Icons.person_outline,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: ReactiveTextField<String>(
                                          formControlName: 'lastName',
                                          decoration: const InputDecoration(
                                            labelText: 'الكنية',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  ReactiveTextField<String>(
                                    formControlName: 'email',
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: const InputDecoration(
                                      labelText: 'البريد الإلكتروني',
                                      hintText: 'example@mail.com',
                                      prefixIcon: Icon(Icons.email_outlined),
                                    ),
                                    validationMessages: {
                                      ValidationMessage.required: (_) =>
                                          'الحقل مطلوب',
                                      ValidationMessage.email: (_) =>
                                          'البريد غير صحيح',
                                    },
                                  ),
                                  const SizedBox(height: 20),

                                  ReactiveValueListenableBuilder<bool>(
                                    formControlName: 'showPassword',
                                    builder: (context, control, child) {
                                      final isVisible = control.value ?? false;
                                      return ReactiveTextField<String>(
                                        formControlName: 'password',
                                        obscureText: !isVisible,
                                        decoration: InputDecoration(
                                          labelText: 'كلمة المرور',
                                          prefixIcon: const Icon(
                                            Icons.lock_outline,
                                          ),
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              isVisible
                                                  ? Icons
                                                        .visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                            ),
                                            onPressed: () =>
                                                control.value = !isVisible,
                                          ),
                                        ),
                                        validationMessages: {
                                          ValidationMessage.required: (_) =>
                                              'الحقل مطلوب',
                                          ValidationMessage.minLength: (_) =>
                                              '6 أحرف على الأقل',
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),

                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {
                            final isLoading = state is AuthLoading;
                            return Container(
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary.withAlpha(80),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        if (formUp.valid) {
                                          context.read<AuthCubit>().signUp(
                                            email: formUp
                                                .control('email')
                                                .value,
                                            password: formUp
                                                .control('password')
                                                .value,
                                            firstName: formUp
                                                .control('firstName')
                                                .value,
                                            lastName: formUp
                                                .control('lastName')
                                                .value,
                                          );
                                        } else {
                                          formUp.markAllAsTouched();
                                        }
                                      },
                                child: isLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        'إنشاء الحساب',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('لديك حساب بالفعل ؟'),
                            TextButton(
                              onPressed: () => context.go('/signin'),
                              child: const Text('سجل دخولك'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
