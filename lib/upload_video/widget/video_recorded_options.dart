import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class RecordedVideoOptions extends HookWidget {
  final Size size;
  final VoidCallback onTextOption;
  final VoidCallback onTrimOption;
  final VoidCallback onFiltersOption;
  final VoidCallback onVoiceoverOption;
  final VoidCallback onQAOption;

  const RecordedVideoOptions({
    required this.size,
    required this.onTextOption,
    required this.onTrimOption,
    required this.onFiltersOption,
    required this.onVoiceoverOption,
    required this.onQAOption,
  });

  @override
  Widget build(BuildContext context) {
    var _cameraOptionsHide = useState<bool>(false);

    useEffect(() {
      Future.microtask(() {
        Future.delayed(Duration(seconds: 5), () {
          if (context.mounted) {
            _cameraOptionsHide.value = true;
          }
        });
      });
      return () {};
    }, []);
    return SizedBox(
      width: size.width,
      height: size.height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _cameraOptionsHide.value == false
              ? Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 15.h,
                      ),
                      SizedBox(
                        height: 35.h,
                        child: Center(
                          child: ReusableText(
                            text: 'Text',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                      // SizedBox(
                      //   height: 15.h,
                      // ),
                      // SizedBox(
                      //   height: 35.h,
                      //   child: Center(
                      //     child: ReusableText(
                      //       text: 'Trim',
                      //       fontSize: 14.sp,
                      //       fontWeight: FontWeight.w600,
                      //       fontFamily: AppFont.poppins,
                      //       color: Color(0xffffffff),
                      //     ),
                      //   ),
                      // ),
                      SizedBox(
                        height: 15.h,
                      ),
                      SizedBox(
                        height: 35.h,
                        child: Center(
                          child: ReusableText(
                            text: 'Filter',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                      // SizedBox(
                      //   height: 15.h,
                      // ),
                      // SizedBox(
                      //   height: 30.h,
                      //   child: Center(
                      //     child: ReusableText(
                      //       text: 'Voiceover',
                      //       fontSize: 14.sp,
                      //       fontWeight: FontWeight.w600,
                      //       fontFamily: AppFont.poppins,
                      //       color: Color(0xffffffff),
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: 15.h,
                      // ),
                      // SizedBox(
                      //   height: 35.h,
                      //   child: Center(
                      //     child: ReusableText(
                      //       text: 'Q & A',
                      //       fontSize: 14.sp,
                      //       fontWeight: FontWeight.w600,
                      //       fontFamily: AppFont.poppins,
                      //       color: Color(0xffffffff),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                )
              : SizedBox.shrink(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 4.w,
              vertical: 20.h,
            ),
            decoration: BoxDecoration(
              color: Color(0xff272727).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(32.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.text_fields, color: Colors.white),
                  onPressed: onTextOption,
                ),
                // IconButton(
                //   icon: Icon(Icons.content_cut, color: Colors.white),
                //   onPressed: onTrimOption,
                // ),
                IconButton(
                  icon: Icon(Icons.filter, color: Colors.white),
                  onPressed: onFiltersOption,
                ),
                // IconButton(
                //   icon: Icon(Icons.mic, color: Colors.white),
                //   onPressed: onVoiceoverOption,
                // ),
                // IconButton(
                //   icon: Icon(Icons.question_answer, color: Colors.white),
                //   onPressed: onQAOption,
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
