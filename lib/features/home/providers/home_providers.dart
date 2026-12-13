import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';

/// USD/AFN market rate per city shown on the home page.
///
/// Stage 1: no rate source is connected yet, so every city is honestly
/// "unavailable". The data layer (cache, Firestore, auto-rate pipeline)
/// replaces this provider in later stages without changing the UI.
final featuredRatesProvider = Provider<List<MarketRate>>((ref) {
  return [
    for (final city in MarketCity.values)
      MarketRate.unavailable(
        base: Currency.usd,
        quote: Currency.afn,
        type: RateType.market,
        city: city,
      ),
  ];
});
