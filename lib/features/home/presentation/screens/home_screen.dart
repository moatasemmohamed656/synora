import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/auth/data/auth_service.dart';
import 'package:synora/features/home/logic/cubit/home_cubit.dart';
import 'package:synora/features/home/logic/cubit/home_state.dart';
import 'package:synora/features/home/data/repo/home_repository.dart';
import 'package:synora/features/home/presentation/widgets/home_header.dart';
import 'package:synora/features/profile/presentation/screen/profile_screen.dart';
import 'package:synora/features/home/presentation/widgets/house_status_card.dart';
import 'package:synora/features/home/presentation/widgets/home_rooms_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        repository: HomeRepository(),
        auth: AuthService(),
      )..start(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final summary = state.summary;
          final name = state.userName;
          final initials = name.isEmpty ? 'U' : name[0].toUpperCase();
          final alerts = summary?.alertCount ?? 0;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: HomeHeader(
                      greeting: 'Hello, $name!',
                      title: 'Welcome Back',
                      initials: initials,
                      hasNotification: alerts > 0,
                      onAvatarTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ProfileScreen(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  HouseStatusCard(
                    onlineCount: summary?.onlineCount ?? 0,
                    totalCount: 5,
                    alertCount: alerts,
                  ),
                  const SizedBox(height: 20),
                  RoomsSection(summary: summary),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}