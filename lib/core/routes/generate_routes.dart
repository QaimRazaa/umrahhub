import 'package:go_router/go_router.dart';
import 'package:umrahhub/features/main/view/accommodations/accommodations_list_screen.dart';
import 'package:umrahhub/features/main/view/checkout/checkout_screen.dart';
import 'package:umrahhub/features/main/view/customize_package/customize_package_screen.dart';
import 'package:umrahhub/features/main/view/package_detail/package_detail_screen.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/personal_information/personal_information_screen.dart';
import 'package:umrahhub/shared/widgets/navbar/navbar.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const NavigationMenu(),
    ),
    GoRoute(
      path: AppRoutes.packageDetail,
      builder: (context, state) => const PackageDetailScreen(),
    ),
    GoRoute(
      path: AppRoutes.customizePackage,
      builder: (context, state) => const CustomizePackageScreen(),
    ),
    GoRoute(
      path: AppRoutes.personalInformation,
      builder: (context, state) => const PersonalInformationScreen(),
    ),
    GoRoute(
      path: AppRoutes.checkout,
      builder: (context, state) => const CheckoutScreen(),
    ),
    GoRoute(
      path: AppRoutes.accommodationsList,
      builder: (context, state) => const AccomodationsListScreen(),
    ),
  ],
);
