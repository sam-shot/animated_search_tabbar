import 'dart:ui';

import 'package:flutter/material.dart';

class AnimatedTabSearch extends StatefulWidget {
  const AnimatedTabSearch({super.key, required this.duration});

  final Duration duration;

  @override
  State<AnimatedTabSearch> createState() => _AnimatedTabSearchState();
}

class _AnimatedTabSearchState extends State<AnimatedTabSearch>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late Animation<double> _widthAnimation;

  @override
  void initState() {
    super.initState();
    _mainController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _widthAnimation = CurvedAnimation(
      parent: _mainController,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeInBack,
    );
  }

  @override
  void dispose() {
    _mainController.dispose();
    super.dispose();
  }

  void open() {
    if (_mainController.isCompleted) return;
    _mainController.forward();
  }

  void close() {
    if (_mainController.isDismissed) return;
    _mainController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: AnimatedBuilder(
        animation: _widthAnimation,
        builder: (context, child) {
          double t = _widthAnimation.value;
          double searchWidth = 55 + (225 * t);
          double tabWidth = 280 - (225 * t);
      
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Container(
                width: searchWidth,
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withAlpha(22),
                      blurRadius: 15,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    if (t > 0.2)
                      Center(
                        child: OverflowBox(
                          minWidth: 0,
                          maxWidth: 280,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              SizedBox(height: 55, width: 48),
                              Expanded(
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    border: InputBorder.none,
                                    hintText: 'Search',
                                    hintStyle: TextStyle(
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (t < 1)
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: (1 - t) * 10,
                              sigmaY: (1 - t) * 10,
                            ),
                            child: Container(
                              color: Colors.white.withAlpha(30),
                            ),
                          ),
                        ),
                      ),
      
                    OverflowBox(
                      minWidth: 0,
                      maxWidth: 55,
                      alignment: Alignment.centerLeft,
                      child: _BouncingTab(
                        scale: 1.3,
                        duration: Duration(milliseconds: 50),
                        onTap: _mainController.isCompleted
                            ? null
                            : () => open(),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 55,
                              height: 55,
                              child: Icon(Icons.search, size: 30),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      
              Container(
                width: tabWidth,
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withAlpha(22),
                      blurRadius: 15,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    if (t < 0.95)
                      Padding(
                        padding: const EdgeInsets.all(3),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: OverflowBox(
                            minWidth: 0,
                            maxWidth: 274,
                            alignment: Alignment.centerRight,
                            child: TabBar(
                              indicator: BoxDecoration(
                                color: Colors.deepOrange.withAlpha(30),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              indicatorAnimation:
                                  TabIndicatorAnimation.elastic,
                              indicatorSize: TabBarIndicatorSize.tab,
                              padding: EdgeInsets.zero,
                              labelPadding: EdgeInsets.zero,
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.deepOrange,
                              ),
                              splashBorderRadius: BorderRadius.circular(30),
                              dividerHeight: 0,
                              tabs: [
                                Tab(
                                  child: Builder(
                                    builder: (context) {
                                      return _BouncingTab(
                                        onTap: () =>
                                            DefaultTabController.of(
                                              context,
                                            ).animateTo(0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          spacing: 4,
                                          children: [
                                            Icon(
                                              Icons
                                                  .local_fire_department_rounded,
                                              size: 20,
                                            ),
                                            Text('Popular'),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Tab(
                                  child: Builder(
                                    builder: (context) {
                                      return _BouncingTab(
                                        onTap: () =>
                                            DefaultTabController.of(
                                              context,
                                            ).animateTo(1),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          spacing: 4,
                                          children: [
                                            Icon(
                                              Icons.favorite_rounded,
                                              size: 18,
                                            ),
                                            Text('Favourites'),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
      
                    if (t > 0.05)
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: t * 5,
                              sigmaY: t * 5,
                            ),
                            child: Container(
                              color: Colors.white.withAlpha(30),
                            ),
                          ),
                        ),
                      ),
                    if (t > 0.4)
                      OverflowBox(
                        minWidth: 0,
                        maxWidth: 55,
                        alignment: Alignment.centerRight,
                        child: _BouncingTab(
                          onTap: () => close(),
                          scale: 1.3,
                          duration: Duration(milliseconds: 50),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 55,
                                height: 55,
                                child: Icon(Icons.close, size: 30),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BouncingTab extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  final Duration duration;

  const _BouncingTab({
    required this.child,
    this.onTap,
    this.scale = 1.15,
    this.duration = const Duration(milliseconds: 80),
  });

  @override
  State<_BouncingTab> createState() => _BouncingTabState();
}

class _BouncingTabState extends State<_BouncingTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scale = Tween<double>(begin: 1.0, end: widget.scale).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.fastEaseInToSlowEaseOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _triggerAnimation() {
    if (widget.onTap == null) return;
    _controller.forward().then((_) => _controller.reverse());
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _triggerAnimation,
      behavior: HitTestBehavior.opaque,
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}
