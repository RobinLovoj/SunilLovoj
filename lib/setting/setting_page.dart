import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/permissions/persentation/permission_page.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/setting/mockdata/settings_data.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingPage extends HookWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndices = useState<Map<String, int>>({});
    final storeType = useState<String>('designer');
    final settingList = useState<List<List<SettingHelper>>>([]);
    final tablet = useListenable(isTablet);

    // Initialize settings based on store type
    useEffect(() {
      final user = context.read<GlobalDataCubit>().loginModel?.user;
      final worker = context.read<GlobalDataCubit>().loginModel?.worker;

      storeType.value = user?.storeType?.trim().toLowerCase() ??
          worker?.storeType?.trim().toLowerCase() ??
          'designer';

      settingList.value = storeType.value == 'fabric'
          ? List.from(fabricgeneralSet)
          : List.from(generalSet);

      return null;
    }, []);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: _buildSettingsList(settingList.value, selectedIndices,
          isTablet: tablet.value),
    );
  }

  Widget _buildSettingsList(List<List<SettingHelper>> settings,
      ValueNotifier<Map<String, int>> selectedIndices,
      {bool isTablet = false}) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      itemCount: settings.length,
      itemBuilder: (context, index) {
        return _buildSettingsSection(
          context: context,
          index: index,
          settings: settings[index],
          selectedIndices: selectedIndices,
          isTablet: isTablet,
        );
      },
    );
  }

  Widget _buildSettingsSection({
    required BuildContext context,
    required int index,
    required List<SettingHelper> settings,
    required ValueNotifier<Map<String, int>> selectedIndices,
    required bool isTablet,
  }) {
    final sectionTitle = _getSectionTitle(index, context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: sectionTitle,
          fontSize: isTablet ? 24.sp : 16.sp,
          fontWeight: FontWeight.w500,
          color: Colors.black,
          fontFamily: AppFont.roboto,
        ),
        SizedBox(height: 5.h),
        _buildSettingsGrid(
          context: context,
          index: index,
          settings: settings,
          selectedIndices: selectedIndices,
          isTablet: isTablet,
        ),
      ],
    );
  }

  String _getSectionTitle(int index, BuildContext context) {
    switch (index) {
      case 0:
        return 'Account';
      case 1:
        return 'Store';
      case 2:
        return 'Setup';
      case 3:
        return getTranslated('general_settings', context);
      case 4:
        return getTranslated('customer_suport', context);
      default:
        return '';
    }
  }

  Widget _buildSettingsGrid({
    required BuildContext context,
    required int index,
    required List<SettingHelper> settings,
    required ValueNotifier<Map<String, int>> selectedIndices,
    required bool isTablet,
  }) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 20.h,
      ),
      itemCount: settings.length,
      itemBuilder: (context, gridIndex) {
        return _buildSettingItem(
          context: context,
          sectionIndex: index,
          itemIndex: gridIndex,
          setting: settings[gridIndex],
          selectedIndices: selectedIndices,
          isTablet: isTablet,
        );
      },
    );
  }

  Widget _buildSettingItem({
    required BuildContext context,
    required int sectionIndex,
    required int itemIndex,
    required SettingHelper setting,
    required ValueNotifier<Map<String, int>> selectedIndices,
    required bool isTablet,
  }) {
    final isSelected = selectedIndices.value['$sectionIndex'] == itemIndex;

    return InkWell(
      onTap: () {
        selectedIndices.value = {'$sectionIndex': itemIndex};
        _handleSettingTap(context, setting.title != null ? setting.title! : '');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            width: 1.w,
            color: isSelected ? AppColor.pinkText : AppColor.white,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColor.pinkButton.withAlpha(102)
                  : const Color(0xff000000).withValues(alpha: 0.1),
              blurRadius: 8.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            setting.image(isTablet),
            SizedBox(height: 8.h),
            ReusableText(
              text: getTranslated(
                  setting.title != null ? setting.title! : '', context),
              fontSize: isTablet ? 18.sp : 14.sp,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              color: AppColor.black,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSettingTap(
      BuildContext context, String settingTitle) async {
    switch (settingTitle) {
      case 'users':
        BlocProvider.of<WorkerBloc>(context).add(ListedWorkerEvent());
        GoRouter.of(context).push(AppRouteName.listedUserRouteName);
        break;
      case 'Expenses':
        GoRouter.of(context).push(AppRouteName.expensesPage);
        break;
      case 'profile':
        GoRouter.of(context).push(AppRouteName.myProfileRouteName);
        break;
      case 'settlement':
        GoRouter.of(context).push(AppRouteName.settlementPageRouteName);
        break;
      case 'couponstax':
        GoRouter.of(context).push(AppRouteName.animatedButtonBarPageRouteName);
        break;
      case 'fabric':
        GoRouter.of(context).push(AppRouteName.fabricSettingPageRouteName);
        break;
      case 'readymade':
        GoRouter.of(context).push(AppRouteName.readyMadeSettingPage);
        break;
      case 'accessories':
        GoRouter.of(context).push(AppRouteName.accessoriesSettingPage);
        break;
      case 'currency':
        GoRouter.of(context).push(AppRouteName.currencyPageRouteName);
        break;
      case 'notification':
        GoRouter.of(context).push(AppRouteName.notification);
        break;
      case 'language':
        GoRouter.of(context).push(AppRouteName.languagePageRouteName);
        break;
      case 'Order Bin':
        GoRouter.of(context).push(AppRouteName.deleteOrderPageRouteName);
        break;
      case 'accounts':
        GoRouter.of(context).push(AppRouteName.accountPageRouteName);
        break;
      case 'report':
        GoRouter.of(context).push(AppRouteName.reportsPageRouteName);
        break;
      case 'Quick Order':
        GoRouter.of(context).push(AppRouteName.quickOrderSetupPage);
        break;
      case 'Customer':
        GoRouter.of(context).push(AppRouteName.customerListpage);
        break;
      case 'factory':
        GoRouter.of(context).push(AppRouteName.factoryDetailsPage);
        break;
      case 'paymentsetup':
        GoRouter.of(context).push(AppRouteName.paymentSetupPage);
        break;
      case 'catalog':
        GoRouter.of(context).push(AppRouteName.catalogTypePage);
        break;
      case 'support':
        GoRouter.of(context).push(AppRouteName.supportPage);
        break;
      case 'help':
        context.push(AppRouteName.helpPage);
        break;
      case 'aboutus':
        GoRouter.of(context).push(AppRouteName.aboutUpListPage);
        break;
      case 'lovojsetup':
        GoRouter.of(context).push(AppRouteName.lovojSetupPage);
        break;
      case 'permission':
        Navigator.push(
          context,
          MaterialPageRoute(
            fullscreenDialog: true,
            barrierDismissible: false,
            builder: (context) => const PermissionPage(),
          ),
        );
        break;
      case 'website':
        await _launchWebsite(context);
        break;
      case 'upload_vedio':
        // Handle video upload
        break;
    }
  }

  Future<void> _launchWebsite(BuildContext context) async {
    final url = Uri.parse('https://lovoj.com');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ReusableSnackbar(
        message: 'Cannot launch website',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
    }
  }
}
