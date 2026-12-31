# OTC — RSI Alert Indicator for MetaTrader 4

A small, educational MQL4 custom indicator that watches the Relative Strength Index (RSI) on a chart — originally written with OTC (over-the-counter) currency pair charts in binary-options-style trading in mind — and pops up a MetaTrader alert when RSI crosses into traditionally "overbought" or "oversold" territory.

> **Risk disclaimer:** This is an educational tool, not financial advice. Trading — especially binary options and OTC instruments — involves substantial risk, and you can lose some or all of your money. An RSI alert is not a prediction: overbought/oversold readings do not guarantee that price will reverse, and no indicator can guarantee profitable results. Test on a demo account, understand the risks, and only ever trade with money you can afford to lose.

<div align="center">
<img src="docs/assets/otc-concept.svg" width="640" alt="Concept illustration of the OTC RSI alert indicator"/>
</div>

<p align="center"><i>Concept illustration — not a screenshot</i></p>

## What it actually does

The whole indicator is the single file [`OTC.mq4`](OTC.mq4). On every tick it:

1. Reads the current RSI value for the chart's symbol and timeframe, using the closing price (`iRSI` with `PRICE_CLOSE`).
2. If RSI is **above 70**, it shows an alert: `Sell Signal - RSI Overbought`.
3. If RSI is **below 30**, it shows an alert: `Buy Signal - RSI Oversold`.

That's it — it draws nothing on the chart (no lines, arrows, or buffers); it only raises MetaTrader `Alert()` pop-ups. Treat the words "buy"/"sell" in the alert text as shorthand for "RSI is in oversold/overbought territory", not as a recommendation to trade.

## Input

| Input | Default | Meaning |
|---|---|---|
| `period` | `14` | RSI period |

The 70/30 thresholds are currently fixed in the code — edit `OTC.mq4` if you want different levels.

## Installation (MetaTrader 4)

1. Download [`OTC.mq4`](OTC.mq4) from this repository (or clone the repo).
2. In MetaTrader 4, open **File → Open Data Folder**, then go to `MQL4/Indicators/`.
3. Copy `OTC.mq4` into that `Indicators` folder.
4. Restart MetaTrader 4, or right-click **Indicators** in the Navigator panel and choose **Refresh**. (If it doesn't compile automatically, open the file in MetaEditor and press **Compile**.)
5. Drag **OTC** from the Navigator onto the chart you want to watch, set the `period` input if you like, and click **OK**.
6. Make sure alerts are enabled in **Tools → Options → Events** if you want the pop-ups (and optionally sound/email/push notifications) to reach you.

Note: this is an `.mq4` file for **MetaTrader 4**. There is no MT5 (`.mq5`) version in this repository.

## Requirements

- MetaTrader 4
- A basic understanding of RSI and what overbought/oversold readings do — and don't — mean

## Limitations

- **RSI only.** Despite what earlier versions of this README said, the code does not use MACD or moving averages — it is a single-indicator RSI alert.
- **Alerts repeat.** The check runs on every tick, so while RSI stays above 70 or below 30 you may get repeated alerts; there is no once-per-bar or cooldown logic yet.
- **Fixed thresholds.** 70/30 are hardcoded; only the RSI period is configurable from the inputs dialog.
- **No chart drawing.** Nothing is plotted, so you won't see RSI or past signals on the chart itself.
- **OTC charts vary by broker.** OTC feeds are provided by individual brokers/platforms and can differ from exchange prices; indicator readings on them should be treated with extra caution.

## Contributing

Bug reports, ideas, and pull requests are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Please keep the honesty rules there in mind: no profit claims or guaranteed-result wording.

## License

No license file is included in this repository yet, so default copyright applies — please ask the author before reusing the code. (An earlier version of this README mentioned the MIT License, but no `LICENSE` file was ever added.)

---

If you found this little indicator useful for learning how RSI alerts work in MQL4, a ⭐ on the repo is appreciated.
