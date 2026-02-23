import 'package:flutter/material.dart';
import 'package:gymtracker/widgets/calender_widget.dart';
import 'package:gymtracker/widgets/report_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          // 1. SliverAppBar with Background Image
          SliverAppBar(
            expandedHeight: 260,
            pinned: false, // Keeps the title visible when scrolled
            stretch: true, // Elastic effect when pulling down
            elevation: 0,
            scrolledUnderElevation: 0,

            backgroundColor: Colors.transparent, // Keeps it transparent always
            surfaceTintColor: Colors.transparent,

            flexibleSpace: FlexibleSpaceBar(
              // title: Text(
              //   'Dashboard',
              //   style: theme.textTheme.headlineLarge?.copyWith(
              //     fontSize: 28, // Slightly smaller to fit as a pinned title
              //     color: Colors.white,
              //     shadows: [
              //       const Shadow(blurRadius: 10, color: Colors.black54),
              //     ],
              //   ),
              // ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    "https://i.pinimg.com/736x/f6/71/ac/f671ac540b9f861560f8567fb964ec60.jpg",
                    fit: BoxFit.cover,
                  ),
                  // Subtle dark overlay to ensure text readability
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          colorScheme.surface.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // // 2. The Horizontal Action Cards
          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(
          //       vertical: 24.0,
          //       horizontal: 16.0,
          //     ),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceAround,
          //       children: [
          //         CardWidget(
          //           img: SvgPicture.asset(
          //             "assets/images/camera.svg",
          //             color: colorScheme.primary,
          //           ),
          //           onTap: () {},
          //           title: "Camera",
          //         ),
          //         CardWidget(
          //           img: SvgPicture.asset(
          //             "assets/images/food.svg",
          //             color: colorScheme.primary,
          //           ),
          //           onTap: () {},
          //           title: "Diet",
          //         ),
          //         CardWidget(
          //           img: SvgPicture.asset(
          //             "assets/images/dumbbell.svg",
          //             color: colorScheme.primary,
          //           ),
          //           onTap: () {},
          //           title: "Routine",
          //         ),
          //       ],
          //     ),
          //   ),
          // ),

          // 3. SliverList for Main Content (Calendar & Graphs)
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.only(left: 18.0, bottom: 8),
                child: Text("Streak", style: theme.textTheme.headlineMedium),
              ),
              const CalenderWidget(),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(left: 18.0, bottom: 8),
                child: Text("Graphs", style: theme.textTheme.headlineMedium),
              ),
              const ReportWidget(),
            ]),
          ),

          // 4. FillRemaining for Quotes
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 120.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.format_quote,
                    color: colorScheme.primary.withOpacity(0.4),
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "\"The only bad workout is the one that didn't happen.\"",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
