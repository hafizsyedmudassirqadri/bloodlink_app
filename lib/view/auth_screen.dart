import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'signup_screen.dart';
import '../core/responsive.dart';
import '../widgets/theme_toggle.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Widget> screens = [
      LoginScreen(),
      SignupScreen(),
    ];

    return DefaultTabController(
      length: screens.length,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  Builder(
                    builder: (context) {
                      final tabController = DefaultTabController.of(context);

                      return AnimatedBuilder(
                        animation: tabController,
                        builder: (context, child) {
                          final isSignUp = tabController.index == 1;

                          return Padding(
                            padding: EdgeInsets.fromLTRB(
                              Responsive.w(context, 22),
                              Responsive.h(context, 40),
                              Responsive.w(context, 22),
                              Responsive.h(context, 30),
                            ),
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/auth/drop.png',
                                  width: Responsive.w(context, 48),
                                  height: Responsive.h(context, 58),
                                ),

                                SizedBox(height: Responsive.h(context, 8)),

                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: isSignUp ? 'Create Account' : 'Blood',
                                      ),
                                      if (!isSignUp)
                                        TextSpan(
                                          text: 'Link',
                                          style: TextStyle(
                                            color: theme.colorScheme.primary,
                                          ),
                                        ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineMedium?.copyWith(
                                    fontSize: Responsive.sp(context, 24),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: Responsive.h(context, 4)),

                                Text(
                                  isSignUp
                                      ? 'Join BloodLink and be a part of a life-saving community.'
                                      : 'Connecting Donors, Saving Lives.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.w(context, 22),
                    ),
                    child: Container(
                      height: Responsive.h(context, 36),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: theme.dividerColor,
                        ),
                      ),
                      child: TabBar(
                        dividerColor: Colors.transparent,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorPadding: const EdgeInsets.all(2),
                        indicator: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        labelColor: Colors.white,
                        unselectedLabelColor: theme.colorScheme.onSurface,
                        labelStyle: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelStyle: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        tabs: const [
                          Tab(text: 'Login'),
                          Tab(text: 'Sign Up'),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: TabBarView(
                      children: screens,
                    ),
                  ),

                ],
              ),
              Positioned(
                top: Responsive.h(context, 8),
                right: Responsive.w(context, 16),
                child: const ThemeToggle(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}