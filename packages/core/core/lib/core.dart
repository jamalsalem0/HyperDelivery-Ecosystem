library core;

// Config
export 'src/config/theme/app_theme.dart';
export 'src/config/theme/light_theme.dart';
export 'src/config/theme/dark_theme.dart';
export 'src/config/theme/theme_cubit.dart';
export 'src/config/constants/api_constants.dart';
export 'src/config/constants/app_constants.dart';
export 'src/config/constants/asset_constants.dart';

// Core
export 'src/core/error/exceptions.dart';
export 'src/core/error/failures.dart';
export 'src/core/usecase/usecase.dart';
export 'src/core/network/api_client.dart';
export 'src/core/di/injection.dart';

// Domain - Entities
export 'src/domain/entities/user.dart';
export 'src/domain/entities/location.dart';
export 'src/domain/entities/ride.dart';

// Domain - Repositories
export 'src/domain/repositories/auth_repository.dart';
export 'src/domain/repositories/ride_repository.dart';
export 'src/domain/repositories/user_repository.dart';

// Domain - Use Cases
export 'src/domain/usecases/auth/login_usecase.dart';
export 'src/domain/usecases/auth/register_usecase.dart';
export 'src/domain/usecases/auth/logout_usecase.dart';
export 'src/domain/usecases/ride/request_ride_usecase.dart';
export 'src/domain/usecases/ride/accept_ride_usecase.dart';
export 'src/domain/usecases/ride/calculate_fare_usecase.dart';

// Presentation - BLoC
export 'src/presentation/bloc/auth/auth_bloc.dart';
export 'src/presentation/bloc/auth/auth_event.dart';
export 'src/presentation/bloc/auth/auth_state.dart';
export 'src/presentation/bloc/ride/ride_bloc.dart';
export 'src/presentation/bloc/ride/ride_event.dart';
export 'src/presentation/bloc/ride/ride_state.dart';

// Presentation - Widgets
export 'src/presentation/widgets/custom_button.dart';
export 'src/presentation/widgets/custom_text_field.dart';
export 'src/presentation/widgets/loading_widget.dart';
export 'src/presentation/widgets/error_widget.dart';
export 'src/presentation/widgets/map_widget.dart';