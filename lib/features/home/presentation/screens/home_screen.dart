import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/features/home/presentation/utils/responsive_layout.dart';
import 'package:mini_mall_frontend/core/widgets/global_snack_bar.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_bloc.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_event.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_state.dart';
import 'package:mini_mall_frontend/features/home/presentation/widgets/product_card.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // 首次加载数据
    context.read<PointsTaskBloc>().add(PointsTaskFetched());
    // 添加滚动监听
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  // 滚动监听回调
  void _onScroll() {
    // 如果滚动位置接近底部，则触发加载更多事件
    if (_isBottom) {
      context.read<PointsTaskBloc>().add(PointsTaskFetchMore());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    // 在离底部 150px 时就开始加载
    return currentScroll >= (maxScroll - 150);
  }

  // 下拉刷新事件
  Future<void> _onRefresh() async {
    context.read<PointsTaskBloc>().add(PointsTaskFetched());
  }

  // 检查是否需要因为内容不足以滚动而加载更多
  void _checkIfShouldLoadMore() {
    // 使用 addPostFrameCallback 确保在 UI 渲染完成后执行
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // 检查 ScrollController 是否还附加在视图上
      if (!_scrollController.hasClients) return;

      final state = context.read<PointsTaskBloc>().state;
      // 检查当前状态是否是 Loaded 且还有更多数据
      if (state is PointsTaskLoaded &&
          !state.hasReachedMax &&
          !state.isLoadingMore) {
        // 如果最大滚动范围为0，说明内容没有填满屏幕，无法滚动
        if (_scrollController.position.maxScrollExtent == 0) {
          // 触发加载更多事件
          context.read<PointsTaskBloc>().add(PointsTaskFetchMore());
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: BlocConsumer<PointsTaskBloc, PointsTaskState>(
        listener: (context, state) {
          if (state is PointsTaskError) {
            GlobalSnackBar.show(context, state.message);
          }
          if (state is PointsTaskLoaded) {
            // 检查是否需要立即加载下一页
            _checkIfShouldLoadMore();
          }
        },
        builder: (context, state) {
          // 初始和首次加载状态
          if (state is PointsTaskInitial ||
              (state is PointsTaskLoading && state.isFirstFetch)) {
            return const Center(child: CircularProgressIndicator());
          }
          // 错误状态
          if (state is PointsTaskError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(l10n.failedToLoad),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _onRefresh,
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          }
          // 加载成功或正在加载更多
          if (state is PointsTaskLoaded) {
            // 数据为空的情况
            if (state.pointsTask.isEmpty) {
              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverFillRemaining(
                      child: Center(child: Text(l10n.noProductsAvailable)),
                    ),
                  ],
                ),
              );
            }

            final crossAxisCount = ResponsiveLayout.getCrossAxisCount(
              screenWidth,
            );

            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    // floating: true,
                    snap: false,
                    bottom: PreferredSize(
                      preferredSize: const Size.fromHeight(32.0),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          16.0,
                          8.0,
                          16.0,
                          16.0,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // 判断屏幕宽度，如果大于768（典型的平板/桌面断点），则限制最大宽度
                              maxWidth: MediaQuery.of(context).size.width > 768
                                  ? MediaQuery.of(context).size.width * 2 / 3
                                  : double.infinity, // 在小屏幕上保持全宽
                            ),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: l10n.searchHint,
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHighest,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // 2. 热门推荐标题
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        16.0,
                        24.0,
                        16.0,
                        16.0,
                      ),
                      child: Text(
                        l10n.recommendedTasks,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  // 3. 商品网格
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount, // 使用动态计算的列数
                        mainAxisSpacing: 16.0,
                        crossAxisSpacing: 16.0,
                        childAspectRatio: 0.83,
                      ),
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final task = state.pointsTask[index];

                        return ProductCard(
                          task: task,
                          onRedeem: () {
                            GlobalSnackBar.show(
                              context,
                              l10n.redeem as Message?,
                            );
                          },
                        );
                      }, childCount: state.pointsTask.length),
                    ),
                  ),
                  if (state.isLoadingMore)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),

                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
