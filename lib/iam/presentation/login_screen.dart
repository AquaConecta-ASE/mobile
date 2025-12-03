import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_iot/shared/widgets/app_logo.dart';
import 'package:mobile_iot/shared/widgets/app_button.dart';
import 'package:mobile_iot/iam/presentation/widgets/app_welcome_section.dart';
import 'package:mobile_iot/iam/presentation/bloc/bloc.dart';
import '../../shared/widgets/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../../main.dart';

/// A screen that handles user authentication via Auth0.
///
/// This screen provides a simple login interface with a single button
/// that initiates the Auth0 authentication flow. After successful login,
/// users are redirected to the main app dashboard.
///
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

/// The state class for the LoginScreen widget.
/// 
/// This class manages the login state and handles Auth0 authentication.
/// The authentication logic is handled by the AuthBloc following the BLoC
/// pattern for clean separation of concerns.
///
class _LoginScreenState extends State<LoginScreen> {

  /// Handles the Auth0 login authentication process.
  ///
  /// This method dispatches a login event to the AuthBloc
  /// to initiate the Auth0 authentication flow.
  void _handleLogin() {
    context.read<LoginBloc>().add(const SignInWithAuth0Event());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginState>(
      // Listen for state changes to handle side effects (like navigation)
      listener: (context, state) {
        if (state is AuthSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.loginSuccessful),
              backgroundColor: AppColors.primaryBlue,
            ),
          );
          Navigator.pushReplacementNamed(context, '/dashboard');
        } else if (state is AuthErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      // Build the UI based on the current state
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.lightGray,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Language switcher aligned to the right
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            _buildLanguageDropdown(context),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // App logo section
                        const AppLogo(fontSize: 36),
                        const SizedBox(height: 60),
                        // Welcome message section
                        AppWelcomeSection(
                          title: AppLocalizations.of(context)!.welcomeBack,
                          subtitle: AppLocalizations.of(context)!.loginToYourAccount,
                        ),
                        const SizedBox(height: 60),
                        // Sign in button
                        _buildSignInButton(state),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Builds the sign in button.
  ///
  /// This method creates an AppButton widget that handles the Auth0
  /// login operation. The button adapts its behavior based on the current
  /// authentication state:
  /// - Shows loading indicator during authentication
  /// - Disables button during loading to prevent multiple submissions
  ///
  /// Parameters:
  /// - [state]: The current authentication state from AuthBloc
  /// 
  /// Returns an AppButton widget for signing in with appropriate state handling.
  Widget _buildSignInButton(LoginState state) {
    final isLoading = state is AuthLoadingState;
    return AppButton(
      text: AppLocalizations.of(context)!.signIn,
      onPressed: isLoading ? null : _handleLogin,
      isLoading: isLoading,
    );
  }

  Widget _buildLanguageDropdown(BuildContext context) {
    Locale currentLocale = Localizations.localeOf(context);
    return DropdownButton<Locale>(
      value: currentLocale.languageCode == 'es' ? const Locale('es') : const Locale('en'),
      icon: const Icon(Icons.language, color: Colors.blue),
      underline: Container(height: 0),
      onChanged: (Locale? newLocale) {
        if (newLocale != null) {
          AquaConectaAppState.changeLocale(newLocale);
        }
      },
      items: [
        DropdownMenuItem(
          value: const Locale('en'),
          child: Text('English'),
        ),
        DropdownMenuItem(
          value: const Locale('es'),
          child: Text('Español'),
        ),
      ],
    );
  }
}
