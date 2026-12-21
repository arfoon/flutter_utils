import 'package:flutter_utils/flutter_utils.dart';

class AppTheme extends StatelessWidget {
  static AppThemeData of(BuildContext context) {
    final base = RepositoryProvider.of<AppThemeData>(context);
    return base.resolvedFor(isDarkMode: ThemeCubit.isDarkMode(context));
  }

  static AppColors colorsOf(BuildContext context) {
    final base = RepositoryProvider.of<AppThemeData>(context);
    return ThemeCubit.isDarkMode(context)
        ? (base.darkColors ?? base.lightColors)
        : base.lightColors;
  }

  const AppTheme({
    Key? key,
    required this.data,
    required this.child,
  }) : super(key: key);
  final AppThemeData data;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => data,
      child: child,
    );
  }
}
