import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/loyalty_repository.dart';

@injectable
class RedeemRewardUseCase implements UseCase<void, RedeemParams> {
  final LoyaltyRepository repository;

  RedeemRewardUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RedeemParams params) async {
    return await repository.redeemReward(params.rewardId, params.pointsCost);
  }
}

class RedeemParams extends Equatable {
  final String rewardId;
  final int pointsCost;

  const RedeemParams({required this.rewardId, required this.pointsCost});

  @override
  List<Object> get props => [rewardId, pointsCost];
}
