import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
  bool _isMenuOpen = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() => _isMenuOpen = !_isMenuOpen);
    _isMenuOpen ? _controller.forward() : _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ✅ Main navbar
        Material(
          elevation: 2,
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 700;

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Redeemer's Cross",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isMobile)
                      IconButton(
                        icon: AnimatedIcon(
                          icon: AnimatedIcons.menu_close,
                          progress: _controller,
                        ),
                        onPressed: _toggleMenu,
                      )
                    else
                      Row(
                        children: [
                          _navButton(context, 'Home', '/'),
                          _navButton(context, 'About', '/about'),
                          _navButton(context, 'Contact', '/contact'),
                          _navButton(context, 'Donate', '/donate'),
                        ],
                      ),
                  ],
                );
              },
            ),
          ),
        ),

        // ✅ Fullscreen overlay for mobile drawer
        if (_isMenuOpen)
          Stack(
            children: [
              // Semi-transparent background overlay
              GestureDetector(
                onTap: _toggleMenu,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _isMenuOpen ? 0.5 : 0,
                  child: Container(color: Colors.black),
                ),
              ),
              Container(
                width: double.infinity,
                color: Theme.of(context).colorScheme.surface,
                padding: const EdgeInsets.symmetric(
                  vertical: 100,
                  horizontal: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _drawerItem(context, 'Home', '/'),
                    _drawerItem(context, 'About', '/about'),
                    _drawerItem(context, 'Contact', '/contact'),
                    _drawerItem(context, 'Donate', '/donate'),
                    // const Spacer(),
                    // Text(
                    //   "© 2025 Redeemer's Cross",
                    //   style: Theme.of(context).textTheme.bodySmall,
                    // ),
                  ],
                ),
              ),

              // Slide-out menu
              // AnimatedPositioned(
              //   duration: const Duration(milliseconds: 300),
              //   right: _isMenuOpen ? 0 : -260,
              //   top: 0,
              //   bottom: 0,
              //   child: Container(
              //     width: 260,
              //     color: Theme.of(context).colorScheme.surface,
              //     padding: const EdgeInsets.symmetric(
              //       vertical: 100,
              //       horizontal: 24,
              //     ),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         _drawerItem(context, 'Home', '/'),
              //         _drawerItem(context, 'About', '/about'),
              //         _drawerItem(context, 'Contact', '/contact'),
              //         _drawerItem(context, 'Donate', '/donate'),
              //         // const Spacer(),
              //         // Text(
              //         //   "© 2025 Redeemer's Cross",
              //         //   style: Theme.of(context).textTheme.bodySmall,
              //         // ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
      ],
    );
  }

  Widget _navButton(BuildContext context, String label, String route) {
    return TextButton(
      onPressed: () => GoRouter.of(context).go(route),
      child: Text(label),
    );
  }

  Widget _drawerItem(BuildContext context, String label, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).go(route);
          _toggleMenu();
        },
        child: Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
