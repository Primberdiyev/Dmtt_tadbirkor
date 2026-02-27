import 'package:auto_route/auto_route.dart';
import 'package:navigation/navigation.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Wrapper,Route',
)
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  @override
  final List<AutoRoute> routes = [
    AutoRoute(
      page: SplashPageRoute.page,
      path: RoutesPath.splash,
      initial: true,
    ),
    AutoRoute(
      page: WelcomePageRoute.page,
      path: RoutesPath.welcome,
    ),
    AutoRoute(
      page: OnboardingPageRoute.page,
      path: RoutesPath.onboarding,
    ),
    AutoRoute(
      page: ActionMainPageRoute.page,
      path: RoutesPath.bottomNavigation,
      children: [
        AutoRoute(
          page: HomePageRoute.page,
          path: RoutesPath.home,
        ),
        AutoRoute(
          page: OrdersPageRoute.page,
          path: RoutesPath.orders,
        ),
        AutoRoute(
          page: RecipePageRoute.page,
          path: RoutesPath.recipe,
        ),
        AutoRoute(
          page: AttendancePageRoute.page,
          path: RoutesPath.attendance,
        ),
        AutoRoute(
          page: ProfilePageRoute.page,
          path: RoutesPath.profile,
        ),
      ],
    ),
    AutoRoute(
      page: LoginTypePageRoute.page,
      path: RoutesPath.loginType,
    ),
    AutoRoute(
      page: LoginPageRoute.page,
      path: RoutesPath.login,
    ),
    AutoRoute(
      page: OrderDetailsPageRoute.page,
      path: RoutesPath.orderItems,
    ),
    AutoRoute(
      page: ShowAllPropductsPageRoute.page,
      path: RoutesPath.showAllProducts,
    ),
    AutoRoute(
      page: ProductDetailPageRoute.page,
      path: RoutesPath.productDetail,
    ),
    AutoRoute(
      page: OrderedProductsPageRoute.page,
      path: RoutesPath.orderedProducts,
    ),
    AutoRoute(
      page: NoConnectionPageRoute.page,
      path: RoutesPath.noConnection,
    ),
    AutoRoute(
      page: ProfileDetailPageRoute.page,
      path: RoutesPath.profileDetail,
    ),
  ];
}
