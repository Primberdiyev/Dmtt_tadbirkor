// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:attendance/attendance.dart' as _i4;
import 'package:auth/auth.dart' as _i7;
import 'package:auto_route/auto_route.dart' as _i22;
import 'package:common_base/common_base.dart' as _i10;
import 'package:flutter/material.dart' as _i23;
import 'package:home/home.dart' as _i2;
import 'package:navigation/wrappers/action_main_page_wrapper.dart' as _i1;
import 'package:navigation/wrappers/attendance_page_wrapper.dart' as _i3;
import 'package:navigation/wrappers/home_page_wrapper.dart' as _i5;
import 'package:navigation/wrappers/login_page_wrapper.dart' as _i6;
import 'package:navigation/wrappers/login_type_page_wrapper.dart' as _i8;
import 'package:navigation/wrappers/no_connection_page_wrapper.dart' as _i9;
import 'package:navigation/wrappers/onboarding_page_wrapper.dart' as _i11;
import 'package:navigation/wrappers/order_details_page_wrapper.dart' as _i12;
import 'package:navigation/wrappers/ordered_products_page_wrapper.dart' as _i13;
import 'package:navigation/wrappers/orders_page_wrapper.dart' as _i14;
import 'package:navigation/wrappers/product_detail_page_wrapper.dart' as _i15;
import 'package:navigation/wrappers/profile_detail_page_wrapper.dart' as _i16;
import 'package:navigation/wrappers/profile_page_wrapper.dart' as _i17;
import 'package:navigation/wrappers/recipe_page_wrapper.dart' as _i18;
import 'package:navigation/wrappers/show_all_propducts_page_wrapper.dart'
    as _i19;
import 'package:navigation/wrappers/splash_page_wrapper.dart' as _i20;
import 'package:navigation/wrappers/welcome_page_wrapper.dart' as _i21;

/// generated route for
/// [_i1.ActionMainPageWrapper]
class ActionMainPageRoute extends _i22.PageRouteInfo<ActionMainPageRouteArgs> {
  ActionMainPageRoute({
    _i2.HomeDiModule module = const _i2.HomeDiModule(),
    _i23.Key? key,
    List<_i22.PageRouteInfo>? children,
  }) : super(
          ActionMainPageRoute.name,
          args: ActionMainPageRouteArgs(module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'ActionMainPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActionMainPageRouteArgs>(
        orElse: () => const ActionMainPageRouteArgs(),
      );
      return _i1.ActionMainPageWrapper(module: args.module, key: args.key);
    },
  );
}

class ActionMainPageRouteArgs {
  const ActionMainPageRouteArgs({
    this.module = const _i2.HomeDiModule(),
    this.key,
  });

  final _i2.HomeDiModule module;

  final _i23.Key? key;

  @override
  String toString() {
    return 'ActionMainPageRouteArgs{module: $module, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActionMainPageRouteArgs) return false;
    return module == other.module && key == other.key;
  }

  @override
  int get hashCode => module.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i3.AttendancePageWrapper]
class AttendancePageRoute extends _i22.PageRouteInfo<AttendancePageRouteArgs> {
  AttendancePageRoute({
    _i23.Key? key,
    _i4.AttendanceDiModule module = const _i4.AttendanceDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          AttendancePageRoute.name,
          args: AttendancePageRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'AttendancePageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AttendancePageRouteArgs>(
        orElse: () => const AttendancePageRouteArgs(),
      );
      return _i3.AttendancePageWrapper(key: args.key, module: args.module);
    },
  );
}

class AttendancePageRouteArgs {
  const AttendancePageRouteArgs({
    this.key,
    this.module = const _i4.AttendanceDiModule(),
  });

  final _i23.Key? key;

  final _i4.AttendanceDiModule module;

  @override
  String toString() {
    return 'AttendancePageRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AttendancePageRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i5.HomePageWrapper]
class HomePageRoute extends _i22.PageRouteInfo<HomePageRouteArgs> {
  HomePageRoute({
    _i23.Key? key,
    _i2.HomeDiModule module = const _i2.HomeDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          HomePageRoute.name,
          args: HomePageRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'HomePageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomePageRouteArgs>(
        orElse: () => const HomePageRouteArgs(),
      );
      return _i5.HomePageWrapper(key: args.key, module: args.module);
    },
  );
}

class HomePageRouteArgs {
  const HomePageRouteArgs({this.key, this.module = const _i2.HomeDiModule()});

  final _i23.Key? key;

  final _i2.HomeDiModule module;

  @override
  String toString() {
    return 'HomePageRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomePageRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i6.LoginPageWrapper]
class LoginPageRoute extends _i22.PageRouteInfo<LoginPageRouteArgs> {
  LoginPageRoute({
    _i7.AccountDiModule module = const _i7.AccountDiModule(),
    _i23.Key? key,
    List<_i22.PageRouteInfo>? children,
  }) : super(
          LoginPageRoute.name,
          args: LoginPageRouteArgs(module: module, key: key),
          initialChildren: children,
        );

  static const String name = 'LoginPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LoginPageRouteArgs>(
        orElse: () => const LoginPageRouteArgs(),
      );
      return _i6.LoginPageWrapper(module: args.module, key: args.key);
    },
  );
}

