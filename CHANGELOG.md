# Changelog

All notable changes to OTC are documented here. This is an educational
indicator; nothing here is financial advice or a claim about trading
results.

## [Unreleased]

### Added
- Configurable `overboughtLevel` / `oversoldLevel` inputs (defaults 70/30,
  previously hardcoded).
- Alert throttling: by default at most one alert per bar per direction
  (`alertOncePerBar = true`); set it to `false` to alert only when RSI
  first enters the overbought/oversold zone.
- Input validation in `OnInit` (RSI period and level ordering) and a guard
  for charts with too few bars.
- The alert text now includes the symbol, timeframe, and RSI value, and no
  longer says "Buy Signal" / "Sell Signal".
- Issue templates.

### Changed
- Indicator metadata (`#property` version 1.10, strict mode, zero buffers
  declared explicitly since nothing is drawn).

## [0.1.0] - unreleased

Initial version: a single-file MQL4 indicator that raised a MetaTrader
alert on every tick while RSI (period 14, closing price) was above 70 or
below 30.
