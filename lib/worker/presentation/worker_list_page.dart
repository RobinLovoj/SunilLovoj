import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_state.dart';
import 'package:lovoj/worker/presentation/user_listing_card.dart';
import 'package:lovoj/worker/state/worker_state.dart';
import 'package:lovoj/worker/widget/show_popup.dart';

class ListedWorkerPage extends HookWidget {
  ListedWorkerPage();

  @override
  Widget build(BuildContext context) {
    final _searchController = useTextEditingController();
    var expandedIndex = useState<int>(-1);
    var _noUserFound = useState<bool>(false);
    var _filteredWorkers = useState<List<Workers>>([]);
    var _workers = useState<List<Workers>>([]);
    var _isLoading = useState<bool>(true);

    void _searchWorker(String query) {
      if (_isLoading.value) {
        return;
      }
      if (query.trim().length == 0) {
        _filteredWorkers.value = [];
        _filteredWorkers.notifyListeners();
        _noUserFound.value = false;
        _noUserFound.notifyListeners();
      }

      final List<Workers> allWorkers = List.from(_workers.value);
      List<Workers> _searchResult = [];

      if (RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(query)) {
        allWorkers.forEach((worker) {
          if (worker.email?.toLowerCase().contains(query.toLowerCase()) == true) {
            _searchResult.add(worker);
          }
        });
      } else {
        allWorkers.forEach((worker) {
          if (worker.name?.toLowerCase().contains(query.toLowerCase()) == true) {
            _searchResult.add(worker);
          }
        });
      }

      _filteredWorkers.value = _searchResult;
      _filteredWorkers.notifyListeners();
      _noUserFound.value = _searchResult.isEmpty;
      _noUserFound.notifyListeners();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Users',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: ReusableSearchBox(
                textController: _searchController,
                searchHint: "Search Users",
                onSearchTap: (query) {
                  _searchWorker(query);
                },
                onSearchQuery: (value) {
                  _searchWorker(value);
                },
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: ReusableButton(
                hight: 43.h,
                width: 152.w,
                isBoxDecoration: true,
                onPressed: () async {
                  AdduserPopup(worker: null).showAddUserPop(context: context);
                },
                prefixIcon: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 24.sp,
                ),
                text: " ADD USER",
                style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            BlocConsumer<WorkerBloc, WorkerState>(
              listener: (context, state) {
                if (state is ListedWorkerState && state.apiResult == ApiStatusEnum.success) {
                  _workers.value = state.listedWorkerModel?.workers ?? [];
                  _workers.notifyListeners();
                  _isLoading.value = false;
                  _isLoading.notifyListeners();
                }
              },
              builder: (context, state) {
                if (_isLoading.value) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: WorkerSekelton(),
                  );
                }

                if (_noUserFound.value) {
                  return Center(child: ReusableText(text: 'User not found'));
                }

                if (_workers.value.isEmpty) {
                  return Center(
                    child: ReusableEmptyBox(
                      productTitle: 'To Add User Click on Add User Button Above.',
                      productname: 'No Worker Found',
                    ),
                  );
                }

                final List<Workers> listToShow =
                    _filteredWorkers.value.isNotEmpty ? _filteredWorkers.value : _workers.value;
                return Expanded(
                  flex: 5,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    separatorBuilder: (context, index) => SizedBox(
                      height: 10.h,
                    ),
                    itemCount: listToShow.length,
                    physics: BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final worker = listToShow[index];
                      return GestureDetector(
                        onTap: () {
                          expandedIndex.value = (expandedIndex.value != index) ? index : -1;
                        },
                        child: UserListingCard(
                          index: index,
                          worker: worker,
                          onDeleted: () {
                            BlocProvider.of<WorkerBloc>(context).add(ListedWorkerEvent());
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
