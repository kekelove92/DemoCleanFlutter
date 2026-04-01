import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/reward.dart';

abstract class LoyaltyRepository {
  Future<Either<Failure, int>> getPointBalance();
  Future<Either<Failure, List<Reward>>> getAvailableRewards();
  Future<Either<Failure, void>> redeemReward(String rewardId, int points);
}
