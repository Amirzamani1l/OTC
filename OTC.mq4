//+------------------------------------------------------------------+
//| OTC.mq4                                                          |
//| Educational RSI overbought/oversold alert indicator for MT4.     |
//| Not financial advice. An RSI alert is not a prediction and does  |
//| not guarantee that price will reverse or that any trade will be  |
//| profitable. Test on a demo account first.                        |
//+------------------------------------------------------------------+
#property copyright "Amir Zamani"
#property link      "https://github.com/Amirzamani1l/OTC"
#property version   "1.10"
#property strict
#property indicator_chart_window
#property indicator_buffers 0
#property indicator_plots   0

input int    period          = 14;    // RSI period
input double overboughtLevel = 70.0;  // Overbought level
input double oversoldLevel   = 30.0;  // Oversold level
input bool   alertOncePerBar = true;  // true: max 1 alert per bar/direction; false: alert only when RSI enters the zone

datetime lastAlertBarTime   = 0;
int      lastAlertDirection = 0; // 1 = overbought, -1 = oversold, 0 = neither

int OnInit()
{
   if(period < 1)
   {
      Print("OTC: RSI period must be at least 1.");
      return INIT_PARAMETERS_INCORRECT;
   }
   if(oversoldLevel >= overboughtLevel)
   {
      Print("OTC: oversold level must be below the overbought level.");
      return INIT_PARAMETERS_INCORRECT;
   }
   return INIT_SUCCEEDED;
}

int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime &time[],
                const double &open[],
                const double &high[],
                const double &low[],
                const double &close[],
                const long &tick_volume[],
                const long &volume[],
                const int &spread[])
{
   // Not enough bars yet for a meaningful RSI value.
   if(rates_total <= period)
      return 0;

   double rsiValue = iRSI(NULL, 0, period, PRICE_CLOSE, 0);
   if(rsiValue == EMPTY_VALUE)
      return rates_total;

   int direction = 0;
   if(rsiValue > overboughtLevel)
      direction = 1;
   else if(rsiValue < oversoldLevel)
      direction = -1;

   if(direction == 0)
   {
      // RSI is back inside the band, so the next entry into a zone
      // counts as a fresh alert.
      lastAlertDirection = 0;
      return rates_total;
   }

   // iTime() names the current bar unambiguously, regardless of the
   // indexing direction of the time[] array.
   datetime currentBarTime = iTime(NULL, 0, 0);

   bool shouldAlert;
   if(alertOncePerBar)
      shouldAlert = (currentBarTime != lastAlertBarTime ||
                     direction != lastAlertDirection);
   else
      shouldAlert = (direction != lastAlertDirection);

   if(shouldAlert)
   {
      string zone = (direction == 1) ? "Overbought" : "Oversold";
      Alert("RSI ", zone, " - ", Symbol(), " ", Period(),
            " - RSI: ", DoubleToString(rsiValue, 2),
            " (educational alert, not a trade recommendation)");
      lastAlertBarTime = currentBarTime;
   }
   lastAlertDirection = direction;

   return rates_total;
}
//+------------------------------------------------------------------+
