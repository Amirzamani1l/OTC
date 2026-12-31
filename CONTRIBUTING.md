# Contributing to OTC

Thanks for your interest in this indicator! Bug reports, ideas, and pull requests are welcome.

## Reporting a bug

Open an issue and include:

- Your MetaTrader version (MT4 build number) and broker/platform
- The symbol and timeframe the indicator was attached to
- The `period` input value you used
- What you expected to happen, and what actually happened (screenshots of the chart/alert help)

## Suggesting a feature

Open an issue describing the idea and why it would be useful. Please keep in mind this is a small, educational RSI-alert indicator — focused improvements (clearer alerts, configurable thresholds, avoiding repeated alerts on the same bar, documentation) fit best.

## Pull requests

1. Fork the repository and create a branch from `main`.
2. Keep changes small and focused — one fix or feature per pull request.
3. Test in MetaTrader 4 on a **demo account** first: compile `OTC.mq4` in MetaEditor with no errors, attach it to a chart, and confirm the alerts behave as described.
4. Describe what you changed and how you tested it in the pull request.

## Honesty about trading results

This project makes no claims about profitability, and contributions must not either:

- No profit guarantees, win-rate claims, or "guaranteed signal" wording in code comments, documentation, or pull requests.
- Backtest or demo results, if shared, must be labelled as such and include the symbol, timeframe, and period tested — past or simulated results do not guarantee future results.
- Nothing in this repository is financial advice.
