// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
// import 'package:lovoj/filter/bloc/filter_bloc.dart';
// import 'package:lovoj/filter/bloc/filter_event.dart';
// import 'package:lovoj/filter/bloc/filter_state.dart';
// import 'package:lovoj/filter/filter_list.dart';
// import 'package:lovoj/find_fabric/model/find_fabric_model.dart';

// import '../app/aap_widgets/reusable_button/reusable_button.dart';
// import '../app/aap_widgets/reusable_text/reusable_text.dart';
// import '../app/app_bar/reusable_appbar.dart';
// import '../app/app_responsive/responsive.dart';

// class lterDrawer extends StatefulWidget {
//   @override
//   _FilterDrawerState createState() => _FilterDrawerState();
// }

// class _FilterDrawerState extends State<FilterDrawer> {
//   List<bool> isOpenList = [];
//   List<bool> isCategory = [];
//   List<bool> isChecked = [];
//   int currentIndex = -1;
//   @override
//   void initState() {
//     super.initState();
//     BlocProvider.of<FilterBloc>(context).add(FilterProductEvent(

//     ));
//     isOpenList = List.generate(filter.length, (index) => false);
//     isChecked = List.generate(filter.length, (index) => false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     TextStyle textStyle = const TextStyle(
//       color: Color(0xff0172B6),
//       fontSize: 18,
//       fontWeight: FontWeight.w400,
//     );
//     return Scaffold(
//       appBar: ReusableAppBar(
//         onPressed: () {
//           Navigator.pop(context);
//         },
//         title: ReusableText(
//           text: 'Filter',
//           fontSize: 20.sp,
//           fontWeight: FontWeight.w400,
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     shrinkWrap: true,
//                     physics: const PageScrollPhysics(),
//                     itemCount: filter.length,
//                     itemBuilder: (BuildContext context, int index) => Column(
//                       children: [
//                         ListTile(
//                           onTap: () {
//                             setState(() {
//                               currentIndex = index;
//                               isOpenList[index] = true;
//                             });
//                           },
//                           tileColor: currentIndex == index
//                               ? Colors.white
//                               : Color.fromARGB(255, 175, 205, 224),
//                           leading: filter[index].image,
//                           title: ReusableText(
//                             text: filter[index].title,
//                             textStyle: TextStyle(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 BlocBuilder<FilterBloc, FilterState>(
//                   builder: (context, state) {

//                     return SizedBox(
//                       width: MediaQuery.of(context).size.width * 0.5,
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 0.0, vertical: 0.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(left: 8, right: 10),
//                               child: ReusableTextField(
//                                 fillColor: Color(0xffE8E8E8),
//                                 hintText: 'Search for Brand',
//                                 suffixIcon: Icon(
//                                   Icons.search,
//                                   color: Color(0xff717171),
//                                 ),
//                               ),
//                             ),
//                    ////// Visisble  \\\\\\\\

//                    if(currentIndex==0)...[
//                      ListBody(children: state.filterModel?.fabricCategory!.map((e) => CheckboxListTile(value: e.contains(e), onChanged: (value) =>  isCategory.add(value??false),

//                         contentPadding: EdgeInsets.symmetric(
//                                horizontal: 0.0, vertical: 0.0),
//                            visualDensity: VisualDensity.compact,
//                            title: ReusableText(text: state.filterModel?.fabricCategory?[0].toString()),       controlAffinity:
//                                ListTileControlAffinity.leading,
//                      )   ).toList()??<Widget>[],)
//                    ],

//                      if(currentIndex==1)...[
//                      ListBody(children: state.filterModel?.fabricBrand!.map((e) => CheckboxListTile(value: e.contains(e), onChanged: (value) =>  isCategory.add(value??false),

//                         contentPadding: EdgeInsets.symmetric(
//                                horizontal: 0.0, vertical: 0.0),
//                            visualDensity: VisualDensity.compact,
//                            title: ReusableText(text: state.filterModel?.fabricBrand?[0].toString()),       controlAffinity:
//                                ListTileControlAffinity.leading,
//                      )   ).toList()??<Widget>[],)
//                    ],

//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                   left: 10, right: 10, bottom: 10, top: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   SizedBox(
//                     width: 160.w,
//                     height: 40.h,
//                     child: ElevatedButton(
//                       child: const ReusableText(
//                         text: 'Cancel',
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xff000000),
//                       ),
//                       style: ButtonStyle(
//                         backgroundColor:
//                             MaterialStateProperty.all(Colors.white),
//                         side: MaterialStateProperty.all(
//                           const BorderSide(
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//                       onPressed: () {},
//                     ),
//                   ),
//                   const SizedBox(width: 20),
//                   SizedBox(
//                     width: 160.w,
//                     height: 40.h,
//                     child: ReusableButton(
//                       onPressed: () {},
//                       text: 'Apply Filter',
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//          // Visibility(
//                             //     visible: isOpenList[0],
//                             //     child: ListView.builder(
//                             //       physics: const PageScrollPhysics(),
//                             //       shrinkWrap: true,
//                             //       itemCount: state.filterModel?.fabricCategory?.length,
//                             //       itemBuilder: (_, int index) {
//                             //         return CheckboxListTile(
//                             //           contentPadding: EdgeInsets.symmetric(
//                             //               horizontal: 0.0, vertical: 0.0),
//                             //           visualDensity: VisualDensity.compact,
//                             //           title: ReusableText(text: state.filterModel?.fabricCategory?[0].toString()),
//                             //           value: isChecked[index],
//                             //           onChanged: (_) {
//                             //             if (isChecked[index]) {
//                             //               isChecked.remove(index);
//                             //             } else {
//                             //               isChecked.add(_!);
//                             //             }
//                             //           },
//                             //           controlAffinity:
//                             //               ListTileControlAffinity.leading,
//                             //         );
//                             //       },
//                             //     )),
