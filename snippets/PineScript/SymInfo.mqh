// syminfo.* functions from Pine Script
// v1.5

class SymInfo
{
public:
   static double Mintick(string symbol)
   {
      double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
      int digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);
      int mult = digits == 3 || digits == 5 ? 10 : 1;
      return point * mult;
   }
   
   // Pine syminfo.type. MQL4 has no symbol sector, so this uses the profit mode
   // and the Market Watch folder. SymbolInfoInteger mode values match MQL5
   // ENUM_SYMBOL_CALC_MODE, not MarketInfo MODE_MARGINCALCMODE:
   // 0 forex, 1 forex no leverage, 2 futures, 3 cfd, 4 cfd index, 5 cfd leverage,
   // 32 exchange stocks, 33 exchange futures, 34 FORTS, 35 bonds, 36 MOEX stocks, 37 MOEX bonds.
   static string Type(string symbol)
   {
      long calcMode = 0;
      if (!SymbolInfoInteger(symbol, SYMBOL_TRADE_CALC_MODE, calcMode))
      {
         return "";
      }
      int mode = (int)calcMode;

      if (mode == 2 || mode == 33 || mode == 34)
      {
         return "futures";
      }
      if (PathHas(symbol, "crypto"))
      {
         return "crypto";
      }
      if (mode == 35 || mode == 37)
      {
         return "bond";
      }
      if (mode == 32 || mode == 36)
      {
         if (PathHas(symbol, "fund") || PathHas(symbol, "etf"))
         {
            return "fund";
         }
         return "stock";
      }
      if (mode == 4 || PathHas(symbol, "index") || PathHas(symbol, "indices"))
      {
         return "index";
      }
      if (mode == 0 || mode == 1)
      {
         if (PathHas(symbol, "commodit") || PathHas(symbol, "metal") || PathHas(symbol, "energ"))
         {
            return "cfd";
         }
         return "forex";
      }
      if (mode == 3 || mode == 5)
      {
         return "cfd";
      }
      if (PathHas(symbol, "future"))
      {
         return "futures";
      }
      if (PathHas(symbol, "bond"))
      {
         return "bond";
      }
      if (PathHas(symbol, "fund") || PathHas(symbol, "etf"))
      {
         return "fund";
      }
      if (PathHas(symbol, "stock") || PathHas(symbol, "share") || PathHas(symbol, "equit"))
      {
         return "stock";
      }
      if (PathHas(symbol, "forex") || PathHas(symbol, "currenc"))
      {
         return "forex";
      }
      return "";
   }
   
   static string Ticker()
   {
      return _Symbol;
   }
   
   static string TickerId()
   {
      return _Symbol;
   }

   // TradingView returns the futures root. MetaTrader has no separate root, so this is the symbol.
   static string Root()
   {
      return _Symbol;
   }
   
   static string Currency()
   {
      return SymbolInfoString(_Symbol, SYMBOL_CURRENCY_BASE);
   }

   static string Timezone()
   {
      return "";
   }

private:
   // True when a Market Watch folder name, not the symbol itself, contains token.
   static bool PathHas(string symbol, string token)
   {
      string path = SymbolInfoString(symbol, SYMBOL_PATH);
      if (path == "")
      {
         return false;
      }
      StringReplace(path, "/", "\\");
      StringToLower(path);
      StringToLower(token);
      string parts[];
      int count = StringSplit(path, StringGetCharacter("\\", 0), parts);
      for (int i = 0; i < count - 1; i++)
      {
         if (StringFind(parts[i], token) >= 0)
         {
            return true;
         }
      }
      return false;
   }
};