class LoginPageRouteArgs {
  const LoginPageRouteArgs({
    this.module = const _i7.AccountDiModule(),
    this.key,
  });

  final _i7.AccountDiModule module;

  final _i23.Key? key;

  @override
  String toString() {
    return 'LoginPageRouteArgs{module: $module, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LoginPageRouteArgs) return false;
    return module == other.module && key == other.key;
  }

  @override
  int get hashCode => module.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i8.LoginTypePageWrapper]
class LoginTypePageRoute extends _i22.PageRouteInfo<void> {
  const LoginTypePageRoute({List<_i22.PageRouteInfo>? children})
      : super(LoginTypePageRoute.name, initialChildren: children);

  static const String name = 'LoginTypePageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i8.LoginTypePageWrapper();
    },
  );
}

/// generated route for
/// [_i9.NoConnectionPageWrapper]
class NoConnectionPageRoute
    extends _i22.PageRouteInfo<NoConnectionPageRouteArgs> {
  NoConnectionPageRoute({
    _i23.Key? key,
    _i10.CoreDiModule module = const _i10.CoreDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          NoConnectionPageRoute.name,
          args: NoConnectionPageRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'NoConnectionPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoConnectionPageRouteArgs>(
        orElse: () => const NoConnectionPageRouteArgs(),
      );
      return _i9.NoConnectionPageWrapper(key: args.key, module: args.module);
    },
  );
}

class NoConnectionPageRouteArgs {
  const NoConnectionPageRouteArgs({
    this.key,
    this.module = const _i10.CoreDiModule(),
  });

  final _i23.Key? key;

  final _i10.CoreDiModule module;

  @override
  String toString() {
    return 'NoConnectionPageRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NoConnectionPageRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i11.OnboardingPageWrapper]
class OnboardingPageRoute extends _i22.PageRouteInfo<void> {
  const OnboardingPageRoute({List<_i22.PageRouteInfo>? children})
      : super(OnboardingPageRoute.name, initialChildren: children);

  static const String name = 'OnboardingPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i11.OnboardingPageWrapper();
    },
  );
}

/// generated route for
/// [_i12.OrderDetailsPageWrapper]
class OrderDetailsPageRoute
    extends _i22.PageRouteInfo<OrderDetailsPageRouteArgs> {
  OrderDetailsPageRoute({
    _i23.Key? key,
    required int orderId,
    List<_i22.PageRouteInfo>? children,
  }) : super(
          OrderDetailsPageRoute.name,
          args: OrderDetailsPageRouteArgs(key: key, orderId: orderId),
          initialChildren: children,
        );

  static const String name = 'OrderDetailsPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderDetailsPageRouteArgs>();
      return _i12.OrderDetailsPageWrapper(key: args.key, orderId: args.orderId);
    },
  );
}

class OrderDetailsPageRouteArgs {
  const OrderDetailsPageRouteArgs({this.key, required this.orderId});

  final _i23.Key? key;

  final int orderId;

  @override
  String toString() {
    return 'OrderDetailsPageRouteArgs{key: $key, orderId: $orderId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderDetailsPageRouteArgs) return false;
    return key == other.key && orderId == other.orderId;
  }

  @override
  int get hashCode => key.hashCode ^ orderId.hashCode;
}

