import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/accounts/accounts_list.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';;

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Accounts',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24)),
          child: Column(
            children: [
              ListView.separated(
                  padding: EdgeInsets.only(top: ScreenUtil().setHeight(20)),
                  separatorBuilder: (context, index) => SizedBox(
                        height: 20,
                      ),
                  shrinkWrap: true,
                  itemCount: accountsList.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 0,
                      child: ListTile(
                        onTap: () {
                          // if (index == 0) {
                          //   GoRouter.maybeOf(context)
                          //       ?.push(AppRouteName.accountsListCustomerRouteName);
                          // }
                        },
                        shape: RoundedRectangleBorder(
                          side: BorderSide(width: 2, color: Color(0xffE8E6EA)),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        leading: accountsList[index].image,
                        title: ReusableText(
                          text: accountsList[index].title,
                          textStyle: TextStyle(
                            fontSize: ScreenUtil().setSp(16),
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_sharp,
                          color: AppColor.pinkButton,
                        ),
                      ),
                    );
                  }),
            ],
          ),
        ),
      )),
    );
  }
}
