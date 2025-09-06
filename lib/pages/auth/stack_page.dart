import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:keyboard_actions/keyboard_actions_config.dart';
import 'package:keyboard_actions/keyboard_actions_item.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_bloc.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/core/theme/app_theme.dart';
import 'package:my_college/model/authe/email_verify_model.dart';
import 'package:my_college/model/authe/forgetpass_email_model.dart';
import 'package:my_college/model/authe/login_model.dart';
import 'package:my_college/model/authe/resend_otp_model.dart';
import 'package:my_college/model/authe/reset_password_model.dart';
import 'package:my_college/model/authe/signup_model.dart';
import 'package:my_college/pages/auth/background_content/auth_fields.dart';
import 'package:my_college/pages/auth/background_content/email_verify_background.dart';
import 'package:my_college/pages/auth/background_content/forget_password_background.dart';
import 'package:my_college/pages/auth/background_content/login_fields.dart';
import 'package:my_college/pages/auth/background_content/new_password_background.dart';
import 'package:my_college/pages/auth/background_content/passemail_verify_background.dart';
import 'package:my_college/pages/auth/background_content/signup_fields.dart';
import 'package:my_college/pages/auth/background_content/welcome_background.dart';
import 'package:my_college/pages/auth/container_content/bloc_email_verify_container_content/email_verify_content.dart';
import 'package:my_college/pages/auth/container_content/bloc_forget_password_container_content/forget_password_content.dart';
import 'package:my_college/pages/auth/container_content/bloc_login_container_content/login_content.dart';
import 'package:my_college/pages/auth/container_content/bloc_newpassword_container_content/new_password_content.dart';
import 'package:my_college/pages/auth/container_content/bloc_passemail_verify_containet_content/passemail_verify_content.dart';
import 'package:my_college/pages/auth/container_content/bloc_signup_container_content/signup_content.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/bloc/welcome_content_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/welcome_conten.dart';
import 'package:my_college/services/auth_service.dart';
import 'package:my_college/widget/auth/custom_button.dart';
import 'package:my_college/widget/auth/toggle_button.dart';
import 'package:my_college/widget/home/home/custom_bottom_navbar.dart';
import 'package:my_college/widget/show_overlay_message.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StackPage extends StatefulWidget {
  const StackPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

enum PageState {
  welcome,
  login,
  signup,
  emailVerify,
  forgetPassword,
  passemailVerify,
  newpassword
}