/// generated route for
/// [_i13.OrderedProductsPageWrapper]
class OrderedProductsPageRoute
    extends _i22.PageRouteInfo<OrderedProductsPageRouteArgs> {
  OrderedProductsPageRoute({
    _i23.Key? key,
    _i2.HomeDiModule module = const _i2.HomeDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          OrderedProductsPageRoute.name,
          args: OrderedProductsPageRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'OrderedProductsPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderedProductsPageRouteArgs>(
        orElse: () => const OrderedProductsPageRouteArgs(),
      );
      return _i13.OrderedProductsPageWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class OrderedProductsPageRouteArgs {
  const OrderedProductsPageRouteArgs({
    this.key,
    this.module = const _i2.HomeDiModule(),
  });

  final _i23.Key? key;

  final _i2.HomeDiModule module;

  @override
  String toString() {
    return 'OrderedProductsPageRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrderedProductsPageRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i14.OrdersPageWrapper]
class OrdersPageRoute extends _i22.PageRouteInfo<void> {
  const OrdersPageRoute({List<_i22.PageRouteInfo>? children})
      : super(OrdersPageRoute.name, initialChildren: children);

  static const String name = 'OrdersPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i14.OrdersPageWrapper();
    },
  );
}

/// generated route for
/// [_i15.ProductDetailPageWrapper]
class ProductDetailPageRoute
    extends _i22.PageRouteInfo<ProductDetailPageRouteArgs> {
  ProductDetailPageRoute({
    _i23.Key? key,
    required _i2.CategoryEntity categoryModel,
    _i2.HomeDiModule module = const _i2.HomeDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          ProductDetailPageRoute.name,
          args: ProductDetailPageRouteArgs(
            key: key,
            categoryModel: categoryModel,
            module: module,
          ),
          initialChildren: children,
        );

  static const String name = 'ProductDetailPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailPageRouteArgs>();
      return _i15.ProductDetailPageWrapper(
        key: args.key,
        categoryModel: args.categoryModel,
        module: args.module,
      );
    },
  );
}

class ProductDetailPageRouteArgs {
  const ProductDetailPageRouteArgs({
    this.key,
    required this.categoryModel,
    this.module = const _i2.HomeDiModule(),
  });

  final _i23.Key? key;

  final _i2.CategoryEntity categoryModel;

  final _i2.HomeDiModule module;

  @override
  String toString() {
    return 'ProductDetailPageRouteArgs{key: $key, categoryModel: $categoryModel, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductDetailPageRouteArgs) return false;
    return key == other.key &&
        categoryModel == other.categoryModel &&
        module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ categoryModel.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i16.ProfileDetailPageWrapper]
class ProfileDetailPageRoute extends _i22.PageRouteInfo<void> {
  const ProfileDetailPageRoute({List<_i22.PageRouteInfo>? children})
      : super(ProfileDetailPageRoute.name, initialChildren: children);

  static const String name = 'ProfileDetailPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i16.ProfileDetailPageWrapper();
    },
  );
}

/// generated route for
/// [_i17.ProfilePageWrapper]
class ProfilePageRoute extends _i22.PageRouteInfo<void> {
  const ProfilePageRoute({List<_i22.PageRouteInfo>? children})
      : super(ProfilePageRoute.name, initialChildren: children);

  static const String name = 'ProfilePageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i17.ProfilePageWrapper();
    },
  );
}

/// generated route for
/// [_i18.RecipePageWrapper]
class RecipePageRoute extends _i22.PageRouteInfo<void> {
  const RecipePageRoute({List<_i22.PageRouteInfo>? children})
      : super(RecipePageRoute.name, initialChildren: children);

  static const String name = 'RecipePageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i18.RecipePageWrapper();
    },
  );
}

/// generated route for
/// [_i19.ShowAllPropductsPageWrapper]
class ShowAllPropductsPageRoute
    extends _i22.PageRouteInfo<ShowAllPropductsPageRouteArgs> {
  ShowAllPropductsPageRoute({
    _i23.Key? key,
    _i2.HomeDiModule module = const _i2.HomeDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          ShowAllPropductsPageRoute.name,
          args: ShowAllPropductsPageRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'ShowAllPropductsPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ShowAllPropductsPageRouteArgs>(
        orElse: () => const ShowAllPropductsPageRouteArgs(),
      );
      return _i19.ShowAllPropductsPageWrapper(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class ShowAllPropductsPageRouteArgs {
  const ShowAllPropductsPageRouteArgs({
    this.key,
    this.module = const _i2.HomeDiModule(),
  });

  final _i23.Key? key;

  final _i2.HomeDiModule module;

  @override
  String toString() {
    return 'ShowAllPropductsPageRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShowAllPropductsPageRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i20.SplashPageWrapper]
class SplashPageRoute extends _i22.PageRouteInfo<SplashPageRouteArgs> {
  SplashPageRoute({
    _i23.Key? key,
    _i7.AccountDiModule module = const _i7.AccountDiModule(),
    List<_i22.PageRouteInfo>? children,
  }) : super(
          SplashPageRoute.name,
          args: SplashPageRouteArgs(key: key, module: module),
          initialChildren: children,
        );

  static const String name = 'SplashPageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashPageRouteArgs>(
        orElse: () => const SplashPageRouteArgs(),
      );
      return _i20.SplashPageWrapper(key: args.key, module: args.module);
    },
  );
}

class SplashPageRouteArgs {
  const SplashPageRouteArgs({
    this.key,
    this.module = const _i7.AccountDiModule(),
  });

  final _i23.Key? key;

  final _i7.AccountDiModule module;

  @override
  String toString() {
    return 'SplashPageRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SplashPageRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i21.WelcomePageWrapper]
class WelcomePageRoute extends _i22.PageRouteInfo<void> {
  const WelcomePageRoute({List<_i22.PageRouteInfo>? children})
      : super(WelcomePageRoute.name, initialChildren: children);

  static const String name = 'WelcomePageRoute';

  static _i22.PageInfo page = _i22.PageInfo(
    name,
    builder: (data) {
      return const _i21.WelcomePageWrapper();
    },
  );
}
