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
2. If RSI is **above the overbought level** (default 70), it shows an alert naming the symbol, timeframe, and RSI value.
3. If RSI is **below the oversold level** (default 30), it shows the corresponding oversold alert.

That's it — it draws nothing on the chart (no lines, arrows, or buffers); it only raises MetaTrader `Alert()` pop-ups. An overbought/oversold reading is a description of recent price movement, not a recommendation to buy or sell.

## Inputs

| Input | Default | Meaning |
|---|---|---|
| `period` | `14` | RSI period |
| `overboughtLevel` | `70` | Alert when RSI rises above this level |
| `oversoldLevel` | `30` | Alert when RSI falls below this level |
| `alertOncePerBar` | `true` | `true`: at most one alert per bar per direction. `false`: alert only when RSI first enters the zone, then stay quiet until it returns inside the band |

Invalid inputs (period below 1, or oversold level not below the overbought level) are rejected when the indicator loads, with the reason printed to the Experts log.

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
- **Alerts are throttled, not eliminated.** With the default `alertOncePerBar = true` you can still get one alert per bar for as long as RSI stays in the zone; use `false` if you only want the first entry into the zone. The current bar's RSI also moves tick by tick, so an alert can fire and then RSI can move back inside the band within the same bar.
- **No chart drawing.** Nothing is plotted, so you won't see RSI or past signals on the chart itself.
- **OTC charts vary by broker.** OTC feeds are provided by individual brokers/platforms and can differ from exchange prices; indicator readings on them should be treated with extra caution.

## Contributing

Bug reports, ideas, and pull requests are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Please keep the honesty rules there in mind: no profit claims or guaranteed-result wording.

## License

MIT — see [LICENSE](LICENSE).

---

If you found this little indicator useful for learning how RSI alerts work in MQL4, a ⭐ on the repo is appreciated.
