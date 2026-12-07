import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/performance_provider.dart';
import '../../widgets/gradient_header.dart';
import 'widgets/heatmap_section.dart';
import 'widgets/streak_card.dart';

class PerformanceScreen extends StatefulWidget {
  const PerformanceScreen({Key? key}) : super(key: key);

  @override
  State<PerformanceScreen> createState() => _PerformanceScreenState(); 
}

class _PerformanceScreenState extends State<PerformanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userId = context.read<AuthProvider>().user?.id;
      if (userId != null) {
        context.read<PerformanceProvider>().initialize(userId); 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Gradient Header matching NextLearn theme 
          const GradientHeader(
            showGreeting: false,
            pageTitle: 'Analytics',
            subtitle: 'Track your learning activity & streaks',
          ),

          const SizedBox(height: 20),

          // Loading state
          Selector<PerformanceProvider, bool>(
            selector: (_, provider) => provider.isLoading,
            builder: (context, isLoading, child) {
              if (isLoading) {
                return const Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Center(
                    child: CircularProgressIndicator(color: Color(0xFF7C3AED)),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),

          // Error state
          Selector<PerformanceProvider, String?>(
            selector: (_, provider) => provider.errorMessage,
            builder: (context, errorMessage, child) {
              if (errorMessage != null) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),

          // Main Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // Heatmap Section
                Selector<PerformanceProvider, Map<DateTime, int>>(
                  selector: (_, provider) => provider.heatmapData,
                  builder: (context, datasets, _) {
                    return HeatmapSection(datasets: datasets);
                  },
                ),

                const SizedBox(height: 20),

                // Streak Card
                Selector<PerformanceProvider, int>(
                  selector: (_, provider) => provider.streakCount,
                  builder: (context, streakCount, _) {
                    return StreakCard(streakCount: streakCount);
                  },
                ),

                // Extra padding for bottom navigation
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
