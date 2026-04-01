import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/reward.dart';

abstract class LoyaltyRemoteDataSource {
  Future<int> getPointBalance();
  Future<List<Reward>> getAvailableRewards();
  Future<void> redeemReward(String rewardId, int points);
}

@LazySingleton(as: LoyaltyRemoteDataSource)
class LoyaltyRemoteDataSourceImpl implements LoyaltyRemoteDataSource {
  int _currentPoints = 3000;

  @override
  Future<int> getPointBalance() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _currentPoints;
  }

  @override
  Future<List<Reward>> getAvailableRewards() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return const [
      Reward(id: 'r1', name: 'Voucher Highland 50k', pointsRequired: 500, imageUrl: ''),
      Reward(id: 'r2', name: 'Thẻ cào 100k', pointsRequired: 1000, imageUrl: ''),
      Reward(id: 'r3', name: 'Tai nghe Bluetooth', pointsRequired: 2500, imageUrl: ''),
    ];
  }

  @override
  Future<void> redeemReward(String rewardId, int pointsCost) async {
    await Future.delayed(const Duration(seconds: 1));
    if (_currentPoints >= pointsCost) {
      _currentPoints -= pointsCost;
    } else {
      throw const ServerFailure('Không đủ điểm để đổi quà');
    }
  }
}
