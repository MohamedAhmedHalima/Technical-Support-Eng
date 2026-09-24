import 'package:environment/app/routing/routes.dart';
import 'package:environment/core/config/app_config.dart';
import 'package:environment/core/storage/cache_helper.dart';

class AuthRouteGuard {
  const AuthRouteGuard();

  static const _protectedRoutes = <String>{
    Routes.basicBottomNavigationBar,
    Routes.searchPage,
    Routes.engazatyPage,
    Routes.leaveRequest,
    Routes.settingPage,
    Routes.organizationUi,
    Routes.taskDetailsPage,
    Routes.startTaskPage,
    Routes.pickLocation,
    Routes.reportDetails,
    Routes.historyOrganizationInspectionTask,
    Routes.updateOrganizationState,
    Routes.showHistoryDetailsByIdUi,
    Routes.inspectorSignatureScreen,
    Routes.signatureOfOwnerScreen,
    Routes.inspectionReportScreen,
    Routes.tecSupportUi,
    Routes.regularQuestionsPage,
    Routes.ticketHistory,
    Routes.createTicket,
  };

  bool canAccess(String? routeName) {
    if (AppConfig.bypassAuthForDevelopment) return true;
    if (!_protectedRoutes.contains(routeName)) return true;

    return CacheHelper.accessToken?.isNotEmpty == true;
  }
}
