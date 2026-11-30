import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather/core/di/provider_refs.dart';
import 'package:weather/core/weather/status_data.dart';
import 'package:weather/core/weather/time_index_helper.dart';
import 'package:weather/core/weather/weather_icon_theme.dart';
import 'package:weather/i18n/tr.dart';

/// Card showing sunrise, sunset, and daylight duration for the selected day.
class SunsetSunrise extends ConsumerWidget {
  const SunsetSunrise({
    super.key,
    required this.timeSunrise,
    required this.timeSunset,
  });

  final String timeSunrise;
  final String timeSunset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final statusData = StatusData(settings: settings);
    final themeId = settings.weatherIconTheme;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final titleSmall = textTheme.titleSmall;
    final titleLarge = textTheme.titleLarge;
    final dayLength = TimeIndexHelper.daylightDuration(timeSunrise, timeSunset);
    final localizations = MaterialLocalizations.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                _buildSunTimeColumn(
                  context,
                  'sunrise'.tr,
                  statusData.getTimeFormat(timeSunrise),
                  WeatherIconTheme.asset('sunrise.png', themeId: themeId),
                  titleSmall,
                  titleLarge,
                ),
                _buildSunTimeColumn(
                  context,
                  'sunset'.tr,
                  statusData.getTimeFormat(timeSunset),
                  WeatherIconTheme.asset('sunset.png', themeId: themeId),
                  titleSmall,
                  titleLarge,
                ),
              ],
            ),
            if (dayLength != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  t.day_length(
                    hours: localizations.formatDecimal(dayLength.inHours),
                    minutes: localizations.formatDecimal(
                      dayLength.inMinutes % Duration.minutesPerHour,
                    ),
                  ),
                  style: textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Builds one labeled sun-time column with [imagePath] and formatted [time].
  Widget _buildSunTimeColumn(
    BuildContext context,
    String label,
    String time,
    String imagePath,
    TextStyle? labelStyle,
    TextStyle? timeStyle,
  ) => Expanded(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 5,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(label, style: labelStyle, overflow: TextOverflow.ellipsis),
              Text(time, style: timeStyle),
            ],
          ),
        ),
        Flexible(child: Image.asset(imagePath, scale: 10)),
      ],
    ),
  );
}
