import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/config/cache/cache_const.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  double _dragExtent = 0.0;
  bool _isSlidComplete = false;

  final double _buttonHeight = 60.0;
  final double _buttonInnerPadding = 6.0;
  final double _buttonContentWidth = 140.0;
  final double _buttonContentHeight = 48.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.gradientLight, AppColors.gradientDark],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: MediaQuery.of(context).padding.top),
              const Spacer(flex: 4),
              // Animated headline text with staggered word reveal
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                        "Optimize.",
                        style: AppTextStyles.fontH0(color: AppColors.white),
                      )
                      .animate()
                      .fadeIn(duration: AppAnimations.medium, delay: 200.ms)
                      .slideX(
                        begin: -0.3,
                        end: 0,
                        duration: AppAnimations.medium,
                        curve: AppAnimations.defaultCurve,
                      ),
                  Text(
                        "Track.",
                        style: AppTextStyles.fontH0(color: AppColors.white),
                      )
                      .animate()
                      .fadeIn(duration: AppAnimations.medium, delay: 400.ms)
                      .slideX(
                        begin: -0.3,
                        end: 0,
                        duration: AppAnimations.medium,
                        curve: AppAnimations.defaultCurve,
                      ),
                  Text(
                        "Strengthen.",
                        style: AppTextStyles.fontH0(color: AppColors.white),
                      )
                      .animate()
                      .fadeIn(duration: AppAnimations.medium, delay: 600.ms)
                      .slideX(
                        begin: -0.3,
                        end: 0,
                        duration: AppAnimations.medium,
                        curve: AppAnimations.defaultCurve,
                      ),
                ],
              ),
              verticalSpace(4),
              Text(
                    'Your supply chain, synced in real time—from\nsourcing to delivery',
                    style: AppTextStyles.body3(color: AppColors.white),
                  )
                  .animate()
                  .fadeIn(duration: AppAnimations.medium, delay: 800.ms)
                  .slideY(
                    begin: 0.2,
                    end: 0,
                    duration: AppAnimations.medium,
                    curve: AppAnimations.defaultCurve,
                  ),
              const Spacer(),
              AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          return ScaleTransition(
                            scale: animation,
                            alignment: Alignment.centerRight,
                            child: child,
                          );
                        },
                    child: _isSlidComplete
                        ? _buildFinalButton()
                        : _buildSlidingButton(context),
                  )
                  .animate()
                  .fadeIn(duration: AppAnimations.medium, delay: 1000.ms)
                  .slideY(
                    begin: 0.3,
                    end: 0,
                    duration: AppAnimations.medium,
                    curve: AppAnimations.snappyCurve,
                  ),
              verticalSpace(10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlidingButton(BuildContext context) {
    final double maxSlideDistance =
        MediaQuery.of(context).size.width -
        24.0 * 2 -
        (_buttonContentWidth + _buttonInnerPadding * 2);

    double dragProgress = _dragExtent / maxSlideDistance;
    dragProgress = dragProgress.clamp(0.0, 1.0);

    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          _dragExtent = (_dragExtent + details.primaryDelta!).clamp(
            0.0,
            maxSlideDistance,
          );
          _isSlidComplete = _dragExtent >= maxSlideDistance;
        });
      },
      onHorizontalDragEnd: (details) {
        if (!_isSlidComplete) {
          setState(() {
            _dragExtent = 0;
          });
        }
      },
      child: Container(
        height: _buttonHeight,
        width: MediaQuery.of(context).size.width - 24.0 * 2,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: EdgeInsets.all(_buttonInnerPadding),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              left: _dragExtent,
              child: _buildButtonContent(),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: 1.0 - dragProgress,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    // Animated pulsing arrows
                    Icon(
                          Icons.keyboard_arrow_right,
                          color: Colors.white70,
                          size: 20,
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .fadeIn(duration: 300.ms)
                        .then(delay: 100.ms)
                        .fadeOut(duration: 300.ms),
                    Icon(
                          Icons.keyboard_arrow_right,
                          color: Colors.white70,
                          size: 20,
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .fadeIn(duration: 300.ms, delay: 100.ms)
                        .then(delay: 100.ms)
                        .fadeOut(duration: 300.ms),
                    Icon(
                          Icons.keyboard_arrow_right,
                          color: Colors.white70,
                          size: 20,
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .fadeIn(duration: 300.ms, delay: 200.ms)
                        .then(delay: 100.ms)
                        .fadeOut(duration: 300.ms),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinalButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: AnimatedTap(
        onTap: () async {
          await CacheHelper.set(
            key: CacheConstants.onboardingSeen,
            value: true,
          );
          if (!mounted) return;
          Navigator.pushNamed(context, Routes.selectRole);
        },
        scaleDown: 0.95,
        child: Container(
          height: _buttonHeight,
          width: _buttonContentWidth + _buttonInnerPadding * 2,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.all(_buttonInnerPadding),
          child: Center(child: _buildButtonContent()),
        ),
      ),
    ).animate().scale(
      begin: const Offset(0.8, 0.8),
      end: const Offset(1, 1),
      duration: AppAnimations.normal,
      curve: AppAnimations.bounceCurve,
    );
  }

  Widget _buildButtonContent() {
    return Container(
      height: _buttonContentHeight,
      width: _buttonContentWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Get Started',
              style: AppTextStyles.body3SemiBold(color: AppColors.primary),
            ),
            horizontalSpace(4),
            Icon(Icons.arrow_forward, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
