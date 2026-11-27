# GLD — Gold Investment Research

Research cut-off date: November 26, 2026
Investment horizon: 3–6 months

## 1. Instrument Analysis

SPDR Gold Shares (GLD) is an exchange-traded gold trust listed on NYSE Arca. It holds physical gold and aims to track the price of gold bullion after expenses. Its annual expense ratio is 0.40% [1]. GLD allows the hypothetical MACROCAP fund to obtain gold exposure without using leveraged derivatives or directly storing bullion.

| Portfolio measure | Amount |
|---|---:|
| Original GLD holding | USD 10 million |
| Original fund NAV | USD 40 million |
| NAV after investor subscription | USD 60 million |
| Proposed baseline purchase | USD 5 million |
| Baseline GLD holding | USD 15 million |
| Maximum GLD weight | 25% |

Gold does not generate interest or dividends. Its investment return depends mainly on price movements. GLD also carries gold price, trading and custody risks.

GLD return ≈ Gold price return − Trust expenses

For example, if gold falls by 7% over six months and the approximate expense for that period is 0.20%:

GLD return ≈ −7.00% − 0.20% = −7.20%

P/L on USD 15 million = 15,000,000 × (−0.072) = −USD 1,080,000

Ending holding = 15,000,000 − 1,080,000 = USD 13,920,000

Contribution to initial fund NAV return = (−1,080,000 ÷ 60,000,000) × 100% = −1.80 percentage points

This simplified example excludes compounding and trading costs. Actual GLD historical returns already reflect the trust's expenses and should not have the expense ratio deducted again.

## 2. Principal Economic Drivers

The main factors considered in this report are:

- Real interest rates: higher inflation-adjusted bond yields may make non-interest-bearing gold less attractive.
- US dollar: a stronger dollar can make gold more expensive for buyers using other currencies.
- Central bank purchases: reserve diversification may support gold demand.
- Investment flows: purchases of physically backed gold ETFs can support demand.
- Economic and geopolitical uncertainty: investors may buy gold for protection during uncertain periods.

These relationships are not guaranteed. For instance, strong defensive demand may support gold even when real interest rates rise.

## 3. Macroeconomic Outlook

### 3.1 Real Interest Rates and the US Dollar

The 10-year US inflation-indexed Treasury yield provides a market-based measure of real interest rates. The broad US dollar index measures the dollar against a basket of currencies [2, 3].

| Indicator | Earlier observation | Later observation |
|---|---:|---:|
| 10-year real yield | 2.88% (Nov 19, 2026) | 2.79% (Nov 23, 2026) |
| Broad US dollar index | 122.6503 (Nov 13, 2026) | 123.5978 (Nov 20, 2026) |

Real yield change = 2.79% − 2.88% = −9 basis points

Dollar index change = [(123.5978 − 122.6503) ÷ 122.6503] × 100% ≈ +0.77%

The fall in real yields may support gold, although the yield remains positive. The recent dollar appreciation may put downward pressure on gold prices. The observations cover different dates and do not represent live prices.

Real yield ≈ Nominal yield − Breakeven inflation

For example, if a nominal yield of 4.91% rises to 5.20% while breakeven inflation rises from 2.12% to 2.80%, the implied real yield falls from 2.79% to 2.40%.

This hypothetical calculation shows why gold may benefit even when nominal yields rise. Breakeven inflation is a market measure and is not a guaranteed forecast of future inflation.

### 3.2 Gold Demand and Supply

The World Gold Council's Q3 2026 report and October ETF flow report provide the following observations [4, 5].

| Indicator | Reported result |
|---|---:|
| Q3 central bank net purchases | Approximately 321 tonnes |
| Annual change in central bank purchases | +42% |
| Q3 jewellery consumption change | −17% year-on-year |
| Q3 bar and coin demand change | −19% year-on-year |
| Q3 total gold supply change | −1% year-on-year |
| Q3 average gold price change | +23% year-on-year |
| October global gold ETF net inflows | USD 2.7 billion |
| October ending global gold ETF AUM | USD 542 billion |
| October global gold ETF AUM change | −6% |

Central bank purchases and positive ETF flows may support gold prices. However, jewellery and bar and coin demand have weakened. Higher prices alongside lower jewellery purchases do not by themselves establish that gold is overvalued.

The ETF figures also illustrate an important fund accounting principle from Phase 01. Assuming the reported 6% AUM decline is exact and ignoring other adjustments:

Beginning AUM = 542 ÷ 0.94 ≈ USD 576.60 billion

Implied investment P/L = 542 − 576.60 − 2.70 ≈ −USD 37.30 billion

Positive investor inflows can occur alongside falling AUM when the underlying investments lose value. The calculated loss is an approximate accounting residual based on rounded published AUM and flow figures. It is not a separately reported investment loss and may also reflect other valuation adjustments.

### 3.3 Overall Outlook

The outlook for GLD is neutral over the next three to six months. Positive real yields and recent dollar strength may weigh on gold, while central bank buying and positive ETF flows may provide support.

The available evidence does not provide a strong basis for predicting a rise or fall in gold prices. Central bank demand estimates may include unreported purchases, and the demand figures are published with a delay. No independent fair-value estimate has been calculated.

## 4. Historical Quantitative Evidence

The Phase 04 and Phase 05 analyses used 752 daily return observations from January 2023 to December 2025.

| GLD historical measure | Result |
|---|---:|
| Mean daily return | 0.1182% |
| Annualised volatility | 16.33% |
| Correlation with FXE | +0.4031 |
| Correlation with SPY | +0.0806 |
| Correlation with USO | +0.1348 |

