import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';

class OnBoardingScreen extends StatefulWidget {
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
              SizedBox(height: MediaQuery.of(context).padding.top + 300),
              const Spacer(),
              const Text('Optimize.', style: AppTextStyles.headline),
              const Text('Track.', style: AppTextStyles.headline),
              const Text('Strengthen.', style: AppTextStyles.headline),

              const SizedBox(height: 16),
              const Text(
                'Your supply chain, synced in real time—from\nsourcing to delivery',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const Spacer(),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return ScaleTransition(
                    scale: animation,
                    alignment: Alignment.centerRight,
                    child: child,
                  );
                },
                child:
                    _isSlidComplete
                        ? _buildFinalButton()
                        : _buildSlidingButton(context),
              ),
              const SizedBox(height: 10),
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
          color: Colors.white.withOpacity(0.15),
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
              child: Opacity(
                opacity: 1.0 - dragProgress,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: Colors.white70,
                      size: 20,
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: Colors.white70,
                      size: 20,
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: Colors.white70,
                      size: 20,
                    ),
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
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            Routes.login,
          );
        },
        child: Container(
          height: _buttonHeight,
          width: _buttonContentWidth + _buttonInnerPadding * 2,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.all(_buttonInnerPadding),
          child: Center(child: _buildButtonContent()),
        ),
      ),
    );
  }

  Widget _buildButtonContent() {
    return Container(
      height: _buttonContentHeight,
      width: _buttonContentWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Get Started',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
