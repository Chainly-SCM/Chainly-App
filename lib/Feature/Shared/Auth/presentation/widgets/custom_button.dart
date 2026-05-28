part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class CustomButton extends StatefulWidget {
  final String? imagePath;
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final double? fontsize;
  final bool isLoading;

  const CustomButton({
    super.key,
    this.imagePath,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.fontsize,
    this.isLoading = false,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (!widget.isLoading) {
      setState(() => _isPressed = true);
      _controller.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (!widget.isLoading) {
      setState(() => _isPressed = false);
      _controller.reverse();
    }
  }

  void _onTapCancel() {
    if (!widget.isLoading) {
      setState(() => _isPressed = false);
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Widget label = AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      child: widget.isLoading
          ? SizedBox(
              key: const ValueKey('loading'),
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: widget.isOutlined ? AppColors.primary : AppColors.white,
              ),
            )
          : Text(
              key: ValueKey(widget.text),
              widget.text,
              style: AppTextStyles.urbanist14Medium().copyWith(
                fontSize: widget.fontsize ?? 19,
                color: widget.isOutlined ? AppColors.primary : AppColors.white,
              ),
            ),
    );

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.isLoading ? null : widget.onPressed,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(scale: _scaleAnimation.value, child: child);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: widget.isOutlined
                ? Colors.transparent
                : (_isPressed
                      ? AppColors.primary.withValues(alpha: 0.8)
                      : AppColors.primary),
            borderRadius: BorderRadius.circular(20),
            border: widget.isOutlined
                ? Border.all(
                    color: _isPressed
                        ? AppColors.primary.withValues(alpha: 0.7)
                        : AppColors.primary,
                    width: 2,
                  )
                : null,
            boxShadow: !widget.isOutlined && !_isPressed && !widget.isLoading
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.imagePath != null && !widget.isLoading) ...[
                Image.asset(widget.imagePath!, height: 20, width: 20),
                const SizedBox(width: 8),
              ],
              label,
            ],
          ),
        ),
      ),
    );
  }
}