GLD had the highest historical mean daily return among the four risky assets. Its relatively low correlations with SPY and USO suggest possible diversification benefits, although its stronger relationship with FXE deserves attention. Historical performance and correlations may not continue in the future.

The earlier GLD-on-SPY regression produced a slope of 0.0857 and an R² of approximately 0.0065. The classical p-value was 0.0272, while the Newey–West robust p-value was 0.1894. After allowing for potential problems with standard errors, there is insufficient evidence of a significant linear relationship at the 5% level. This does not prove that the relationship is zero or that GLD always protects against equity losses.

Detailed calculations are retained in the Phase 04 and Phase 05 financial analysis reports and mathematical appendix.

### 4.1 Comparing Two Possible Allocations

| Asset (USD million) | Allocation 4 | Allocation 5 |
|---|---:|---:|
| FXE | 16 | 17 |
| GLD | 15 | 14 |
| SPY | 12 | 12 |
| USO | 8 | 8 |
| Cash | 9 | 9 |
| Total NAV | 60 | 60 |
| Net capital deployed | 15 | 15 |
| Historical annualised volatility | 7.94% | 7.80% |

Both candidates meet the initial concentration and cash limits and the assumed five-day stressed-liquidity purchase limits. Allocation 5 replaces USD 1 million of GLD with FXE. It has slightly lower estimated historical volatility and more room below the GLD concentration limit.

Allocation 5 GLD weight = (14 ÷ 60) × 100% = 23.33%

GLD concentration headroom = 25% − 23.33% = 1.67 percentage points

A smaller gold holding reduces the risk of exceeding the limit if gold appreciates relative to other assets. However, buying another USD 1 million of FXE conflicts with the initial preference to maintain the existing FXE holding. Both candidates also leave SPY and cash at their upper limits.

Maintaining FXE at USD 16 million and limiting GLD to USD 14 million would allow only USD 14 million of purchases under the existing five-day stressed-liquidity assumptions, even if SPY and USO were purchased up to their available limits. The fund requires at least USD 15 million of purchases to satisfy its cash limit. Allocation 5 is therefore a possible compromise, not a final portfolio decision.

## 5. Investment Thesis

The outlook for GLD is neutral over the next three to six months.

Strong central bank purchases and positive gold ETF inflows may support gold prices. However, positive US real yields and recent dollar appreciation may limit further price increases.

Gold may also provide diversification benefits because of its relatively low historical correlations with SPY and USO.

The outlook would become more bullish if real yields declined, the US dollar weakened or investment demand strengthened.

Conversely, rising real yields, a stronger dollar and weaker investment demand would support a more bearish outlook.

## 6. Downside and Alternative Scenarios

Three hypothetical scenarios are considered to understand the potential benefits and risks of different GLD holdings.

| Scenario | Assumed GLD Return |
|---|---:|
| Bullish | +8% |
| Neutral | 0% |
| Bearish | −8% |

Investment P/L = Holding value × Investment return

| GLD Holding | Bullish P/L | Neutral P/L | Bearish P/L |
|---|---:|---:|---:|
| USD 10 million | +800,000 | 0 | −800,000 |
| USD 14 million | +1,120,000 | 0 | −1,120,000 |
| USD 15 million | +1,200,000 | 0 | −1,200,000 |

Increasing the GLD holding from USD 14 million to USD 15 million produces an additional potential profit or loss of USD 80,000 under the specified scenarios.

Additional exposure = USD 1,000,000

Additional bullish profit = 1,000,000 × 8%

Additional bullish profit = USD 80,000

The larger holding increases potential profits but also increases potential losses and removes the initial GLD concentration buffer.

These scenarios are illustrative assumptions rather than price forecasts. They exclude transaction costs and changes in the other portfolio holdings.

## 7. Preliminary Investment Recommendation

The preliminary recommendation is to increase the GLD holding from USD 10 million to USD 14 million.

Although central bank purchases and positive ETF inflows may support gold prices, relatively high real interest rates and US dollar strength create uncertainty about future performance.

GLD's low historical correlation with SPY also suggests potential diversification benefits.

A USD 14 million holding represents approximately 23.33% of the fund's USD 60 million NAV, leaving 1.67 percentage points of room below the 25% concentration limit.

The main disadvantage is that the fund would earn USD 80,000 less from GLD than a USD 15 million holding if gold appreciated by 8%. However, the smaller holding would also reduce losses by USD 80,000 if GLD declined by 8%.

The recommendation may be reconsidered if real yields, US dollar conditions or gold investment demand change substantially.

Allocation 5 is a possible portfolio configuration that accommodates the proposed GLD holding while satisfying the initial capital deployment requirements. However, it requires an additional USD 1 million investment in FXE.

The recommendation remains subject to the research findings for SPY and USO, portfolio risk and investment restrictions.

## Sources

1. World Gold Trust Services. [SPDR Gold Shares — product information](https://www.spdrgoldshares.com/usa/gld/).
2. Federal Reserve. [10-year inflation-indexed Treasury yield, FRED series DFII10](https://fred.stlouisfed.org/series/DFII10).
3. Federal Reserve. [Nominal Broad US Dollar Index, H.10 data](https://www.federalreserve.gov/datadownload/Preview.aspx?pi=400&preview=H10%2FH10%2FJRXWTFB_N.B&rel=H10).
4. World Gold Council. [Gold Demand Trends: Q3 2026](https://www.gold.org/goldhub/research/gold-demand-trends/gold-demand-trends-q3-2026), November 3, 2026.
5. World Gold Council. [Gold ETF Flows: October 2026](https://www.gold.org/goldhub/research/gold-etfs-holdings-and-flows/2026/11), November 5, 2026.
