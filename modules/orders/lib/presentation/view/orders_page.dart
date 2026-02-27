import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key, required this.router});
  final OrderItemRouter router;

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<OrderStatuses> statuses = [
    OrderStatuses.pending,
    OrderStatuses.accepted,
    OrderStatuses.rejected,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: statuses.length, vsync: this);

    _setupTabListener();

    if (mounted) {
      _getData();
    }
  }

  void _getData() {
    context.read<OrdersBloc>().add(
          const GetOrdersEvent(),
        );
  }

  void _setupTabListener() {
    _tabController.addListener(() {
      if (_tabController.indexIsChanging == false &&
          _tabController.index != _tabController.previousIndex) {
        _getData();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<OrdersEntity> _getOrdersForStatus(
      OrdersState state, OrderStatuses status) {
    if (status == OrderStatuses.pending) {
      return state.inProgressOrders;
    } else if (status == OrderStatuses.accepted) {
      return state.acceptedOrders;
    } else if (status == OrderStatuses.rejected) {
      return state.rejectedOrders;
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final locale = context.locale;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 36.h,
            left: 20.w,
            right: 20.w,
          ),
          child: OrderHeader(),
        ),
        SizedBox(height: 33.5.h),
        TabBar(
          controller: _tabController,
          indicatorColor: colors.accountColors.messageStatus,
          labelColor: colors.accountColors.messageStatus,
          unselectedLabelColor: colors.button.iconInactive,
          tabs: [
            Tab(text: locale.active),
            Tab(text: locale.done),
            Tab(text: locale.rejected),
          ],
        ),
        Expanded(
          child: BlocBuilder<OrdersBloc, OrdersState>(
            builder: (context, state) {
              if (state.getOrderStatus.isSuccess) {
                return TabBarView(
                  controller: _tabController,
                  children: statuses.map(
                    (status) {
                      final orders = _getOrdersForStatus(state, status);

                      if (orders.isEmpty) {
                        return ShowEmptyIcon(
                          status: status,
                        );
                      }

                      return ListView.builder(
                        padding: EdgeInsets.all(14),
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          return OrderItemWidget(
                            ordersEntity: order,
                            router: widget.router,
                            function: () {
                              widget.router.navigateToOrderItems(
                                context,
                                order.id,
                              );
                            },
                          );
                        },
                      );
                    },
                  ).toList(),
                );
              } else if (state.getOrderStatus.isLoading) {
                return ShowLoader();
              } else {
                return ShowErrorText();
              }
            },
          ),
        ),
        SizedBox(
          height: 80,
        ),
      ],
    );
  }
}
