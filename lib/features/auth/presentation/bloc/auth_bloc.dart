import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/core/utils/logger.dart';
import 'package:progressive_byte/features/auth/domain/usecases/get_cached_user_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signin_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signout_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signup_usecase.dart';
import 'package:progressive_byte/features/auth/presentation/bloc/auth_event.dart';
import 'package:progressive_byte/features/auth/presentation/bloc/auth_state.dart';

export 'auth_event.dart';
export 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SigninUsecase _signinUsecase;
  final SignupUsecase _signupUsecase;
  final SignoutUsecase _signoutUsecase;
  final GetCachedUserUsecase _getCachedUserUsecase;

  AuthBloc(
    this._signinUsecase,
    this._signupUsecase,
    this._signoutUsecase,
    this._getCachedUserUsecase,
  ) : super(AuthInitial()) {
    on<AuthStarted>(_onAuthStarted);
    on<SigninSubmitted>(_onSigninSubmitted);
    on<SignupSubmitted>(_onSignupSubmitted);
    on<SignoutRequested>(_onSignoutRequested);
  }

  void _onAuthStarted(AuthStarted event, Emitter<AuthState> emit) {
    final user = _getCachedUserUsecase();
    if (user != null) {
      emit(AuthSuccess(user));
    }
  }

  Future<void> _onSigninSubmitted(
    SigninSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _signinUsecase(event.email, event.password);
      emit(AuthSuccess(user));
    } catch (e) {
      printD('Signin error: ${e.toString()}');
      emit(AuthFailure(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> _onSignupSubmitted(
    SignupSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _signupUsecase(event.name, event.email, event.password);
      emit(AuthSuccess(user));
    } catch (e) {
      printD('Signup error: ${e.toString()}');
      emit(AuthFailure(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> _onSignoutRequested(
    SignoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _signoutUsecase();
    emit(AuthInitial());
  }
}
