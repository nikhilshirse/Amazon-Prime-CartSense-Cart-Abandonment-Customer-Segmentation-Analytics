Amazon Prime CartSense: Cart Abandonment & Customer Segmentation Analytics

A beginner data analytics project that finds where shoppers leave the buying journey, who abandons the most, and how much revenue is at risk. Built with Excel (cleaning, formulas, charts) and SQL (SQLite syntax).

Training case study modeled on an Amazon-style analytics initiative (INIT-PRIME-CART-007). It is not an official Amazon document and uses a simulated dataset.

Business questions
Where do shoppers leave the journey (Homepage, Product Page, Cart, Checkout, Payment)?
Who abandons the most: Prime vs Non-Prime, by device, and by traffic source?
How much cart value is at risk, and which customer groups should be prioritised first?
Headline results
KPI	Value
Overall conversion rate	33.7%
Cart abandonment rate	50.3% (336 of 668 cart sessions)
Revenue at risk	$22,744
Average abandoned cart value	$71.07
Prime vs Non-Prime abandonment	43.2% vs 61.5% (gap of 18.3 points)
Key findings and recommendations
Convert Non-Prime shoppers at checkout. Non-Prime users abandon 61.5% of carts vs 43.2% for Prime (67.7% vs 44.4% on Mobile App). Action: show a Prime free-trial banner at checkout for Non-Prime carts, starting with Mobile App, and A/B test it.
Fix the biggest leak after the cart is created. The Cart stage loses 26.6% of sessions that reach it, and 32.2% of sessions that start Checkout (158 of 490) still do not finish. Action: send cart reminders within 24 hours, show delivery date and total cost early, and shorten Checkout and Payment.
Target high-revenue sources and mid-value carts first. Direct traffic holds $7,836 (34%) of revenue at risk, and Mid-Value carts ($50 to $149.99) hold $13,503 (59%). Action: run cart-recovery messages for Direct users with Mid-Value carts first, then Organic Search.
Repository contents
File	Description
prime_cart_sessions_RAW.csv	Original raw data (1,000 rows, 10 columns). Never edited
prime_cart_analysis.xlsx	Main workbook: Dashboard (4 KPIs, 3 charts, recommendations), Analysis (KPI and pivot-style tables), Cleaned_Data (with helper columns), Cleaning_Log
cleaned_sessions.csv	Cleaned data exported for SQL
queries.sql	5 commented SQL queries (SQLite)
one_page_summary.pdf	One-page summary of findings and 3 recommendations
Data cleaning summary

Raw file: 1,000 rows, cleaned file: 985 rows. Every step is recorded in the Cleaning_Log sheet.

Problem	Treatment
15 duplicate rows (same Session_ID)	Removed
Inconsistent case and extra spaces	Standardised (e.g. prime to Prime)
Blank text values	Filled with Unknown, rows kept
Mixed date formats (20 rows)	Converted to yyyy-mm-dd
Blank session duration (30 rows)	Left blank, not filled with 0
Blank cart value where items > 0 (18 rows)	Flagged Value_Missing, excluded from value calculations
Outliers: duration > 180 min, value < $0 or > $1,000, items > 20	Flagged, not deleted, excluded from value and duration averages

Assumption: abandoned carts with a blank or outlier value (16 carts) are placed in an extra segment called Unclassified.

Key definitions
Cart session: a session with at least 1 item in the cart (Items_in_Cart > 0)
Abandoned cart: a cart session whose Drop_off_Stage is not Success
Cart abandonment rate: abandoned carts / cart sessions (not all sessions)
Revenue at risk: total Total_Cart_Value of abandoned carts (outliers and blanks excluded)
Segments: Browsers, Purchasers, Low-Value (< $50), Mid-Value ($50 to $149.99) and High-Value ($150+) Abandoners
How to use

Excel: open prime_cart_analysis.xlsx. All KPIs and charts are built with live formulas on the Cleaned_Data sheet.

SQL:

Open DB Browser for SQLite (or any SQLite tool).
Import cleaned_sessions.csv as a table named cart_sessions (File > Import > Table from CSV file).
Run the queries in queries.sql.

The abandonment rate, conversion rate and revenue at risk from SQL match the Excel results.

Tools and skills used

Excel (formulas such as COUNTIFS, SUMIFS, AVERAGEIFS, MATCH, nested IF), data cleaning, SQL (SELECT, WHERE, GROUP BY, CASE WHEN), dashboard design, business recommendations.