class _WelcomeScreenState extends State<StackPage>
    with TickerProviderStateMixin {
  final FocusNode _emailNode = FocusNode();
  final FocusNode _passwordNode = FocusNode();
  double _targetRotation = 0.0;
  String selectedGovernorate = '';
  String currentEmail = '';
  String passCurrentEmail = '';
   @override
  void dispose() {
    _emailNode.dispose();
    _passwordNode.dispose();
    super.dispose();
  }
  void rotateRight() {
    setState(() {
      _targetRotation = 0.35;
      //_targetRotation = _pageState == PageState.newpassword ? 0.68 : 0.35;
      //_frontImageIndex = (_frontImageIndex + 1) % _frontImages.length;
    });
  }

  void rotateLeft() {
    setState(() {
      _targetRotation = _pageState == PageState.newpassword ? -0.68 : -0.35;
      //_frontImageIndex = (_frontImageIndex - 1) % _frontImages.length;
    });
  }

  PageState _pageState = PageState.welcome;
  String? errorTitle;
  String? errorBody;
  bool isLoginSelected = true;
  bool _obscurePassword = true;
  bool isemailselected = false;

  double get _containerTop {
    switch (_pageState) {
      case PageState.login:
      case PageState.signup:
      case PageState.emailVerify:
      case PageState.forgetPassword:
      case PageState.passemailVerify:
      case PageState.newpassword:
        return 0;
      case PageState.welcome:
      default:
        return 424;
    }
  }

  // KeyboardActionsConfig _buildConfig(BuildContext context) {
  //   return KeyboardActionsConfig(
  //     keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
  //     keyboardBarColor: Colors.grey[200], // لون الشريط فوق الكيبورد
  //     nextFocus: true, // يضيف زر "Next" للتنقل بين الحقول
  //     actions: [
  //       KeyboardActionsItem(focusNode: _emailNode),
  //       KeyboardActionsItem(focusNode: _passwordNode),
  //     ],
  //   );
  // }

  Widget _buildContainerContent() {
    switch (_pageState) {
      case PageState.login:
        return LoginContent(
          onBack: () => setState(() => _pageState = PageState.welcome),
        );

      case PageState.forgetPassword:
        return ForgetPasswordContent(
          onBack: () => setState(() => _pageState = PageState.login),
          targetRotation: _targetRotation,
        );

      case PageState.passemailVerify:
        return PassEmailVerifyContent(
          onBack: () => setState(() {
            rotateLeft();
            _pageState = PageState.forgetPassword;
          }),
          targetRotation: _targetRotation,
        );

      case PageState.newpassword:
        return NewPasswordContent(
          onBack: () => setState(() {
            rotateLeft();
            _pageState = PageState.passemailVerify;
          }),
          targetRotation: _targetRotation,
        );

      case PageState.signup:
        return SignupContent(
          onBack: () => setState(() {
            // isemailselected = false;
            _pageState = PageState.welcome;
          }),
        );

      case PageState.emailVerify:
        return EmailVerifyContent(
          onBack: () => setState(() {
            isemailselected = false;
            _pageState = PageState.signup;
          }),
        );

      case PageState.welcome:
      default:
        return WelcomeContent(
          onLoginTap: () {
            isLoginSelected = true;
            setState(() => _pageState = PageState.login);
          },
          onSignupTap: () {
            isLoginSelected = false;
            setState(() => _pageState = PageState.signup);
          },
        );
    }
  }

  Widget _buildBackgroundContent() {
    final bool isWelcome = _pageState == PageState.welcome;
    final bool isAuth =
        _pageState == PageState.login || _pageState == PageState.signup;

    final bool isemailvirifi = _pageState == PageState.emailVerify;
    final bool isforgetPassword = _pageState == PageState.forgetPassword;
    final bool ispassEmailVerify = _pageState == PageState.passemailVerify;
    final bool isnewPassword = _pageState == PageState.newpassword;

    return Stack(
      children: [
        AnimatedOpacity(
          opacity: isAuth ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          child: IgnorePointer(
            ignoring: !isAuth,
            child: Padding(
              padding: const EdgeInsets.only(top: 380.0, left: 32, right: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: AuthToggleButton(
                          text: 'تسجيل الدخول',
                          isSelected: isLoginSelected,
                          onTap: () {
                            setState(() {
                              isLoginSelected = true;
                              _pageState = PageState.login;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AuthToggleButton(
                          text: 'حساب جديد',
                          isSelected: !isLoginSelected,
                          onTap: () {
                            setState(() {
                              isLoginSelected = false;
                              _pageState = PageState.signup;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  AuthFields(
                    isLoginSelected: isLoginSelected,
                    obscurePassword: _obscurePassword,
                    togglePasswordVisibility: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                    goToForgetPassword: () {
                      setState(() {
                        _targetRotation = 0.0;
                        _pageState = PageState.forgetPassword;
                      });
                    },
                    selectedGovernorate: selectedGovernorate,
                    onGovernorateChanged: (value) {
                      setState(() {
                        selectedGovernorate = value ?? '';
                      });
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: isLoginSelected
                        ? CustomButton(
                            key: ValueKey(_pageState),
                            text: 'تأكيد الأدخال',
                            onPressed: () async {
                              print("***************************");
                              final doctorEmail = LoginFields.doctoremail.text;
                              final result = await AuthService().login(
                                model: LoginModel(
                                  doctoremail: doctorEmail,
                                  password: LoginFields.password.text,
                                ),
                              );

                              if (result != null &&
                                  result["statusCode"] == 422 &&
                                  result["verify"] == false) {
                                showOverlayMessage(
                                  context,
                                  result['title'],
                                  result['body'],
                                  AlertType.error,
                                  onTap: () async {
                                    print("==============1=================");
                                    setState(() {
                                      _pageState = PageState.emailVerify;
                                    });
                                    print("==============2=================");
                                    await AuthService().ResendOTP(
                                      model: ResendOtpModel(
                                        email: doctorEmail,
                                      ),
                                    );
                                    print("==============3=================");
                                  },
                                );
                              }
                              if (result != null) {
                                setState(() {
                                  errorTitle = result['title'];
                                  errorBody = result['body'];
                                });

                                showOverlayMessage(context, errorTitle!,
                                    errorBody!, AlertType.error);

                                return;
                              }

                              getIt
                                  .get<SharedPreferences>()
                                  .setString("key", "value");

                              isemailselected = true;

                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const CustomBottomNavBar()),
                                (route) => false,
                              );
                            })
                        : CustomButton(
                            key: ValueKey(_pageState),
                            text: 'تأكيد الأدخال',
                            onPressed: () async {
                              final email = SignupFields.doctoremail.text;
                              final password = SignupFields.password.text;
                              final governorate = selectedGovernorate;
                              final result = await AuthService().signup(
                                  model: SignupModel(
                                email: email,
                                password: password,
                                governorate: governorate,
                              ));

                              if (result != null) {
                                setState(() {
                                  errorTitle = result['title'];
                                  errorBody = result['body'];
                                });

                                showOverlayMessage(context, errorTitle!,
                                    errorBody!, AlertType.error);

                                return;
                              }
                              showOverlayMessage(
                                  context,
                                  "انشاء الحساب !",
                                  "تم إرسال رمز التحقق إلى بريدك الإلكتروني.",
                                  AlertType.success);

                              isemailselected = true;
                              setState(() {
                                currentEmail = email;
                                _pageState = PageState.emailVerify;
                              });
                            }),
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 900),
          opacity: isemailvirifi ? 1.0 : 0.0,
          child: IgnorePointer(
            ignoring: !isemailselected,
            child: Padding(
              padding: const EdgeInsets.only(top: 380.0, left: 32, right: 32),
              child: EmailVerifyBackground(
                email: currentEmail,
                onConfirmPressed: (otp) async {
                  try {
                    final response = await AuthService().verifyEmail(
                      model: EmailVerifyModel(
                        email: currentEmail,
                        otpCode: otp,
                      ),
                    );

                    if (response != null && response['statusCode'] != 200) {
                      print("***************carmen************");
                      showOverlayMessage(
                        context,
                        response['title'] ?? "خطأ",
                        response['body'] ?? "حدث خطأ ما أثناء التحقق",
                        AlertType.error,
                      );
                      print("***************carmen 2 ************");
                      return;
                    }

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CustomBottomNavBar()),
                      (route) => false,
                    );
                  } catch (e) {
                    print('Error verifying email: $e');
                    showOverlayMessage(
                      context,
                      "خطأ",
                      "حدث خطأ أثناء التحقق. حاول مجددًا.",
                      AlertType.error,
                    );
                  }
                },
              ),
            ),
          ),
        ),
        AnimatedOpacity(
            opacity: isforgetPassword ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 400),
            child: IgnorePointer(
              ignoring: !isforgetPassword,
              child: Padding(
                padding: const EdgeInsets.only(top: 528.3, left: 32, right: 32),
                child: ForgetPasswordBackground(
                  onConfirm: () async {
                    final email = ForgetPasswordBackground.doctoremail.text;
                    final result = await AuthService().forgetPasswordEmail(
                      model: ForgetpassEmailModel(
                        email: email,
                      ),
                    );
                    if (result != null) {
                      setState(() {
                        errorTitle = result['title'];
                        errorBody = result['body'];
                      });

                      showOverlayMessage(
                          context, errorTitle!, errorBody!, AlertType.error);

                      return;
                    }
                    rotateRight();

                    getIt.get<SharedPreferences>().setString("key", "value");

                    setState(() {
                      passCurrentEmail = email;
                      _pageState = PageState.passemailVerify;
                    });
                  },
                ),
              ),
            )),
        AnimatedOpacity(
            duration: const Duration(milliseconds: 900),
            opacity: ispassEmailVerify ? 1.0 : 0.0,
            curve: Curves.easeInOut,
            child: IgnorePointer(
              ignoring: !ispassEmailVerify,
              child: Padding(
                padding: const EdgeInsets.only(top: 528.3, left: 32, right: 32),
                child: PassEmailVerifyCode(
                  email: passCurrentEmail,
                  onConfirmPressed: (otp) async {
                    try {
                      final response =
                          await AuthService().forgetPasswordEmailVerify(
                              model: EmailVerifyModel(
                        otpCode: otp,
                        email: passCurrentEmail,
                      ));
                      if (response != null && response['statusCode'] != 200) {
                        print("***************carmen************");
                        showOverlayMessage(
                          context,
                          response['title'] ?? "خطأ",
                          response['body'] ?? "حدث خطأ ما أثناء التحقق",
                          AlertType.error,
                        );
                        print("***************carmen 2 ************");
                        return;
                      }
                      setState(() {
                        rotateRight();
                        _pageState = PageState.newpassword;
                      });
                    } catch (e) {
                      print('Error verifying email: $e');
                      showOverlayMessage(
                        context,
                        "خطأ",
                        "حدث خطأ أثناء التحقق. حاول مجددًا.",
                        AlertType.error,
                      );
                    }
                  },
                ),
              ),
            )),
        AnimatedOpacity(
            duration: const Duration(milliseconds: 900),
            opacity: isnewPassword ? 1.0 : 0.0,
            curve: Curves.easeInOut,
            child: IgnorePointer(
              ignoring: !isnewPassword,
              child: Padding(
                padding: const EdgeInsets.only(top: 506.3, left: 32, right: 32),
                child: NewPasswordBackground(
                  obscurePassword: _obscurePassword,
                  onToggleVisibility: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  onSubmit: () async {
                    try {
                      final response = await AuthService().resetPassword(
                          model: ResetPasswordModel(
                              email: passCurrentEmail,
                              passwordConfirmation: NewPasswordBackground
                                  .passwordConfirmation.text,
                              password: NewPasswordBackground.password.text));
                      if (response != null && response['statusCode'] != 200) {
                        print("***************carmen************");
                        showOverlayMessage(
                          context,
                          response['title'] ?? "خطأ",
                          response['body'] ?? "حدث خطأ ما أثناء التحقق",
                          AlertType.error,
                        );
                        print("***************carmen 2 ************");
                        return;
                      }
                      setState(() {
                        _pageState = PageState.login;
                      });
                    } catch (e) {
                      print('Error verifying email: $e');
                      showOverlayMessage(
                        context,
                        "خطأ",
                        "حدث خطأ أثناء التحقق. حاول مجددًا.",
                        AlertType.error,
                      );
                    }
                  },
                ),
              ),
            )),
        AnimatedOpacity(
          opacity: isWelcome ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          child: IgnorePointer(
            ignoring: !isWelcome,
            child: const WelcomeBackground(),
          ),
        ),
      ],
    );
  }
KeyboardActionsConfig _buildConfig(BuildContext context) {
    return KeyboardActionsConfig(
      keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
      keyboardBarColor: Colors.grey[200], // لون الشريط فوق الكيبورد
      nextFocus: true, // يضيف زر "Next" للتنقل بين الحقول
      actions: [
        KeyboardActionsItem(focusNode: _emailNode),
        KeyboardActionsItem(focusNode: _passwordNode),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: KeyboardActions(
        config: _buildConfig(context),
        child: Stack(
          children: [
            _buildBackgroundContent(),
            BlocBuilder<ThemeBloc, ThemeData>(
              builder: (context, state) {
                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeInOut,
                  left: 0,
                  right: 0,
                  top: _containerTop,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeInOut,
                    height: _pageState == PageState.welcome ||
                            _pageState == PageState.signup ||
                            _pageState == PageState.login ||
                            _pageState == PageState.emailVerify
                        ? 333
                        : 490,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: state == AppTheme.darkTheme
                          ? Theme.of(context).primaryColorDark
                          : _pageState == PageState.welcome ||
                                  _pageState == PageState.signup ||
                                  _pageState == PageState.login ||
                                  _pageState == PageState.emailVerify
                              ? Theme.of(context).primaryColor
                              : const Color(0xffE2F4FC),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: BlocProvider(
                      create: (_) => WelcomeBloc(),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        switchInCurve: Curves.easeInOut,
                        switchOutCurve: Curves.easeInOut,
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        child: SizedBox(
                          key: ValueKey(_pageState),
                          height: _pageState == PageState.welcome ||
                                  _pageState == PageState.signup ||
                                  _pageState == PageState.login ||
                                  _pageState == PageState.emailVerify
                              ? 338
                              : 490,
                          child: SingleChildScrollView(
                            physics: const NeverScrollableScrollPhysics(),
                            child: _buildContainerContent(),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
