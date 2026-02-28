import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

String _fallbackPathByRole(AppRole role) {
  return switch (role) {
    AppRole.admin => HomePageAdminWidget.routePath,
    AppRole.driver => HomePageDriverWidget.routePath,
    AppRole.client => HomePageWidget.routePath,
    AppRole.none => LoginWidget.routePath,
  };
}

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomePageWidget() : LoginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? HomePageWidget() : LoginWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: SplashScreenWidget.routeName,
          path: SplashScreenWidget.routePath,
          builder: (context, params) => SplashScreenWidget(),
        ),
        FFRoute(
          name: GetStartedWidget.routeName,
          path: GetStartedWidget.routePath,
          builder: (context, params) => GetStartedWidget(),
        ),
        FFRoute(
          name: OnboardingWidget.routeName,
          path: OnboardingWidget.routePath,
          builder: (context, params) => OnboardingWidget(),
        ),
        FFRoute(
          name: CreateAccountWidget.routeName,
          path: CreateAccountWidget.routePath,
          builder: (context, params) => CreateAccountWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: NewPasswordWidget.routeName,
          path: NewPasswordWidget.routePath,
          builder: (context, params) => NewPasswordWidget(),
        ),
        FFRoute(
          name: VerifyCodeWidget.routeName,
          path: VerifyCodeWidget.routePath,
          builder: (context, params) => VerifyCodeWidget(),
        ),
        FFRoute(
          name: CompleteProfileWidget.routeName,
          path: CompleteProfileWidget.routePath,
          builder: (context, params) => CompleteProfileWidget(),
        ),
        FFRoute(
          name: EnableLocationWidget.routeName,
          path: EnableLocationWidget.routePath,
          builder: (context, params) => EnableLocationWidget(),
        ),
        FFRoute(
          name: PickUpWidget.routeName,
          path: PickUpWidget.routePath,
          builder: (context, params) => PickUpWidget(),
        ),
        FFRoute(
          name: SearchDriverWidget.routeName,
          path: SearchDriverWidget.routePath,
          builder: (context, params) => SearchDriverWidget(),
        ),
        FFRoute(
          name: ChooseDriverWidget.routeName,
          path: ChooseDriverWidget.routePath,
          builder: (context, params) => ChooseDriverWidget(),
        ),
        FFRoute(
          name: WaitYourDriverWidget.routeName,
          path: WaitYourDriverWidget.routePath,
          builder: (context, params) => WaitYourDriverWidget(),
        ),
        FFRoute(
          name: CancelTaxiBookingWidget.routeName,
          path: CancelTaxiBookingWidget.routePath,
          builder: (context, params) => CancelTaxiBookingWidget(),
        ),
        FFRoute(
          name: InWayWidget.routeName,
          path: InWayWidget.routePath,
          builder: (context, params) => InWayWidget(),
        ),
        FFRoute(
          name: EmergencyContactWidget.routeName,
          path: EmergencyContactWidget.routePath,
          builder: (context, params) => EmergencyContactWidget(),
        ),
        FFRoute(
          name: ChatPageWidget.routeName,
          path: ChatPageWidget.routePath,
          builder: (context, params) => ChatPageWidget(),
        ),
        FFRoute(
          name: ArrivedAtDestinationWidget.routeName,
          path: ArrivedAtDestinationWidget.routePath,
          builder: (context, params) => ArrivedAtDestinationWidget(),
        ),
        FFRoute(
          name: RateDriverWidget.routeName,
          path: RateDriverWidget.routePath,
          builder: (context, params) => RateDriverWidget(),
        ),
        FFRoute(
          name: UserMyAccountWidget.routeName,
          path: UserMyAccountWidget.routePath,
          builder: (context, params) => UserMyAccountWidget(),
        ),
        FFRoute(
          name: HelpCenterWidget.routeName,
          path: HelpCenterWidget.routePath,
          builder: (context, params) => HelpCenterWidget(),
        ),
        FFRoute(
          name: ManageAccountWidget.routeName,
          path: ManageAccountWidget.routePath,
          builder: (context, params) => ManageAccountWidget(),
        ),
        FFRoute(
          name: PasswordManagerWidget.routeName,
          path: PasswordManagerWidget.routePath,
          builder: (context, params) => PasswordManagerWidget(),
        ),
        FFRoute(
          name: PaymentMethodsPageWidget.routeName,
          path: PaymentMethodsPageWidget.routePath,
          builder: (context, params) => PaymentMethodsPageWidget(),
        ),
        FFRoute(
          name: PrivacyPolicyWidget.routeName,
          path: PrivacyPolicyWidget.routePath,
          builder: (context, params) => PrivacyPolicyWidget(),
        ),
        FFRoute(
          name: ManageAddressWidget.routeName,
          path: ManageAddressWidget.routePath,
          builder: (context, params) => ManageAddressWidget(),
        ),
        FFRoute(
          name: AddAddressWidget.routeName,
          path: AddAddressWidget.routePath,
          builder: (context, params) => AddAddressWidget(),
        ),
        FFRoute(
          name: UserWalletWidget.routeName,
          path: UserWalletWidget.routePath,
          builder: (context, params) => UserWalletWidget(),
        ),
        FFRoute(
          name: UserAddMoneyWidget.routeName,
          path: UserAddMoneyWidget.routePath,
          builder: (context, params) => UserAddMoneyWidget(),
        ),
        FFRoute(
          name: EditingEmergencyContactWidget.routeName,
          path: EditingEmergencyContactWidget.routePath,
          builder: (context, params) => EditingEmergencyContactWidget(),
        ),
        FFRoute(
          name: UserNotificationsPageWidget.routeName,
          path: UserNotificationsPageWidget.routePath,
          builder: (context, params) => UserNotificationsPageWidget(),
        ),
        FFRoute(
          name: UserBookingsWidget.routeName,
          path: UserBookingsWidget.routePath,
          builder: (context, params) => UserBookingsWidget(),
        ),
        FFRoute(
          name: SplashScreenDriverWidget.routeName,
          path: SplashScreenDriverWidget.routePath,
          builder: (context, params) => SplashScreenDriverWidget(),
        ),
        FFRoute(
          name: OnboardingDriverWidget.routeName,
          path: OnboardingDriverWidget.routePath,
          builder: (context, params) => OnboardingDriverWidget(),
        ),
        FFRoute(
          name: GetStartedDriverWidget.routeName,
          path: GetStartedDriverWidget.routePath,
          builder: (context, params) => GetStartedDriverWidget(),
        ),
        FFRoute(
          name: LoginDriverWidget.routeName,
          path: LoginDriverWidget.routePath,
          builder: (context, params) => LoginDriverWidget(),
        ),
        FFRoute(
          name: NewPasswordDriverWidget.routeName,
          path: NewPasswordDriverWidget.routePath,
          builder: (context, params) => NewPasswordDriverWidget(),
        ),
        FFRoute(
          name: VerifyCodeDriverWidget.routeName,
          path: VerifyCodeDriverWidget.routePath,
          builder: (context, params) => VerifyCodeDriverWidget(),
        ),
        FFRoute(
          name: CreateAccountDriverWidget.routeName,
          path: CreateAccountDriverWidget.routePath,
          builder: (context, params) => CreateAccountDriverWidget(),
        ),
        FFRoute(
          name: CompleteProfileDriverWidget.routeName,
          path: CompleteProfileDriverWidget.routePath,
          builder: (context, params) => CompleteProfileDriverWidget(),
        ),
        FFRoute(
          name: RequirementsDriverWidget.routeName,
          path: RequirementsDriverWidget.routePath,
          builder: (context, params) => RequirementsDriverWidget(),
        ),
        FFRoute(
          name: ProfilePictureDriverWidget.routeName,
          path: ProfilePictureDriverWidget.routePath,
          builder: (context, params) => ProfilePictureDriverWidget(),
        ),
        FFRoute(
          name: BankAccountDetailsDriverWidget.routeName,
          path: BankAccountDetailsDriverWidget.routePath,
          builder: (context, params) => BankAccountDetailsDriverWidget(),
        ),
        FFRoute(
          name: LicenseDriverWidget.routeName,
          path: LicenseDriverWidget.routePath,
          builder: (context, params) => LicenseDriverWidget(),
        ),
        FFRoute(
          name: GovernmentIDDriverWidget.routeName,
          path: GovernmentIDDriverWidget.routePath,
          builder: (context, params) => GovernmentIDDriverWidget(),
        ),
        FFRoute(
          name: EnableLocationDriverWidget.routeName,
          path: EnableLocationDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => EnableLocationDriverWidget(),
        ),
        FFRoute(
          name: HomePageDriverWidget.routeName,
          path: HomePageDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => HomePageDriverWidget(),
        ),
        FFRoute(
          name: SearchClientDriverWidget.routeName,
          path: SearchClientDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => SearchClientDriverWidget(),
        ),
        FFRoute(
          name: RideRequestDriverWidget.routeName,
          path: RideRequestDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => RideRequestDriverWidget(),
        ),
        FFRoute(
          name: ClientLocationDriverWidget.routeName,
          path: ClientLocationDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => ClientLocationDriverWidget(),
        ),
        FFRoute(
          name: ClientDestinationDriverWidget.routeName,
          path: ClientDestinationDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => ClientDestinationDriverWidget(),
        ),
        FFRoute(
          name: CollectCashDriverWidget.routeName,
          path: CollectCashDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => CollectCashDriverWidget(),
        ),
        FFRoute(
          name: RateClientDriverWidget.routeName,
          path: RateClientDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => RateClientDriverWidget(),
        ),
        FFRoute(
          name: MyAccountDriverWidget.routeName,
          path: MyAccountDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => MyAccountDriverWidget(),
        ),
        FFRoute(
          name: ManageAccountDriverWidget.routeName,
          path: ManageAccountDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => ManageAccountDriverWidget(),
        ),
        FFRoute(
          name: WalletDriverWidget.routeName,
          path: WalletDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => WalletDriverWidget(),
        ),
        FFRoute(
          name: BookingsDriverWidget.routeName,
          path: BookingsDriverWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => BookingsDriverWidget(),
        ),
        FFRoute(
          name: CarDocumentsWidget.routeName,
          path: CarDocumentsWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => CarDocumentsWidget(),
        ),
        FFRoute(
          name: CarPUCWidget.routeName,
          path: CarPUCWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => CarPUCWidget(),
        ),
        FFRoute(
          name: CarInformationWidget.routeName,
          path: CarInformationWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => CarInformationWidget(),
        ),
        FFRoute(
          name: CarImagesWidget.routeName,
          path: CarImagesWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => CarImagesWidget(),
        ),
        FFRoute(
          name: YourCarWidget.routeName,
          path: YourCarWidget.routePath,
          requiredRole: AppRole.driver,
          builder: (context, params) => YourCarWidget(),
        ),
        FFRoute(
          name: LoginAdminWidget.routeName,
          path: LoginAdminWidget.routePath,
          builder: (context, params) => LoginAdminWidget(),
        ),
        FFRoute(
          name: HomePageAdminWidget.routeName,
          path: HomePageAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => HomePageAdminWidget(),
        ),
        FFRoute(
          name: OrdersPageAdminWidget.routeName,
          path: OrdersPageAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => OrdersPageAdminWidget(),
        ),
        FFRoute(
          name: RidesPageAdminWidget.routeName,
          path: RidesPageAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => RidesPageAdminWidget(),
        ),
        FFRoute(
          name: PageClientsAdminWidget.routeName,
          path: PageClientsAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => PageClientsAdminWidget(),
        ),
        FFRoute(
          name: PageDriversAdminWidget.routeName,
          path: PageDriversAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => PageDriversAdminWidget(),
        ),
        FFRoute(
          name: LiveMapPageAdminWidget.routeName,
          path: LiveMapPageAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => LiveMapPageAdminWidget(),
        ),
        FFRoute(
          name: PageCarClassessAdminWidget.routeName,
          path: PageCarClassessAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => PageCarClassessAdminWidget(),
        ),
        FFRoute(
          name: ModeratorsPageAdminWidget.routeName,
          path: ModeratorsPageAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => ModeratorsPageAdminWidget(),
        ),
        FFRoute(
          name: SettingsPageAdminWidget.routeName,
          path: SettingsPageAdminWidget.routePath,
          requiredRole: AppRole.admin,
          builder: (context, params) => SettingsPageAdminWidget(),
        ),
        FFRoute(
          name: PhoneVerificationWidget.routeName,
          path: PhoneVerificationWidget.routePath,
          builder: (context, params) => PhoneVerificationWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.requiredRole,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final AppRole? requiredRole;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/login';
          }

          if (requiredRole != null && FFAppState().activeRole != requiredRole) {
            return _fallbackPathByRole(FFAppState().activeRole);
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
