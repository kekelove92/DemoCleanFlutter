import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/reward.dart';
import '../repositories/loyalty_repository.dart';

@injectable
class GetAvailableRewardsUseCase implements UseCase<List<Reward>, NoParams> {
  final LoyaltyRepository repository;

  GetAvailableRewardsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Reward>>> call(NoParams params) async {
    return await repository.getAvailableRewards();
  }
}
