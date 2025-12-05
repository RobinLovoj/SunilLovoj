import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';

class SectionItem {
  final String title;
  final String subtitle;
  final Widget image;
  final Color cardColor;

  const SectionItem({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.cardColor,
  });
}

class AreYouPage extends HookWidget {
  const AreYouPage({super.key});

  static final _sectionItems = [
    SectionItem(
      image: ReusableImage(
        height: 120.h,
        width: 120.w,
        boxFit: BoxFit.contain,
        assetsImageName: PngImages.designer1,
        reusableImageType: ReusableImageType.Assets,
      ),
      title: "Women's Specialist",
      subtitle:
          'Tailors or designers who specialize in women’s clothing such as sarees, blouses, suits, dresses, and more.',
      cardColor: const Color(0xFFFFF0F5),
    ),
    SectionItem(
      image: ReusableImage(
        height: 120.h,
        width: 120.w,
        boxFit: BoxFit.contain,
        assetsImageName: PngImages.tailor,
        reusableImageType: ReusableImageType.Assets,
      ),
      title: "Men's Specialist",
      subtitle: 'Tailors or designers focusing on men’s attire like shirts, trousers, suits, sherwanis, and more.',
      cardColor: const Color(0xFFF0F8FF),
    ),
    SectionItem(
      image: ReusableImage(
        height: 120.h,
        width: 120.w,
        boxFit: BoxFit.contain,
        assetsImageName: PngImages.boutique,
        reusableImageType: ReusableImageType.Assets,
      ),
      title: "Both Women's & Men's",
      subtitle: 'Tailors or boutiques that cater to both men’s and women’s fashion, offering a unisex service.',
      cardColor: const Color(0xFFF5F5F5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState<int>(-1);
    final selectedItem = useState<SectionItem?>(null);
    final secureStorage = useMemoized(() => SecureStorage());
    final globalDataCubit = context.read<GlobalDataCubit>();

    final scaleControllers = List.generate(
        _sectionItems.length,
        (index) => useAnimationController(
              duration: const Duration(milliseconds: 400),
            ));

    final borderControllers = List.generate(
        _sectionItems.length,
        (index) => useAnimationController(
              duration: const Duration(milliseconds: 300),
            ));

    final elevationControllers = List.generate(
        _sectionItems.length,
        (index) => useAnimationController(
              duration: const Duration(milliseconds: 350),
            ));

    useEffect(() {
      for (var i = 0; i < scaleControllers.length; i++) {
        scaleControllers[i].addStatusListener((status) {
          if (status == AnimationStatus.dismissed) {
            scaleControllers[i].value = 0;
          }
        });
      }

      for (var i = 0; i < borderControllers.length; i++) {
        borderControllers[i].addStatusListener((status) {
          if (status == AnimationStatus.dismissed) {
            borderControllers[i].value = 0;
          }
        });
      }

      for (var i = 0; i < elevationControllers.length; i++) {
        elevationControllers[i].addStatusListener((status) {
          if (status == AnimationStatus.dismissed) {
            elevationControllers[i].value = 0;
          }
        });
      }

      return null;
    }, []);

    final headerWidget = useMemoized(
        () => _buildHeader(
              isNextEnabled: selectedIndex.value != -1 && selectedItem.value != null,
              onNext: () {
                final job = selectedItem.value?.title ?? 'Both Ladies & Gents';
                GoRouter.of(context).push(
                  "${AppRouteName.onboardingWizardPage}?job=$job",
                );
              },
              onSkip: () async {
                await secureStorage.writeSecureData(
                  key: StorageKey.PROFILE_SKIP,
                  value: DateTime.now().toIso8601String(),
                );
                if (context.mounted) {
                  GoRouter.of(context).go(
                    '${AppRouteName.homeRouteName}/${globalDataCubit.storeType}',
                  );
                }
              },
            ),
        [selectedItem.value, selectedIndex.value]);

    final gridSection = useMemoized(() => _buildGridSection(
          sectionItems: _sectionItems,
          selectedIndex: selectedIndex.value,
          scaleControllers: scaleControllers,
          borderControllers: borderControllers,
          elevationControllers: elevationControllers,
          onItemTap: (index, item) => _handleGridItemTap(
            index,
            item,
            selectedIndex,
            selectedItem,
            scaleControllers,
            borderControllers,
            elevationControllers,
            context,
          ),
        ));

    return Scaffold(
      backgroundColor: Colors.white,
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          showExitPopup(context);
        },
        child: SafeArea(
          child: Column(
            children: [
              headerWidget,
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 10.h),
                      gridSection,
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _handleGridItemTap(
    int index,
    SectionItem item,
    ValueNotifier<int> selectedIndex,
    ValueNotifier<SectionItem?> selected,
    List<AnimationController> scaleControllers,
    List<AnimationController> borderControllers,
    List<AnimationController> elevationControllers,
    BuildContext context,
  ) {
    final previouslySelected = selectedIndex.value;

    if (previouslySelected == index) return;

    if (previouslySelected != -1) {
      scaleControllers[previouslySelected].reverse();
      borderControllers[previouslySelected].reverse();
      elevationControllers[previouslySelected].reverse();
    }

    selectedIndex.value = index;
    scaleControllers[index].reset();
    borderControllers[index].reset();
    elevationControllers[index].reset();

    scaleControllers[index].forward();
    borderControllers[index].forward();
    elevationControllers[index].forward();

    selected.value = item;
    selected.notifyListeners();
  }

  static Widget _buildHeader(
      {required bool isNextEnabled, required VoidCallback onSkip, required VoidCallback onNext}) {
    return Padding(
      padding: EdgeInsets.only(left: 18.w, right: 24.w, top: 16.h),
      child: Row(
        children: [
          TextButton(
            onPressed: onSkip,
            child: ReusableText(
              text: 'Skip',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.greyText,
            ),
          ),
          Expanded(
            child: Center(
              child: ReusableText(
                text: 'Are You ?',
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: AppColor.black,
              ),
            ),
          ),
          TextButton(
            onPressed: isNextEnabled ? onNext : () {},
            child: ReusableText(
              text: 'Next',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: isNextEnabled ? AppColor.pinkText : AppColor.white,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildGridSection({
    required List<SectionItem> sectionItems,
    required int selectedIndex,
    required List<AnimationController> scaleControllers,
    required List<AnimationController> borderControllers,
    required List<AnimationController> elevationControllers,
    required Function(int, SectionItem) onItemTap,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisExtent: 280.h,
          mainAxisSpacing: 16.h,
        ),
        itemCount: sectionItems.length,
        itemBuilder: (context, index) => _GridItem(
          item: sectionItems[index],
          isSelected: selectedIndex == index,
          scaleController: scaleControllers[index],
          borderController: borderControllers[index],
          elevationController: elevationControllers[index],
          onTap: () => onItemTap(index, sectionItems[index]),
        ),
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  final SectionItem item;
  final bool isSelected;
  final AnimationController scaleController;
  final AnimationController borderController;
  final AnimationController elevationController;
  final VoidCallback onTap;

  const _GridItem({
    required this.item,
    required this.isSelected,
    required this.scaleController,
    required this.borderController,
    required this.elevationController,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          scaleController,
          borderController,
          elevationController,
        ]),
        builder: (context, child) {
          // Define all animations with their curves
          final scale = Tween<double>(begin: 1.0, end: 1.03).animate(
            CurvedAnimation(
              parent: scaleController,
              curve: Curves.easeInOutBack,
            ),
          );

          final borderWidth = Tween<double>(begin: 0, end: 2.w).animate(
            CurvedAnimation(
              parent: borderController,
              curve: Curves.easeOutCubic,
            ),
          );

          final elevation = Tween<double>(begin: 4, end: 12).animate(
            CurvedAnimation(
              parent: elevationController,
              curve: Curves.easeOutQuad,
            ),
          );

          final borderColor = ColorTween(
            begin: Colors.transparent,
            end: AppColor.pinkButton,
          ).animate(
            CurvedAnimation(
              parent: borderController,
              curve: Curves.easeInOut,
            ),
          );

          return Transform.scale(
            scale: scale.value,
            child: Container(
              margin: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: item.cardColor,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1 * (elevation.value / 12)),
                    blurRadius: elevation.value,
                    offset: Offset(0, elevation.value / 2),
                  ),
                ],
                border: Border.all(
                  color: borderColor.value ?? Colors.transparent,
                  width: borderWidth.value,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOutBack,
                    transform: Matrix4.identity()..scale(isSelected ? 1.05 : 1.0),
                    child: item.image,
                  ),
                  SizedBox(height: 16.h),
                  AnimatedDefaultTextStyle(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppColor.pinkText : AppColor.black,
                    ),
                    child: Text(
                      item.title,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: AnimatedDefaultTextStyle(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: isSelected ? AppColor.pinkText.withValues(alpha: 0.8) : Colors.grey.shade600,
                      ),
                      child: Text(
                        item.subtitle,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
