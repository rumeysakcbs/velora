import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';

class CollectionBanner extends StatelessWidget {
  final VoidCallback onShopPressed;

  const CollectionBanner({super.key, required this.onShopPressed});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/banners/collection.jpg',
            fit: BoxFit.cover,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: 0.44,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'NEW COLLECTION',
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 2,
                          color: AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 10),

                      const Text(
                        'The Timeless\nCollection.',
                        style: TextStyle(
                          fontFamily: 'CormorantGaramond',
                          fontSize: 30,
                          height: 1.05,
                          fontWeight: FontWeight.w600,
                          color: AppColors.charcoal,
                        ),
                      ),

                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: onShopPressed,
                        child: const Text('SHOP NOW'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
