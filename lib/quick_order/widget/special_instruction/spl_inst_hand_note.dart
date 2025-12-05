import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_page.dart';

class SplInstHandNoteWidget extends HookWidget {
  final QuickOrderBloc bloc;
  final ValueNotifier isNote;
  final ValueNotifier isVoice;
  final List<String> instructionHandNotes;
  final OnRemoveInstructionItem onRemoveInstructionItem;
  final Function(String value) onHandNoteSaved;
  const SplInstHandNoteWidget({
    super.key,
    required this.bloc,
    required this.instructionHandNotes,
    required this.isNote,
    required this.isVoice,
    required this.onRemoveInstructionItem,
    required this.onHandNoteSaved,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuickOrderBloc, QuickOrderState>(
      bloc: bloc,
      listener: (context, state) {},
      builder: (context, state) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1.w,
                            color: AppColor.pinkButton,
                          ),
                        ),
                        child: Center(
                          child: ReusableSvg(
                            imageName: 'assets/new_svg/pencil_edit.svg',
                            width: 22.w,
                            height: 22.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableText(
                        text: "Hand Notes",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (state is QuickOrderVoiceNodeUploading) return;

                    showModalBottomSheet(
                      context: context,
                      isDismissible: false,
                      barrierColor: Colors.black.withValues(alpha: 0.7),
                      enableDrag: true,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      useSafeArea: true,
                      showDragHandle: false,
                      builder: (ctx) {
                        return HookBuilder(builder: (ctx) {
                          var _notes = useState<String>("");

                          return Container(
                            padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
                            height: 600.h,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(height: 20.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: "Hand Notes",
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20.sp,
                                    ),
                                    ReusableCloseIcon(
                                      onTap: () {
                                        context.pop();
                                      },
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                ReusableTextField(
                                  maxLine: 6,
                                  autofocus: true,
                                  hintText: "Add Hand Notes....",
                                  onChanged: (value) {
                                    _notes.value = value;
                                  },
                                ),
                                SizedBox(height: 25.h),
                                Align(
                                  alignment: Alignment.center,
                                  child: ReusableButton(
                                    hight: 47.h,
                                    buttonBackgroundColor: _notes.value.length > 0 ? AppColor.pinkButton : Colors.grey,
                                    onPressed: () async {
                                      if (_notes.value.length > 0) {
                                        try {
                                          onHandNoteSaved(_notes.value);
                                          context.pop();
                                        } catch (e) {
                                          debugPrint("Error inserting hand note: $e");
                                        }
                                      }
                                    },
                                    text: 'Save',
                                  ),
                                ),
                              ],
                            ),
                          );
                        });
                      },
                    );
                  },
                  child: Container(
                    width: 100.w,
                    height: 37.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        width: 1.w,
                        color: AppColor.pinkButton.withAlpha(87),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: ReusableText(
                      text: "+ Add New",
                      color: AppColor.pinkButton,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (ctx, hIndex) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: Color(0xffCBCBCB),
                    ),
                    color: Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: 'Note ${hIndex + 1}',
                            fontWeight: FontWeight.w600,
                            fontSize: 12.sp,
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          ReusableCloseIcon(
                            icon: Feather.trash,
                            onTap: () {
                              onRemoveInstructionItem(
                                onYes: () async {
                                  if ((instructionHandNotes.length) > hIndex) {
                                    instructionHandNotes.removeAt(hIndex);
                                  }
                                },
                                title: 'Delete Hand Notes',
                                message:
                                    'Are you sure you want to remove this Hand Note. Remember You will loose this sketch Permanently.',
                              );
                            },
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: ReusableText(
                              text: instructionHandNotes[hIndex],
                              maxLines: 6,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (ctx, index) => SizedBox(
                height: 10.h,
              ),
              itemCount: instructionHandNotes.length,
              shrinkWrap: true,
              addRepaintBoundaries: true,
            )
          ],
        );
      },
    );
  }
}
