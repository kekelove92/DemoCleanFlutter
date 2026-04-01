import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/loyalty_repository.dart';

@injectable
class GetPointBalanceUseCase implements UseCase<int, NoParams> {
  final LoyaltyRepository repository;

  GetPointBalanceUseCase(this.repository);

  @override
  Future<Either<Failure, int>> call(NoParams params) async {
    return await repository.getPointBalance();
  }
}
