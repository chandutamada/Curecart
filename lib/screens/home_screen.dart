import 'package:flutter/material.dart';

import '../models/user_model.dart';
import 'customer/customer_dashboard.dart';
import 'doctor/doctor_dashboard.dart';
import 'vendor/vendor_dashboard.dart';

class HomeScreen extends StatefulWidget {
  final UserRole userRole;
  
  const HomeScreen({super.key, required this.userRole});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Return the appropriate dashboard based on user role
    switch (widget.userRole) {
      case UserRole.customer:
        return const CustomerDashboard();
      case UserRole.doctor:
        return const DoctorDashboard();
      case UserRole.vendor:
        return const VendorDashboard();
      default:
        return const CustomerDashboard();
    }
  }
}