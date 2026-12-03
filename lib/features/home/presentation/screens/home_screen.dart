import 'package:flutter/material.dart';
import 'package:synora/features/home/presentation/widgets/home_header.dart';
import 'package:synora/features/home/presentation/widgets/house_status_card.dart';
import 'package:synora/features/home/presentation/widgets/home_rooms_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Column(
            children: const [
              SizedBox(height: 50),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: HomeHeader(
                  greeting: 'Hello, User!',
                  title: 'Welcome Back',
                  initials: 'U',
                  hasNotification: true,
                ),
              ),
              SizedBox(height: 20),
              HouseStatusCard(),
              SizedBox(height: 20),
              RoomsSection(),
            ],
          ),
        ),
      ),
    );
  }
}
