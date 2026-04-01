import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/reward.dart';
import '../../domain/repositories/loyalty_repository.dart';
import '../datasources/loyalty_remote_data_source.dart';

@LazySingleton(as: LoyaltyRepository)
class LoyaltyRepositoryImpl implements LoyaltyRepository {
  final LoyaltyRemoteDataSource remoteDataSource;

  LoyaltyRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, int>> getPointBalance() async {
    try {
      final points = await remoteDataSource.getPointBalance();
      return right(points);
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Reward>>> getAvailableRewards() async {
    try {
      final rewards = await remoteDataSource.getAvailableRewards();
      return right(rewards);
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> redeemReward(String rewardId, int points) async {
    try {
      await remoteDataSource.redeemReward(rewardId, points);
      return right(null);
    } catch (e) {
      if (e is ServerFailure) {
        return left(e);
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
