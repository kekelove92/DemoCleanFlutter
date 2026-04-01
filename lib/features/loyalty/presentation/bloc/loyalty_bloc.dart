import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/reward.dart';
import '../../domain/usecases/get_point_balance_usecase.dart';
import '../../domain/usecases/get_available_rewards_usecase.dart';
import '../../domain/usecases/redeem_reward_usecase.dart';

// --- Events ---
abstract class LoyaltyEvent extends Equatable {
  const LoyaltyEvent();
  @override
  List<Object?> get props => [];
}

class LoadDashboardData extends LoyaltyEvent {}

class RedeemRewardRequested extends LoyaltyEvent {
  final Reward reward;
  const RedeemRewardRequested(this.reward);
  @override
  List<Object?> get props => [reward];
}

// --- States ---
abstract class LoyaltyState extends Equatable {
  const LoyaltyState();
  @override
  List<Object?> get props => [];
}

class LoyaltyInitial extends LoyaltyState {}
class LoyaltyLoading extends LoyaltyState {}
class LoyaltyLoaded extends LoyaltyState {
  final int currentPoints;
  final List<Reward> rewards;
  const LoyaltyLoaded(this.currentPoints, this.rewards);
  @override
  List<Object?> get props => [currentPoints, rewards];
}
class LoyaltyError extends LoyaltyState {
  final String message;
  const LoyaltyError(this.message);
  @override
  List<Object?> get props => [message];
}

class RedeemSuccess extends LoyaltyState {}
class RedeemFailure extends LoyaltyState {
  final String message;
  const RedeemFailure(this.message);
  @override
  List<Object?> get props => [message];
}

class RedeemingReward extends LoyaltyState {}

// --- BLoC ---
@injectable
class LoyaltyBloc extends Bloc<LoyaltyEvent, LoyaltyState> {
  final GetPointBalanceUseCase getPointBalance;
  final GetAvailableRewardsUseCase getAvailableRewards;
  final RedeemRewardUseCase redeemReward;

  LoyaltyBloc(
    this.getPointBalance,
    this.getAvailableRewards,
    this.redeemReward,
  ) : super(LoyaltyInitial()) {
    on<LoadDashboardData>(_onLoadDashboardData);
    on<RedeemRewardRequested>(_onRedeemRewardRequested);
  }

  Future<void> _onLoadDashboardData(LoadDashboardData event, Emitter<LoyaltyState> emit) async {
    emit(LoyaltyLoading());
    
    final pointsResult = await getPointBalance(NoParams());
    final rewardsResult = await getAvailableRewards(NoParams());

    pointsResult.fold(
      (failure) => emit(LoyaltyError(failure.message)),
      (points) {
        rewardsResult.fold(
          (failure) => emit(LoyaltyError(failure.message)),
          (rewards) => emit(LoyaltyLoaded(points, rewards)),
        );
      },
    );
  }

  Future<void> _onRedeemRewardRequested(RedeemRewardRequested event, Emitter<LoyaltyState> emit) async {
    // Preserve current main state
    LoyaltyLoaded? currentState;
    if (state is LoyaltyLoaded) currentState = state as LoyaltyLoaded;

    emit(RedeemingReward());
    
    final result = await redeemReward(RedeemParams(rewardId: event.reward.id, pointsCost: event.reward.pointsRequired));
    
    result.fold(
      (failure) {
        emit(RedeemFailure(failure.message));
        if (currentState != null) emit(currentState); // Restore state
      },
      (_) {
        emit(RedeemSuccess());
        // Reload points
        add(LoadDashboardData());
      },
    );
  }
}
