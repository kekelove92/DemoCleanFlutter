import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/injection.dart';
import '../bloc/loyalty_bloc.dart';

class LoyaltyDashboardPage extends StatelessWidget {
  const LoyaltyDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoyaltyBloc>()..add(LoadDashboardData()),
      child: const LoyaltyDashboardView(),
    );
  }
}

class LoyaltyDashboardView extends StatelessWidget {
  const LoyaltyDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Điểm thưởng')),
      body: BlocConsumer<LoyaltyBloc, LoyaltyState>(
        listenWhen: (previous, current) => current is RedeemSuccess || current is RedeemFailure,
        listener: (context, state) {
          if (state is RedeemSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Đổi quà thành công!'), backgroundColor: Colors.green),
            );
          } else if (state is RedeemFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        buildWhen: (previous, current) => current is LoyaltyLoading || current is LoyaltyLoaded || current is LoyaltyError || current is RedeemingReward,
        builder: (context, state) {
          if (state is LoyaltyLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is LoyaltyError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          } else if (state is RedeemingReward) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is LoyaltyLoaded) {
            return Column(
              children: [
                _buildPointsCard(state.currentPoints),
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Align(alignment: Alignment.centerLeft, child: Text('Danh sách quà tặng', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.rewards.length,
                    itemBuilder: (context, index) {
                      final reward = state.rewards[index];
                      return ListTile(
                        leading: const Icon(Icons.card_giftcard, color: Colors.orange),
                        title: Text(reward.name),
                        subtitle: Text('${reward.pointsRequired} điểm'),
                        trailing: ElevatedButton(
                          onPressed: () {
                            context.read<LoyaltyBloc>().add(RedeemRewardRequested(reward));
                          },
                          child: const Text('Đổi'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildPointsCard(int points) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text('Điểm hiện tại', style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 8),
          Text('$points', style: const TextStyle(color: Colors.yellowAccent, fontSize: 48, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
