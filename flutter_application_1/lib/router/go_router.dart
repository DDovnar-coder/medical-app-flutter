import 'package:flutter_application_1/data/doctors_data.dart';
import 'package:flutter_application_1/screens/add_card_screen.dart';
import 'package:flutter_application_1/screens/booking_screen.dart';
import 'package:flutter_application_1/screens/calendar_screen.dart';
import 'package:flutter_application_1/screens/cancel_appointment_screen.dart';
import 'package:flutter_application_1/screens/chat_screen.dart';
import 'package:flutter_application_1/screens/doctors_favorite_screen.dart';
import 'package:flutter_application_1/screens/doctors_male_screen.dart';
import 'package:flutter_application_1/screens/doctors_rating_screen.dart';
import 'package:flutter_application_1/screens/doctors_screen.dart';
import 'package:flutter_application_1/screens/help_screen.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/login_screen.dart';
import 'package:flutter_application_1/screens/main_profile_screen.dart';
import 'package:flutter_application_1/screens/main_screen.dart';
import 'package:flutter_application_1/screens/payment_method_screen.dart';
import 'package:flutter_application_1/screens/payment_result_screen.dart';
import 'package:flutter_application_1/screens/payment_screen.dart';
import 'package:flutter_application_1/screens/peronal_appointment_screen.dart';
import 'package:flutter_application_1/screens/profile_screen.dart';
import 'package:flutter_application_1/screens/register_screen.dart';
import 'package:flutter_application_1/screens/reveiw_screen.dart';
import 'package:flutter_application_1/screens/schedule.dart';
import 'package:flutter_application_1/screens/setpassword.dart';
import 'package:flutter_application_1/screens/settings_notificatioin_screen.dart';
import 'package:flutter_application_1/screens/settings_screen.dart';
import 'package:flutter_application_1/screens/sign-up_screen.dart';
import 'package:flutter_application_1/screens/splash_screen.dart';
import 'package:go_router/go_router.dart';

import '../screens/doctors_female_screen.dart';
import '../screens/doctors_personal_info.dart';
import '../screens/privacy_policy_screen.dart';
import '../screens/settings_password_manager_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash', // Точка входа
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => SplashScreen()),
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(isHello: false),
    ),
    GoRoute(path: '/set-password', builder: (context, state) => SetPassword()),
    GoRoute(path: '/sign-up', builder: (context, state) => SignUpScreen()),
    GoRoute(path: '/register', builder: (context, state) => Register()),

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: 'doctors_info',
                  builder: (context, state) => DoctrosScreen(),
                  routes: [
                    GoRoute(
                      name: 'personal_info',
                      path: 'doctors_personal_info',
                      builder: (context, state) {
                        final extra = state.extra as Doctor;

                        return DoctorsPersonalInfo(doctor: extra);
                      },
                      routes: [
                        // вложенные маршруты
                        GoRoute(
                          path: 'doctors_schedule',
                          name: 'schedule',
                          builder: (context, state) {
                            final extra = state.extra as Doctor;
                            return Schedule(doctor: extra);
                          },
                          routes: [
                            GoRoute(
                              path: 'booking',
                              name: 'book',
                              builder: (context, state) {
                                final extra =
                                    state.extra as Map<String, dynamic>;
                                final doctor = extra['doctor'] as Doctor;
                                final selectedDay =
                                    extra['selectedDay'] as DateTime? ??
                                    DateTime.now();
                                return BookScreen(
                                  doctor: doctor,
                                  selectedDay: selectedDay,
                                );
                              },
                              routes: [
                                GoRoute(
                                  path: 'appointment_screen',
                                  name: 'appointment',
                                  builder: (context, state) {
                                    final extra =
                                        state.extra as Map<String, dynamic>;
                                    final doctor = extra['doctor'] as Doctor;
                                    final time = extra['time'] as DateTime;
                                    return AppointmentScreen(
                                      doctor: doctor,
                                      time: time,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),

                        GoRoute(
                          path: 'doctors_rating',
                          name: 'personal_rating',
                          builder: (context, state) => DoctorsRatingScreen(),
                        ),
                        GoRoute(
                          path: 'doctors_favorite',
                          name: 'personal_favorite',
                          builder: (context, state) => DoctorsFavoriteScreen(),
                        ),
                        GoRoute(
                          path: 'doctors_female',
                          name: 'personal_female',
                          builder: (context, state) {
                            return DoctorsFemale();
                          },
                        ),
                        GoRoute(
                          path: 'doctors_male',
                          name: 'personal_male',
                          builder: (context, index) => DoctorsMale(),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/chat', builder: (context, state) => ChatScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => MainProfileScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/calendar',
              builder: (context, state) => CalendarScreen(),
              routes: [
                GoRoute(
                  path: 'reveiw',
                  name: 'reveiw_screen',
                  builder: (context, state) {
                    final doctor = state.extra as Doctor;
                    return ReveiwScreen(doctor: doctor);
                  },
                  routes: [
                    GoRoute(
                      path: 'cancellation',
                      name: 'cancel_appointment',
                      builder: (context, state) => CancelAppointmentScreen(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/profile/privacy-policy',
      name: 'privacy_policy',
      builder: (context, state) => PrivacyPolicyScreen(),
    ),
    GoRoute(
      path: '/profile/pro',
      name: 'profile_personal',
      builder: (context, state) => ProfileScreen(),
    ),
    GoRoute(
      path: '/profile/settings',
      name: 'profile_settings',
      builder: (context, state) => SettingsScreen(),
      routes: [
        GoRoute(
          path: '/notification',
          name: 'settings_notification',
          builder: (context, state) => SettingsNotificatioinScreen(),
        ),
        GoRoute(
          path: '/settings-password',
          name: 'settings_password',
          builder: (context, state) => SettingsPasswordManagerScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/profile/help',
      name: 'help',
      builder: (context, state) => HelpScreen(),
    ),
    GoRoute(
      path: '/profile/payment',
      name: 'payment',
      builder: (context, state) => PaymentMethodScreen(),
      routes: [
        GoRoute(
          path: 'add-card',
          name: 'add_card',
          builder: (context, state) => AddCardScreen(),
          routes: [
            GoRoute(
              path: 'payment-result',
              name: 'payment_result',
              builder: (context, state) => PaymentScreen(),
              routes: [
                GoRoute(
                  path: 'payment-succeful-result',
                  name: 'payment_succeful',
                  builder: (context, state) => PaymentResultScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
