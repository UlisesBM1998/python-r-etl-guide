# =============================================================================
# DATA MANIPULATION WITH PANDAS & TIDYVERSE
# =============================================================================

# ─────────────────────────────────────────────────────────────────────────────
# 01. LOADING DATA
# Business Question: How do we bring in our inventory export from the
# warehouse management system for analysis?
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
import pandas as pd
df = pd.read_csv("inventory.csv")

df_excel = pd.read_excel("financial_report.xlsx", sheet_name="January")

# R ───────────────────────────────────────────────────────────────────────────
library(tidyverse)
df <- read_csv("inventory.csv")

library(readxl)
df_excel <- read_excel("financial_report.xlsx", sheet = "January")

# ─────────────────────────────────────────────────────────────────────────────
# 02. INSPECTING THE DATA
# Business Question: What does our sales dataset look like — how many rows,
# what columns, and what data types are we dealing with?
# ─────────────────────────────────────────────────────────────────────────────


# Python ──────────────────────────────────────────────────────────────────────
print(df.shape)          # number of rows and columns
print(df.dtypes)         # data types per column
print(df.head())         # first 5 rows
print(df.info())         # full summary

# R ───────────────────────────────────────────────────────────────────────────
glimpse(df)            # tidyverse equivalent of .info()
head(df)
dim(df)

# Output ──────────────────────────────────────────────────────────────────────
# shape    → (5, 8)
# dtypes   → order_id: int64, product: object, quantity: int64, ...
# head()   →
#    order_id  product     category  quantity  unit_price region  sale_date  returned
# 0      1001   Laptop  Electronics         2      1200.0  North 2024-01-15     False
# 1      1002    Mouse  Accessories        10        25.0  South 2024-01-16     False


# ─────────────────────────────────────────────────────────────────────────────
# 03. SELECTING COLUMNS
# Business Question: Our finance team only needs order ID, product name,
# and unit price for the cost audit — how do we extract just those fields?
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_finance = df[["order_id", "product", "unit_price"]]
print(df_finance)

# R ───────────────────────────────────────────────────────────────────────────
df_finance <- df %>% select(order_id, product, unit_price)

# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  unit_price
# 0      1001    Laptop     1200.00
# 1      1002     Mouse       25.00
# 2      1003  Keyboard       75.00
# 3      1004   Monitor      400.00
# 4      1005   Headset       60.00


# ─────────────────────────────────────────────────────────────────────────────
# 04. FILTERING ROWS
# Business Question: Operations wants to review only orders from the
# North region for their regional performance report.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_north = df[df["region"] == "North"]
print(df_north)

# R ───────────────────────────────────────────────────────────────────────────
df_north <- df %>% filter(region == "North")

# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product     category  quantity  unit_price region  sale_date  returned
# 0      1001    Laptop  Electronics         2      1200.0  North 2024-01-15     False
# 2      1003  Keyboard  Accessories         5        75.0  North 2024-01-17      True


# ─────────────────────────────────────────────────────────────────────────────
# 05. FILTERING WITH MULTIPLE CONDITIONS
# Business Question: The supply chain team needs to flag high-volume
# Accessories orders (quantity > 5) to trigger restocking workflows.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_restock = df[(df["category"] == "Accessories") & (df["quantity"] > 5)]
print(df_restock)

# R ───────────────────────────────────────────────────────────────────────────
df_restock <- df %>% filter(category == "Accessories", quantity > 5)

# Output ──────────────────────────────────────────────────────────────────────
#    order_id  product     category  quantity  unit_price region  sale_date  returned
# 1      1002    Mouse  Accessories        10        25.0  South 2024-01-16     False
# 4      1005  Headset  Accessories         8        60.0  South 2024-01-18     False


# ─────────────────────────────────────────────────────────────────────────────
# 06. CREATING NEW COLUMNS
# Business Question: Finance needs a total revenue column per order
# (quantity × unit_price) to build the P&L summary.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df["total_revenue"] = df["quantity"] * df["unit_price"]
print(df[["order_id", "product", "quantity", "unit_price", "total_revenue"]])

# R ───────────────────────────────────────────────────────────────────────────
df <- df %>% mutate(total_revenue = quantity * unit_price)

# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  quantity  unit_price  total_revenue
# 0      1001    Laptop         2      1200.0        2400.00
# 1      1002     Mouse        10        25.0         250.00
# 2      1003  Keyboard         5        75.0         375.00
# 3      1004   Monitor         1       400.0         400.00
# 4      1005   Headset         8        60.0         480.00


# ─────────────────────────────────────────────────────────────────────────────
# 07. SORTING
# Business Question: The sales director wants to see orders ranked from
# highest to lowest revenue for the weekly executive summary.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_ranked = df.sort_values("total_revenue", ascending=False)
print(df_ranked[["order_id", "product", "total_revenue"]])

# R ───────────────────────────────────────────────────────────────────────────
df_ranked <- df %>% arrange(desc(total_revenue))

# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  total_revenue
# 0      1001    Laptop        2400.00
# 4      1005   Headset         480.00
# 3      1004   Monitor         400.00
# 2      1003  Keyboard         375.00
# 1      1002     Mouse         250.00


# ─────────────────────────────────────────────────────────────────────────────
# 08. RENAMING COLUMNS
# Business Question: The BI team needs column names to match the naming
# convention in the data warehouse (snake_case, no abbreviations).
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_renamed = df.rename(columns={
    "unit_price":     "price_per_unit",
    "total_revenue":  "gross_revenue",
    "sale_date":      "transaction_date"
})
print(df_renamed.columns.tolist())

# R ───────────────────────────────────────────────────────────────────────────
df_renamed <- df %>%
  rename(price_per_unit   = unit_price,
        gross_revenue     = total_revenue,
        transaction_date  = sale_date)

# Output ──────────────────────────────────────────────────────────────────────
# ['order_id', 'product', 'category', 'quantity', 'price_per_unit',
#  'region', 'transaction_date', 'returned', 'gross_revenue']


# ─────────────────────────────────────────────────────────────────────────────
# 09. DROPPING COLUMNS
# Business Question: Before sharing the dataset with an external logistics
# partner, we need to remove internal financial fields (price, revenue).
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_external = df.drop(columns=["unit_price", "total_revenue"])
print(df_external.columns.tolist())

# R ───────────────────────────────────────────────────────────────────────────
df_external <- df %>% select(-unit_price, -total_revenue)

# Output ──────────────────────────────────────────────────────────────────────
# ['order_id', 'product', 'category', 'quantity', 'region', 'sale_date', 'returned']


# ─────────────────────────────────────────────────────────────────────────────
# 10. SUMMARY STATISTICS
# Business Question: Operations wants a quick statistical snapshot of
# order quantities and unit prices to calibrate procurement thresholds.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
print(df[["quantity", "unit_price", "total_revenue"]].describe())

# R ───────────────────────────────────────────────────────────────────────────
df %>% select(quantity, unit_price, total_revenue) %>% summary()

# Output ──────────────────────────────────────────────────────────────────────
#        quantity  unit_price  total_revenue
# count      5.00        5.00           5.00
# mean       5.20      352.00         781.00
# std        3.56      453.76         841.75
# min        1.00       25.00         250.00
# 25%        2.00       60.00         375.00
# 50%        5.00       75.00         400.00
# 75%        8.00      400.00         480.00
# max       10.00     1200.00        2400.00


# ─────────────────────────────────────────────────────────────────────────────
# 11. COUNTING VALUES
# Business Question: How many orders do we have per region? The operations
# manager needs this for headcount planning across distribution centers.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
print(df["region"].value_counts())

# R ───────────────────────────────────────────────────────────────────────────
df %>% count(region, sort = TRUE)

# Output ──────────────────────────────────────────────────────────────────────
# South    2
# North    2
# West     1
# Name: region, dtype: int64


# ─────────────────────────────────────────────────────────────────────────────
# 12. HANDLING MISSING VALUES — DETECTION
# Business Question: The data engineering team flags that the supplier
# dataset may have NULLs in lead_time and cost fields. How many are missing?
# ─────────────────────────────────────────────────────────────────────────────

supplier_data = {
    "supplier_id":  [101, 102, 103, 104, 105],
    "supplier_name":["AlphaCo", "BetaSupply", "GammaTrade", "DeltaGoods", "EpsilonWH"],
    "lead_time_days":[7, None, 14, None, 5],
    "unit_cost":    [15.0, 22.5, None, 18.0, None],
}
df_suppliers = pd.DataFrame(supplier_data)

# Python ──────────────────────────────────────────────────────────────────────
print(df_suppliers.isnull().sum())

# R ───────────────────────────────────────────────────────────────────────────
df_suppliers %>% summarise(across(everything(), ~sum(is.na(.))))

# Output ──────────────────────────────────────────────────────────────────────
# supplier_id       0
# supplier_name     0
# lead_time_days    2
# unit_cost         2
# dtype: int64


# ─────────────────────────────────────────────────────────────────────────────
# 13. HANDLING MISSING VALUES — FILLING
# Business Question: For the procurement model, missing lead times should
# default to the category average; missing costs get flagged as 0 pending review.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_suppliers["lead_time_days"] = df_suppliers["lead_time_days"].fillna(
    df_suppliers["lead_time_days"].mean()
)
df_suppliers["unit_cost"] = df_suppliers["unit_cost"].fillna(0)
print(df_suppliers)

# R ───────────────────────────────────────────────────────────────────────────
df_suppliers <- df_suppliers %>%
  mutate(
    lead_time_days = replace_na(lead_time_days, mean(lead_time_days, na.rm = TRUE)),
    unit_cost      = replace_na(unit_cost, 0)
  )

# Output ──────────────────────────────────────────────────────────────────────
#    supplier_id supplier_name  lead_time_days  unit_cost
# 0          101       AlphaCo             7.0       15.0
# 1          102    BetaSupply             8.67      22.5   ← filled with mean
# 2          103    GammaTrade            14.0        0.0   ← filled with 0
# 3          104    DeltaGoods            8.67       18.0   ← filled with mean
# 4          105     EpsilonWH             5.0        0.0   ← filled with 0


# ─────────────────────────────────────────────────────────────────────────────
# 14. CHANGING DATA TYPES
# Business Question: The sale_date column was imported as a string. Convert
# it to datetime so we can do time-series analysis for the finance team.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df["sale_date"] = pd.to_datetime(df["sale_date"])
print(df["sale_date"].dtype)

# R ───────────────────────────────────────────────────────────────────────────
df <- df %>% mutate(sale_date = as.Date(sale_date))

# Output ──────────────────────────────────────────────────────────────────────
# dtype('datetime64[ns]')    ← was 'object' (string)


# ─────────────────────────────────────────────────────────────────────────────
# 15. BASIC AGGREGATION (GROUP BY)
# Business Question: What is the total revenue generated per product category?
# The CFO needs this for the quarterly category P&L breakdown.
# ─────────────────────────────────────────────────────────────────────────────

# Python ──────────────────────────────────────────────────────────────────────
df_category = (
    df.groupby("category")["total_revenue"]
    .sum()
    .reset_index()
    .sort_values("total_revenue", ascending=False)
)
print(df_category)

# R ───────────────────────────────────────────────────────────────────────────
df_category <- df %>%
  group_by(category) %>%
  summarise(total_revenue = sum(total_revenue)) %>%
  arrange(desc(total_revenue))

# Output ──────────────────────────────────────────────────────────────────────
#       category  total_revenue
# 0  Electronics        2800.00
# 1  Accessories        1105.00


# ─────────────────────────────────────────────────────────────────────────────
# 16. DROPPING DUPLICATES
# Business Question: The ERP export often duplicates rows when orders span
# multiple warehouse zones. How do we deduplicate before reporting?
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# Check for duplicate rows
print(df.duplicated().sum())
 
# Drop fully duplicated rows
df_clean = df.drop_duplicates()
 
# Drop duplicates based on specific columns (keep first occurrence)
df_deduped = df.drop_duplicates(subset=["product", "region"], keep="first")
print(df_deduped[["order_id", "product", "region"]])
 
# R ───────────────────────────────────────────────────────────────────────────
df_deduped <- df %>% distinct(product, region, .keep_all = TRUE)
 
# Output ──────────────────────────────────────────────────────────────────────
# duplicated().sum() → 0  (no fully duplicate rows in this dataset)
# df_deduped (product + region unique combos):
#    order_id   product region
# 0      1001    Laptop  North
# 1      1002     Mouse  South
# 2      1003  Keyboard  North  ← kept; later Laptop/North (1007) is dropped
# 3      1004   Monitor   West
# 4      1005   Headset  South
# 5      1006    Webcam   West
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 17. CONDITIONAL COLUMN — BUSINESS LOGIC FLAGS
# Business Question: The logistics team needs to flag orders as
# "High Value" (revenue > $1000) or "Standard" for priority routing.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
import numpy as np
 
df["priority"] = np.where(df["total_revenue"] > 1000, "High Value", "Standard")
print(df[["order_id", "product", "total_revenue", "priority"]])
 
# R ───────────────────────────────────────────────────────────────────────────
df <- df %>%
    mutate(priority = if_else(total_revenue > 1000, "High Value", "Standard"))
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  total_revenue    priority
# 0      1001    Laptop        2400.00  High Value
# 1      1002     Mouse         250.00    Standard
# 2      1003  Keyboard         375.00    Standard
# 3      1004   Monitor         400.00    Standard
# 4      1005   Headset         480.00    Standard
# 5      1006    Webcam         269.97    Standard
# 6      1007    Laptop        4800.00  High Value
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 18. MULTI-TIER CONDITIONAL COLUMN
# Business Question: Finance needs a margin tier label per order for
# portfolio segmentation: Platinum (>$2000), Gold ($500–$2000), Silver (<$500).
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
conditions = [
    df["total_revenue"] > 2000,
    df["total_revenue"].between(500, 2000),
    df["total_revenue"] < 500,
]
labels = ["Platinum", "Gold", "Silver"]
 
df["revenue_tier"] = np.select(conditions, labels, default="Uncategorized")
print(df[["order_id", "product", "total_revenue", "revenue_tier"]])
 
# R ───────────────────────────────────────────────────────────────────────────
df <- df %>%
    mutate(revenue_tier = case_when(
        total_revenue > 2000              ~ "Platinum",
        between(total_revenue, 500, 2000) ~ "Gold",
        total_revenue < 500               ~ "Silver",
        TRUE                              ~ "Uncategorized"
    ))
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  total_revenue revenue_tier
# 0      1001    Laptop        2400.00     Platinum
# 1      1002     Mouse         250.00       Silver
# 2      1003  Keyboard         375.00       Silver
# 3      1004   Monitor         400.00       Silver
# 4      1005   Headset         480.00       Silver
# 5      1006    Webcam         269.97       Silver
# 6      1007    Laptop        4800.00     Platinum
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 19. STRING OPERATIONS — CLEANING TEXT FIELDS
# Business Question: Supplier names from the legacy system have inconsistent
# casing and extra whitespace. Standardize them before loading to the DWH.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
supplier_raw = pd.DataFrame({
    "supplier_name": ["  alphaCo ", "BETA supply", "gamma TRADE  ", " DeltaGoods"],
    "country":       ["Brazil", "Germany", "mexico", "CANADA"],
})
 
supplier_raw["supplier_name"] = supplier_raw["supplier_name"].str.strip().str.title()
supplier_raw["country"]       = supplier_raw["country"].str.strip().str.title()
print(supplier_raw)
 
# R ───────────────────────────────────────────────────────────────────────────
library(stringr)
 
supplier_raw <- supplier_raw %>%
    mutate(
        supplier_name = str_to_title(str_trim(supplier_name)),
        country       = str_to_title(str_trim(country))
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#   supplier_name  country
# 0      Alphaco   Brazil   ← stripped + title-cased
# 1   Beta Supply  Germany
# 2   Gamma Trade   Mexico
# 3   Deltagoods   Canada
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 20. STRING OPERATIONS — EXTRACTING SUBSTRINGS
# Business Question: Order IDs follow the format "ORD-REGION-YYYYMMDD-SEQ".
# Extract the region code and date for routing and date-based filtering.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
orders_raw = pd.DataFrame({
    "order_id": [
        "ORD-NORTH-20240115-001",
        "ORD-SOUTH-20240116-002",
        "ORD-WEST-20240117-003",
    ]
})
 
orders_raw["region"]     = orders_raw["order_id"].str.split("-").str[1]
orders_raw["order_date"] = orders_raw["order_id"].str.extract(r"(\d{8})")
orders_raw["order_date"] = pd.to_datetime(orders_raw["order_date"], format="%Y%m%d")
print(orders_raw)
 
# R ───────────────────────────────────────────────────────────────────────────
library(stringr)
library(lubridate)
 
orders_raw <- orders_raw %>%
    mutate(
        region     = str_split_fixed(order_id, "-", 4)[, 2],
        order_date = ymd(str_extract(order_id, "\\d{8}"))
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#                  order_id region order_date
# 0  ORD-NORTH-20240115-001  NORTH 2024-01-15
# 1  ORD-SOUTH-20240116-002  SOUTH 2024-01-16
# 2   ORD-WEST-20240117-003   WEST 2024-01-17
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 21. DATE OPERATIONS — EXTRACTING COMPONENTS
# Business Question: The CFO wants revenue broken down by month and day of
# week to identify seasonal and weekly demand patterns.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
df["year"]       = df["sale_date"].dt.year
df["month"]      = df["sale_date"].dt.month
df["month_name"] = df["sale_date"].dt.strftime("%B")
df["day_of_week"]= df["sale_date"].dt.day_name()
df["week_number"]= df["sale_date"].dt.isocalendar().week
print(df[["order_id", "sale_date", "year", "month", "month_name", "day_of_week", "week_number"]])
 
# R ───────────────────────────────────────────────────────────────────────────
library(lubridate)
 
df <- df %>%
    mutate(
        year        = year(sale_date),
        month       = month(sale_date),
        month_name  = month(sale_date, label = TRUE, abbr = FALSE),
        day_of_week = wday(sale_date, label = TRUE, abbr = FALSE),
        week_number = isoweek(sale_date)
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id  sale_date  year  month month_name day_of_week  week_number
# 0      1001 2024-01-15  2024      1    January      Monday            3
# 1      1002 2024-01-16  2024      1    January     Tuesday            3
# 2      1003 2024-01-17  2024      1    January   Wednesday            3
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 22. BOOLEAN COLUMN OPERATIONS
# Business Question: Quality control needs to count returned orders per
# category to calculate the return rate for the supplier scorecard.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
return_summary = (
    df.groupby("category")
    .agg(
        total_orders  =("order_id",  "count"),
        returned_count=("returned",  "sum"),
    )
    .assign(return_rate=lambda x: (x["returned_count"] / x["total_orders"] * 100).round(1))
    .reset_index()
)
print(return_summary)
 
# R ───────────────────────────────────────────────────────────────────────────
return_summary <- df %>%
    group_by(category) %>%
    summarise(
        total_orders   = n(),
        returned_count = sum(returned),
        return_rate    = round(returned_count / total_orders * 100, 1)
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#       category  total_orders  returned_count  return_rate
# 0  Accessories             4               2         50.0
# 1  Electronics             3               0          0.0
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 23. FILTERING WITH isin()
# Business Question: The regional manager wants to pull data for a specific
# subset of markets (North and West) for the Q1 territory review.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
target_regions = ["North", "West"]
df_territory   = df[df["region"].isin(target_regions)]
print(df_territory[["order_id", "product", "region", "total_revenue"]])
 
# R ───────────────────────────────────────────────────────────────────────────
target_regions <- c("North", "West")
df_territory   <- df %>% filter(region %in% target_regions)
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product region  total_revenue
# 0      1001    Laptop  North        2400.00
# 2      1003  Keyboard  North         375.00
# 3      1004   Monitor   West         400.00
# 5      1006    Webcam   West         269.97
# 6      1007    Laptop  North        4800.00
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 24. RESETTING THE INDEX
# Business Question: After filtering and sorting, row indices are
# non-sequential. Reset them before writing the clean file to S3.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
df_filtered = df[df["category"] == "Electronics"].sort_values("total_revenue", ascending=False)
print(df_filtered.index.tolist())           # [6, 0, 3] — non-sequential
 
df_filtered = df_filtered.reset_index(drop=True)
print(df_filtered.index.tolist())           # [0, 1, 2] — clean
 
# R ───────────────────────────────────────────────────────────────────────────
# Tidyverse tibbles don't carry meaningful row indices,
# but you can create an explicit sequence column if needed:
df_filtered <- df %>%
    filter(category == "Electronics") %>%
    arrange(desc(total_revenue)) %>%
    mutate(row_num = row_number())
 
# Output ──────────────────────────────────────────────────────────────────────
# Before reset: index → [6, 0, 3]
# After  reset: index → [0, 1, 2]
#    order_id  product     category  total_revenue  row_num
# 0      1007   Laptop  Electronics        4800.00        1
# 1      1001   Laptop  Electronics        2400.00        2
# 2      1004  Monitor  Electronics         400.00        3

# ─────────────────────────────────────────────────────────────────────────────
# 25. EXPORTING DATA
# Business Question: After cleaning and enriching the dataset, how do we
# export it to the right format for each downstream consumer?
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# To CSV (for stakeholders who use Excel)
df.to_csv("orders_clean.csv", index=False)
 
# To Excel (for finance team, with a named sheet)
df.to_excel("orders_clean.xlsx", sheet_name="Cleaned Orders", index=False)

# R ───────────────────────────────────────────────────────────────────────────
library(writexl)
write_csv(df,   "orders_clean.csv")
write_xlsx(df,  "orders_clean.xlsx")


# ─────────────────────────────────────────────────────────────────────────────
# 26. INNER JOIN
# Business Question: The account management team needs to combine order
# data with customer profiles to see which segment is driving revenue.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
df_inner = orders.merge(customers, on="customer_id", how="inner")
print(df_inner[["order_id", "product", "total_revenue", "customer_name", "segment"]])
 
# R ───────────────────────────────────────────────────────────────────────────
library(tidyverse)
 
df_inner <- orders %>% inner_join(customers, by = "customer_id")
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  total_revenue   customer_name     segment
# 0      1001    Laptop        2400.00       Acme Corp  Enterprise
# 1      1004   Monitor         400.00       Acme Corp  Enterprise
# 2      1002     Mouse         250.00    BlueStar Ltd         SMB
# 3      1007    Laptop        4800.00    BlueStar Ltd         SMB
# 4      1003  Keyboard         375.00   CrestWave Inc         SMB
# 5      1005   Headset         480.00  Delta Holdings  Enterprise
# 6      1006    Webcam         269.97      EverPath Co     Startup
# Only rows with customer_id present in BOTH tables are returned (506 excluded)
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 27. LEFT JOIN
# Business Question: Supply chain needs ALL products in the catalog, with
# order data where available — to spot products that have never been ordered.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
df_left = products.merge(orders, on="product", how="left")
never_ordered = df_left[df_left["order_id"].isna()][["product", "supplier_id", "warehouse"]]
print(never_ordered)
 
# R ───────────────────────────────────────────────────────────────────────────
df_left       <- products %>% left_join(orders, by = "product")
never_ordered <- df_left %>% filter(is.na(order_id)) %>% select(product, supplier_id, warehouse)
 
# Output ──────────────────────────────────────────────────────────────────────
# never_ordered →
#   product  supplier_id warehouse
# 6  Tablet          205   Chicago
# "Tablet" exists in the product catalog but has zero orders — a dead SKU flag
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 28. MULTI-KEY JOIN
# Business Question: The ops team needs to reconcile actual shipments
# against planned orders matching on both order_id AND product to avoid
# cross-contamination when order IDs are reused across regions.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
shipments = pd.DataFrame({
    "order_id":         [1001, 1002, 1003, 1007],
    "product":          ["Laptop", "Mouse", "Keyboard", "Laptop"],
    "shipped_quantity": [2, 8, 5, 3],
    "ship_date":        pd.to_datetime(["2024-01-18", "2024-01-19", "2024-01-20", "2024-01-23"]),
})
 
df_reconciled = orders.merge(shipments, on=["order_id", "product"], how="left")
df_reconciled["qty_gap"] = df_reconciled["quantity"] - df_reconciled["shipped_quantity"]
print(df_reconciled[["order_id", "product", "quantity", "shipped_quantity", "qty_gap"]])
 
# R ───────────────────────────────────────────────────────────────────────────
df_reconciled <- orders %>%
    left_join(shipments, by = c("order_id", "product")) %>%
    mutate(qty_gap = quantity - shipped_quantity)
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  quantity  shipped_quantity  qty_gap
# 0      1001    Laptop         2               2.0      0.0  ← fully shipped
# 1      1002     Mouse        10               8.0      2.0  ← short 2 units
# 2      1003  Keyboard         5               5.0      0.0
# 3      1004   Monitor         1               NaN      NaN  ← not yet shipped
# 4      1005   Headset         8               NaN      NaN
# 5      1006    Webcam         3               NaN      NaN
# 6      1007    Laptop         4               3.0      1.0  ← short 1 unit
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 29. ANTI JOIN — FINDING UNMATCHED RECORDS
# Business Question: The compliance team needs to find customers who have
# never placed an order — they may be inactive accounts to be purged.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
ordered_customers = orders["customer_id"].unique()
df_antijoin = customers[~customers["customer_id"].isin(ordered_customers)]
print(df_antijoin[["customer_id", "customer_name", "segment"]])
 
# R ───────────────────────────────────────────────────────────────────────────
df_antijoin <- customers %>% anti_join(orders, by = "customer_id")
 
# Output ──────────────────────────────────────────────────────────────────────
#    customer_id customer_name segment
# 5          506  FortWave LLC  Startup
# customer_id 506 exists in CRM but has placed zero orders
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 30. ADVANCED GROUPBY — MULTIPLE AGGREGATIONS
# Business Question: The regional sales director needs a full performance
# summary per region: total revenue, order count, average order value,
# and the highest single-order revenue.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
region_summary = (
    orders.groupby("region")
    .agg(
        total_revenue   =("total_revenue", "sum"),
        order_count     =("order_id",      "count"),
        avg_order_value =("total_revenue", "mean"),
        max_order_value =("total_revenue", "max"),
    )
    .round(2)
    .reset_index()
    .sort_values("total_revenue", ascending=False)
)
print(region_summary)
 
# R ───────────────────────────────────────────────────────────────────────────
region_summary <- orders %>%
    group_by(region) %>%
    summarise(
        total_revenue   = sum(total_revenue),
        order_count     = n(),
        avg_order_value = round(mean(total_revenue), 2),
        max_order_value = max(total_revenue)
    ) %>%
    arrange(desc(total_revenue))
 
# Output ──────────────────────────────────────────────────────────────────────
#   region  total_revenue  order_count  avg_order_value  max_order_value
# 0  North        7575.00            3          2525.00          4800.00
# 1  South         730.00            2           365.00           480.00
# 2   West         669.97            2           334.99           400.00
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 31. GROUPBY WITH MULTIPLE KEYS
# Business Question: The category manager wants performance broken down by
# both region AND category to identify which combinations are underperforming.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
cross_summary = (
    orders.groupby(["region", "category"])
    .agg(
        total_revenue=("total_revenue", "sum"),
        order_count  =("order_id",      "count"),
    )
    .reset_index()
    .sort_values(["region", "total_revenue"], ascending=[True, False])
)
print(cross_summary)
 
# R ───────────────────────────────────────────────────────────────────────────
cross_summary <- orders %>%
    group_by(region, category) %>%
    summarise(
        total_revenue = sum(total_revenue),
        order_count   = n(),
        .groups = "drop"
    ) %>%
    arrange(region, desc(total_revenue))
 
# Output ──────────────────────────────────────────────────────────────────────
#   region     category  total_revenue  order_count
# 0  North  Electronics        7200.00            2
# 1  North  Accessories         375.00            1
# 2  South  Accessories         730.00            2
# 3   West  Accessories         269.97            1
# 4   West  Electronics         400.00            1
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 32. PIVOT TABLE
# Business Question: The CFO wants a matrix view of total revenue by
# region (rows) and product category (columns) for the board deck.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
pivot = orders.pivot_table(
    values   ="total_revenue",
    index    ="region",
    columns  ="category",
    aggfunc  ="sum",
    fill_value=0,
    margins  =True,       # adds row/column totals
    margins_name="Total",
)
print(pivot)
 
# R ───────────────────────────────────────────────────────────────────────────
pivot <- orders %>%
    group_by(region, category) %>%
    summarise(total_revenue = sum(total_revenue), .groups = "drop") %>%
    pivot_wider(
        names_from  = category,
        values_from = total_revenue,
        values_fill = 0
    ) %>%
    mutate(Total = rowSums(across(where(is.numeric))))
 
# Output ──────────────────────────────────────────────────────────────────────
# category  Accessories  Electronics    Total
# region
# North          375.00      7200.00  7575.00
# South          730.00         0.00   730.00
# West           269.97       400.00   669.97
# Total         1374.97      7600.00  8974.97
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 33. UNPIVOT — WIDE TO LONG (melt / pivot_longer)
# Business Question: The BI tool requires data in long format.
# A budget vs actual table from finance needs to be reshaped for Tableau.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
budget_wide = pd.DataFrame({
    "department": ["Sales", "Finance", "Operations"],
    "Q1_budget":  [50000, 30000, 40000],
    "Q1_actual":  [48000, 31500, 38000],
    "Q2_budget":  [55000, 32000, 42000],
    "Q2_actual":  [57000, 29000, 44500],
})
 
budget_long = budget_wide.melt(
    id_vars   ="department",
    var_name  ="metric",
    value_name="amount"
)
budget_long[["quarter", "type"]] = budget_long["metric"].str.split("_", expand=True)
budget_long = budget_long.drop(columns="metric")
print(budget_long.sort_values(["department", "quarter"]).head(8))
 
# R ───────────────────────────────────────────────────────────────────────────
budget_long <- budget_wide %>%
    pivot_longer(
        cols      = -department,
        names_to  = c("quarter", "type"),
        names_sep = "_",
        values_to = "amount"
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#   department quarter    type  amount
# 0    Finance      Q1  budget   30000
# 1    Finance      Q1  actual   31500
# 2    Finance      Q2  budget   32000
# 3    Finance      Q2  actual   29000
# 4 Operations      Q1  budget   40000
# 5 Operations      Q1  actual   38000
# ...
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 34. WINDOW FUNCTION — RUNNING TOTAL
# Business Question: The finance team tracks cumulative revenue day by day
# to monitor if the monthly sales target is on pace.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
daily = (
    orders.groupby("sale_date")["total_revenue"]
    .sum()
    .reset_index()
    .sort_values("sale_date")
)
daily["cumulative_revenue"] = daily["total_revenue"].cumsum()
print(daily)
 
# R ───────────────────────────────────────────────────────────────────────────
daily <- orders %>%
    group_by(sale_date) %>%
    summarise(total_revenue = sum(total_revenue), .groups = "drop") %>%
    arrange(sale_date) %>%
    mutate(cumulative_revenue = cumsum(total_revenue))
 
# Output ──────────────────────────────────────────────────────────────────────
#   sale_date  total_revenue  cumulative_revenue
# 0 2024-01-15        2400.00             2400.00
# 1 2024-01-16         250.00             2650.00
# 2 2024-01-17         775.00             3425.00
# 3 2024-01-18         480.00             3905.00
# 4 2024-01-19         269.97             4174.97
# 5 2024-01-20        4800.00             8974.97
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 35. WINDOW FUNCTION — RANK WITHIN GROUP
# Business Question: HR wants to rank employees by salary within each
# department to identify compression issues and prepare for pay reviews.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
employees["salary_rank"] = (
    employees
    .groupby("department")["salary"]
    .rank(method="dense", ascending=False)
    .astype(int)
)
print(
    employees[["name", "department", "salary", "salary_rank"]]
    .sort_values(["department", "salary_rank"])
)
 
# R ───────────────────────────────────────────────────────────────────────────
employees <- employees %>%
    group_by(department) %>%
    mutate(salary_rank = dense_rank(desc(salary))) %>%
    ungroup()
 
# Output ──────────────────────────────────────────────────────────────────────
#          name department  salary  salary_rank
# 1   James Chen    Finance   85000            2
# 4    Sara Noel    Finance   90000            1
# 0    Ana Ruiz      Sales   72000            1
# 2  Laura Pinto     Sales   68000            2
# 3   Mike Scott Operations   61000            2
# 5   Tom Bauer  Operations   58000            3   ← wait, only 2 ops employees
# (dense_rank fills consecutively — no gaps after ties)
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 36. WINDOW FUNCTION — LAG / LEAD (PERIOD-OVER-PERIOD)
# Business Question: The finance team needs to compute month-over-month
# revenue change to track growth velocity for the investor dashboard.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
monthly = pd.DataFrame({
    "month":   ["Jan", "Feb", "Mar", "Apr", "May", "Jun"],
    "revenue": [42000, 46500, 44000, 51000, 55500, 53000],
})
 
monthly["prev_month_revenue"] = monthly["revenue"].shift(1)
monthly["mom_change"]         = monthly["revenue"] - monthly["prev_month_revenue"]
monthly["mom_pct"]            = (monthly["mom_change"] / monthly["prev_month_revenue"] * 100).round(1)
print(monthly)
 
# R ───────────────────────────────────────────────────────────────────────────
monthly <- monthly %>%
    mutate(
        prev_month_revenue = lag(revenue),
        mom_change         = revenue - prev_month_revenue,
        mom_pct            = round(mom_change / prev_month_revenue * 100, 1)
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#   month  revenue  prev_month_revenue  mom_change  mom_pct
# 0   Jan    42000                 NaN         NaN      NaN
# 1   Feb    46500               42000      4500.0     10.7
# 2   Mar    44000               46500     -2500.0     -5.4
# 3   Apr    51000               44000      7000.0     15.9
# 4   May    55500               51000      4500.0      8.8
# 5   Jun    53000               55500     -2500.0     -4.5
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 37. WINDOW FUNCTION — ROLLING AVERAGE
# Business Question: Operations uses a 3-day rolling average of units
# processed to smooth out daily volatility for capacity planning.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
ops_daily = pd.DataFrame({
    "date":           pd.date_range("2024-01-01", periods=10),
    "units_processed":[320, 415, 390, 280, 460, 500, 375, 410, 395, 430],
})
 
ops_daily["rolling_3d_avg"] = (
    ops_daily["units_processed"]
    .rolling(window=3, min_periods=1)
    .mean()
    .round(0)
)
print(ops_daily)
 
# R ───────────────────────────────────────────────────────────────────────────
library(zoo)
 
ops_daily <- ops_daily %>%
    mutate(rolling_3d_avg = round(rollmean(units_processed, k = 3, fill = NA, align = "right"), 0))
 
# Output ──────────────────────────────────────────────────────────────────────
#          date  units_processed  rolling_3d_avg
# 0  2024-01-01              320           320.0  ← only 1 value
# 1  2024-01-02              415           368.0  ← avg of 2
# 2  2024-01-03              390           375.0  ← avg of 3
# 3  2024-01-04              280           362.0
# 4  2024-01-05              460           377.0
# 5  2024-01-06              500           413.0
# 6  2024-01-07              375           445.0
# 7  2024-01-08              410           428.0
# 8  2024-01-09              395           393.0
# 9  2024-01-10              430           412.0
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 38. WINDOW FUNCTION — PERCENT OF GROUP TOTAL
# Business Question: The sales VP wants to know each salesperson's
# contribution (%) to their regional revenue to identify top contributors.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
sales_rep = orders.merge(customers, on="customer_id")
sales_rep["region_total"] = sales_rep.groupby("region")["total_revenue"].transform("sum")
sales_rep["pct_of_region"] = (sales_rep["total_revenue"] / sales_rep["region_total"] * 100).round(1)
print(
    sales_rep[["order_id", "customer_name", "region", "total_revenue", "region_total", "pct_of_region"]]
    .sort_values(["region", "pct_of_region"], ascending=[True, False])
)
 
# R ───────────────────────────────────────────────────────────────────────────
sales_rep <- orders %>%
    inner_join(customers, by = "customer_id") %>%
    group_by(region) %>%
    mutate(
        region_total   = sum(total_revenue),
        pct_of_region  = round(total_revenue / region_total * 100, 1)
    ) %>%
    ungroup() %>%
    arrange(region, desc(pct_of_region))
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   customer_name region  total_revenue  region_total  pct_of_region
# 6      1007    BlueStar Ltd  North        4800.00       7575.00           63.4
# 0      1001       Acme Corp  North        2400.00       7575.00           31.7
# 2      1003   CrestWave Inc  North         375.00       7575.00            5.0
# 4      1005  Delta Holdings  South         480.00        730.00           65.8
# 1      1002    BlueStar Ltd  South         250.00        730.00           34.2
# 3      1004       Acme Corp   West         400.00        669.97           59.7
# 5      1006     EverPath Co   West         269.97        669.97           40.3
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 39. CONCATENATING DATAFRAMES — STACKING (UNION)
# Business Question: The data engineering team receives separate order
# files per quarter that need to be stacked into a single annual dataset.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
q1_orders = pd.DataFrame({
    "order_id": [2001, 2002], "product": ["Laptop", "Mouse"],
    "revenue":  [2400, 250],  "quarter": ["Q1", "Q1"],
})
q2_orders = pd.DataFrame({
    "order_id": [3001, 3002], "product": ["Monitor", "Webcam"],
    "revenue":  [400, 270],   "quarter": ["Q2", "Q2"],
})
q3_orders = pd.DataFrame({
    "order_id": [4001, 4002], "product": ["Headset", "Keyboard"],
    "revenue":  [480, 375],   "quarter": ["Q3", "Q3"],
})
 
annual = pd.concat([q1_orders, q2_orders, q3_orders], ignore_index=True)
print(annual)
 
# R ───────────────────────────────────────────────────────────────────────────
annual <- bind_rows(q1_orders, q2_orders, q3_orders)
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  revenue quarter
# 0      2001    Laptop     2400      Q1
# 1      2002     Mouse      250      Q1
# 2      3001   Monitor      400      Q2
# 3      3002    Webcam      270      Q2
# 4      4001   Headset      480      Q3
# 5      4002  Keyboard      375      Q3
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 40. APPLY — CUSTOM BUSINESS LOGIC PER ROW
# Business Question: Finance applies a tiered discount to orders based on
# quantity: 0–4 units → 0%, 5–9 units → 5%, 10+ units → 12%.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
def get_discount(qty):
    if qty >= 10:
        return 0.12
    elif qty >= 5:
        return 0.05
    else:
        return 0.00
 
orders["discount_rate"]    = orders["quantity"].apply(get_discount)
orders["discount_amount"]  = (orders["total_revenue"] * orders["discount_rate"]).round(2)
orders["net_revenue"]      = (orders["total_revenue"] - orders["discount_amount"]).round(2)
print(orders[["order_id", "product", "quantity", "total_revenue", "discount_rate", "net_revenue"]])
 
# R ───────────────────────────────────────────────────────────────────────────
orders <- orders %>%
    mutate(
        discount_rate   = case_when(
            quantity >= 10 ~ 0.12,
            quantity >= 5  ~ 0.05,
            TRUE           ~ 0.00
        ),
        discount_amount = round(total_revenue * discount_rate, 2),
        net_revenue     = round(total_revenue - discount_amount, 2)
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#    order_id   product  quantity  total_revenue  discount_rate  net_revenue
# 0      1001    Laptop         2        2400.00           0.00      2400.00
# 1      1002     Mouse        10         250.00           0.12       220.00
# 2      1003  Keyboard         5         375.00           0.05       356.25
# 3      1004   Monitor         1         400.00           0.00       400.00
# 4      1005   Headset         8         480.00           0.05       456.00
# 5      1006    Webcam         3         269.97           0.00       269.97
# 6      1007    Laptop         4        4800.00           0.00      4800.00


# ─────────────────────────────────────────────────────────────────────────────
# 41. REGEX EXTRACTION
# Business Question: The CRM export stores SKU codes, emails, and phone
# numbers in a single free-text field. Extract each into its own column
# so the data can be loaded into the product and contact master tables.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# Extract email
crm_raw["email"] = crm_raw["raw_contact"].str.extract(r"([\w\.\-]+@[\w\.\-]+\.\w+)")
 
# Extract phone (international formats)
crm_raw["phone"] = crm_raw["raw_contact"].str.extract(r"(\+[\d\-]+)")
 
# Extract SKU code (pattern: 2 letters, dash, 5 digits)
crm_raw["sku"] = crm_raw["raw_contact"].str.extract(r"(SKU:\s([A-Z]{2}-\d{5}))")[1]
 
print(crm_raw[["record_id", "email", "phone", "sku"]])
 
# R ───────────────────────────────────────────────────────────────────────────
library(tidyverse)
 
crm_raw <- crm_raw %>%
    mutate(
        email = str_extract(raw_contact, "[\\w\\.\\-]+@[\\w\\.\\-]+\\.\\w+"),
        phone = str_extract(raw_contact, "\\+[\\d\\-]+"),
        sku   = str_extract(raw_contact, "[A-Z]{2}-\\d{5}")
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#    record_id                   email           phone      sku
# 0          1   ana.ruiz@acmecorp.com  +1-305-844-2210  AB-10042
# 1          2      j.chen@bluestar.ca  +1-416-555-0198  CD-88831
# 2          3       l.pinto@crest.com  +52-55-1234-5678  AB-10099
# 3          4      mike@deltahold.mx  +1-800-555-0100  EF-20045
# 4          5     s.noel@everpath.us  +1-212-303-9987  CD-88900
# 5          6    t.bauer@fortwave.ca       +49-30-23125  GH-30012
# 6          7    c.vega@acmecorp.com    +34-91-516-0800  EF-20100
# 7          8    o.diaz@bluestar.ca  +1-647-555-0174  AB-10042
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 42. REGEX REPLACEMENT
# Business Question: The SKU raw field from the warehouse system has noise
# ("Item: ", quantity tags) that must be stripped before matching
# against the product master table in the DWH.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# Remove "Item: " prefix and quantity tag like "(x3)"
crm_raw["sku_clean"] = (
    crm_raw["sku_raw"]
    .str.replace(r"Item:\s*", "", regex=True)
    .str.replace(r"\s*\(x\d+\)", "", regex=True)
    .str.strip()
)
 
# Standardize phone: remove dashes, keep only digits and leading +
crm_raw["phone_e164"] = crm_raw["phone"].str.replace(r"-", "", regex=True)
 
print(crm_raw[["record_id", "sku_raw", "sku_clean", "phone", "phone_e164"]])
 
# R ───────────────────────────────────────────────────────────────────────────
crm_raw <- crm_raw %>%
    mutate(
        sku_clean  = str_trim(str_remove(str_remove(sku_raw, "Item:\\s*"), "\\s*\\(x\\d+\\)")),
        phone_e164 = str_remove_all(phone, "-")
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#    record_id            sku_raw  sku_clean      phone         phone_e164
# 0          1  Item: AB-10042 (x3)  AB-10042  +1-305-844-2210  +13058442210
# 1          2  Item: CD-88831 (x1)  CD-88831  +1-416-555-0198  +14165550198
# 2          3  Item: AB-10099 (x7)  AB-10099  +52-55-1234-5678  +525512345678
# 3          4  Item: EF-20045 (x2)  EF-20045  +1-800-555-0100  +18005550100
# 4          5  Item: CD-88900 (x5)  CD-88900  +1-212-303-9987  +12123039987
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 43. STRING CONTAINS / STARTSWITH / ENDSWITH
# Business Question: The IT security team needs to audit all employee
# records from external domains (non-acmecorp.com), flag contacts in
# Canada, and identify SKUs from the AB product line.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# contains — non-acmecorp emails
external_contacts = crm_raw[~crm_raw["email"].str.contains("acmecorp.com", na=False)]
print(external_contacts[["record_id", "full_name", "email"]])
 
# endswith — Canadian domain (.ca)
canada_contacts = crm_raw[crm_raw["email"].str.endswith(".ca", na=False)]
print(canada_contacts[["record_id", "full_name", "email"]])
 
# startswith — AB product line SKUs
ab_line = crm_raw[crm_raw["sku_clean"].str.startswith("AB", na=False)]
print(ab_line[["record_id", "full_name", "sku_clean"]])
 
# R ───────────────────────────────────────────────────────────────────────────
external_contacts <- crm_raw %>% filter(!str_detect(email, "acmecorp\\.com"))
canada_contacts   <- crm_raw %>% filter(str_ends(email, "\\.ca"))
ab_line           <- crm_raw %>% filter(str_starts(sku_clean, "AB"))
 
# Output ──────────────────────────────────────────────────────────────────────
# external_contacts →
#    record_id     full_name                email
# 1          2    James Chen   j.chen@bluestar.ca
# 2          3   Laura Pinto    l.pinto@crest.com
# 3          4    Mike Scott    mike@deltahold.mx
# 4          5     Sara Noel   s.noel@everpath.us
# 5          6     Tom Bauer  t.bauer@fortwave.ca
# 7          8     Omar Diaz   o.diaz@bluestar.ca
 
# canada_contacts →
#    record_id  full_name              email
# 1          2  James Chen  j.chen@bluestar.ca
# 5          6   Tom Bauer t.bauer@fortwave.ca
# 7          8   Omar Diaz  o.diaz@bluestar.ca
 
# ab_line →
#    record_id  full_name  sku_clean
# 0          1   Ana Ruiz   AB-10042
# 2          3  Laura Pinto  AB-10099
# 7          8   Omar Diaz   AB-10042
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 44. STRING SPLIT INTO MULTIPLE COLUMNS
# Business Question: The location field stores "City, Country" as a single
# string. The logistics model needs them as separate columns for
# country-level aggregations and shipping zone assignment.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
crm_raw[["city", "country"]] = crm_raw["location"].str.split(", ", expand=True)
 
# Also split full_name into first and last name
crm_raw[["first_name", "last_name"]] = crm_raw["full_name"].str.split(" ", n=1, expand=True)
 
print(crm_raw[["record_id", "full_name", "first_name", "last_name", "city", "country"]])
 
# R ───────────────────────────────────────────────────────────────────────────
crm_raw <- crm_raw %>%
    separate(location,  into = c("city", "country"),    sep = ", ",  remove = FALSE) %>%
    separate(full_name, into = c("first_name", "last_name"), sep = " ", remove = FALSE, extra = "merge")
 
# Output ──────────────────────────────────────────────────────────────────────
#    record_id    full_name first_name last_name         city     country
# 0          1     Ana Ruiz        Ana      Ruiz        Miami         USA
# 1          2   James Chen      James      Chen      Toronto      Canada
# 2          3  Laura Pinto      Laura     Pinto  Mexico City      Mexico
# 3          4   Mike Scott       Mike     Scott    Monterrey      Mexico
# 4          5    Sara Noel       Sara      Noel     New York         USA
# 5          6    Tom Bauer        Tom     Bauer       Berlin     Germany
# 6          7    Clara Vega      Clara      Vega       Madrid       Spain
# 7          8    Omar Diaz       Omar      Diaz      Toronto      Canada
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 45. STRING PADDING & FORMATTING
# Business Question: The DWH requires employee IDs as zero-padded 8-digit
# strings (e.g. 00000101), and the finance report must display salary
# values as formatted currency strings (e.g. $72,000.00).
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# Zero-pad employee IDs to 8 digits
crm_raw["employee_id_padded"] = crm_raw["employee_id"].astype(str).str.zfill(8)
 
# Format salary as currency string
crm_raw["salary_fmt"] = crm_raw["salary"].apply(lambda x: f"${x:,.2f}")
 
# Left-pad department names to a fixed width (useful for fixed-width file exports)
crm_raw["dept_padded"] = crm_raw["department"].str.ljust(15, fillchar=".")
 
print(crm_raw[["record_id", "employee_id", "employee_id_padded", "salary", "salary_fmt", "dept_padded"]])
 
# R ───────────────────────────────────────────────────────────────────────────
library(stringr)
library(scales)
 
crm_raw <- crm_raw %>%
    mutate(
        employee_id_padded = str_pad(employee_id, width = 8, pad = "0"),
        salary_fmt         = dollar(salary, accuracy = 0.01),
        dept_padded        = str_pad(department, width = 15, side = "right", pad = ".")
    )
 
# Output ──────────────────────────────────────────────────────────────────────
#    record_id  employee_id  employee_id_padded  salary   salary_fmt       dept_padded
# 0          1          101            00000101   72000   $72,000.00  Sales...........
# 1          2          102            00000102   85000   $85,000.00  Finance.........
# 2          3          103            00000103   68000   $68,000.00  Sales...........
# 3          4          104            00000104   61000   $61,000.00  Operations......
# 4          5          105            00000105   90000   $90,000.00  Finance.........
# 5          6          106            00000106   58000   $58,000.00  Operations......
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 46. DATE FILTERING WITH RANGES
# Business Question: The quarterly business review covers Q1 2024
# (Jan–Mar). Filter the order dataset to that window, then pull a
# separate slice for a promotional period (Feb 1 – Feb 29).
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# Method 1: boolean mask
q1_start = pd.Timestamp("2024-01-01")
q1_end   = pd.Timestamp("2024-03-31")
 
df_q1 = orders[(orders["order_date"] >= q1_start) & (orders["order_date"] <= q1_end)]
print(df_q1[["order_id", "customer", "order_date", "revenue"]])
 
# Method 2: .between() — inclusive on both ends
df_q1_v2 = orders[orders["order_date"].between("2024-01-01", "2024-03-31")]
 
# Method 3: using query() — cleaner for pipelines
df_promo = orders.query("'2024-02-01' <= order_date <= '2024-02-29'")
print(df_promo[["order_id", "customer", "order_date", "revenue"]])
 
# Filter by year and month without specifying full dates
df_may = orders[orders["order_date"].dt.month == 5]
print(df_may[["order_id", "customer", "order_date", "revenue"]])
 
# R ───────────────────────────────────────────────────────────────────────────
library(lubridate)
 
df_q1    <- orders %>% filter(between(order_date, ymd("2024-01-01"), ymd("2024-03-31")))
df_promo <- orders %>% filter(order_date >= ymd("2024-02-01"), order_date <= ymd("2024-02-29"))
df_may   <- orders %>% filter(month(order_date) == 5)
 
# Output ──────────────────────────────────────────────────────────────────────
# df_q1 →
#    order_id       customer order_date  revenue
# 0      3001      Acme Corp 2024-01-05     2400
# 1      3002   BlueStar Ltd 2024-01-18      250
# 2      3003      CrestWave 2024-02-02     1200
# 3      3004  Delta Holdings 2024-02-14      375
# 4      3005    EverPath Co 2024-03-01      480
# 5      3006      Acme Corp 2024-03-15      890
 
# df_promo (Feb only) →
#    order_id       customer order_date  revenue
# 2      3003      CrestWave 2024-02-02     1200
# 3      3004  Delta Holdings 2024-02-14      375
 
# df_may →
#    order_id    customer order_date  revenue
# 8      3009   Acme Corp 2024-05-10     2200
# 9      3010   CrestWave 2024-05-28      950
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 47. DATASET RANDOM SAMPLING
# Business Question: The data science team needs a reproducible random
# sample of 30% of transactions for model training, and the audit team
# wants a fixed random sample of 5 records for spot-checking.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
# Fixed-size sample (reproducible with random_state)
df_audit_sample = orders.sample(n=5, random_state=42)
print(df_audit_sample[["order_id", "customer", "order_date", "revenue"]])
 
# Fractional sample (30% of rows)
df_train = orders.sample(frac=0.30, random_state=42)
df_test  = orders.drop(df_train.index)   # remaining 70%
print(f"Train: {len(df_train)} rows | Test: {len(df_test)} rows")
 
# Stratified sample — proportional representation per channel
df_stratified = (
    orders.groupby("channel", group_keys=False)
    .apply(lambda x: x.sample(frac=0.50, random_state=42))
    .reset_index(drop=True)
)
print(df_stratified[["order_id", "channel", "revenue"]])
 
# R ───────────────────────────────────────────────────────────────────────────
library(dplyr)
 
set.seed(42)
 
df_audit_sample <- orders %>% slice_sample(n = 5)
df_train        <- orders %>% slice_sample(prop = 0.30)
df_test         <- orders %>% anti_join(df_train, by = "order_id")
 
df_stratified <- orders %>%
    group_by(channel) %>%
    slice_sample(prop = 0.50) %>%
    ungroup()
 
# Output ──────────────────────────────────────────────────────────────────────
# df_audit_sample (n=5, random_state=42) →
#     order_id       customer order_date  revenue
# 12      3013   BlueStar Ltd 2024-07-08     1800
#  6      3007   BlueStar Ltd 2024-04-03     3100
#  2      3003      CrestWave 2024-02-02     1200
# 10      3011  Delta Holdings 2024-06-06      420
#  0      3001      Acme Corp 2024-01-05     2400
 
# Train: 4 rows | Test: 11 rows  (30/70 split of 15 orders)
 
# df_stratified (50% per channel, preserving Online/Retail ratio) →
# Online rows ≈ 4, Retail rows ≈ 3 — proportional to original counts
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 48. CROSSTAB — FREQUENCY TABLE
# Business Question: The operations manager wants a quick count of orders
# by region and sales channel to decide where to invest in Retail expansion.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
ct_count = pd.crosstab(
    index  =orders["region"],
    columns=orders["channel"],
    margins=True,
    margins_name="Total"
)
print(ct_count)
 
# R ───────────────────────────────────────────────────────────────────────────
ct_count <- orders %>%
    count(region, channel) %>%
    pivot_wider(names_from = channel, values_from = n, values_fill = 0) %>%
    mutate(Total = Online + Retail)
 
# Output ──────────────────────────────────────────────────────────────────────
# channel  Online  Retail  Total
# region
# North         3       2      5
# South         2       3      5
# West          3       2      5
# Total         8       7     15
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 49. CROSSTAB — AGGREGATED VALUES (not just counts)
# Business Question: Finance wants total revenue by region and channel
# (not just order counts) to evaluate channel profitability per territory.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
ct_revenue = pd.crosstab(
    index   =orders["region"],
    columns =orders["channel"],
    values  =orders["revenue"],
    aggfunc ="sum",
    margins =True,
    margins_name="Total"
).round(0)
print(ct_revenue)
 
# R ───────────────────────────────────────────────────────────────────────────
ct_revenue <- orders %>%
    group_by(region, channel) %>%
    summarise(revenue = sum(revenue), .groups = "drop") %>%
    pivot_wider(names_from = channel, values_from = revenue, values_fill = 0) %>%
    mutate(Total = Online + Retail)
 
# Output ──────────────────────────────────────────────────────────────────────
# channel   Online  Retail   Total
# region
# North       5750    1640    7390
# South       1430    1040    2470
# West        3470     375    3845
# Total      10650    3055   13705
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 50. CROSSTAB — NORMALIZED (PERCENTAGE)
# Business Question: The strategy team wants to know what % of each
# region's revenue comes from Online vs Retail — to benchmark channel
# mix targets for next year's operating plan.
# ─────────────────────────────────────────────────────────────────────────────
 
# Python ──────────────────────────────────────────────────────────────────────
ct_pct = pd.crosstab(
    index   =orders["region"],
    columns =orders["channel"],
    values  =orders["revenue"],
    aggfunc ="sum",
    normalize="index",   # normalize per row (each region sums to 100%)
).mul(100).round(1)
 
print(ct_pct)
 
# R ───────────────────────────────────────────────────────────────────────────
ct_pct <- orders %>%
    group_by(region, channel) %>%
    summarise(revenue = sum(revenue), .groups = "drop") %>%
    group_by(region) %>%
    mutate(pct = round(revenue / sum(revenue) * 100, 1)) %>%
    select(-revenue) %>%
    pivot_wider(names_from = channel, values_from = pct, values_fill = 0)
 
# Output ──────────────────────────────────────────────────────────────────────
# channel   Online  Retail
# region
# North       77.8    22.2   ← North is heavily Online-driven
# South       57.9    42.1
# West        90.2     9.8   ← West almost entirely Online; Retail gap to close

# =============================================================================
# R DEEP DIVE — dplyr | tidyr | stringr
# Uncovered functions with simple business examples
# Industries: Supply Chain | Finance | Operations | Retail | HR
# =============================================================================
# Structure per section:
#   1. Business Question
#   2. R code (dplyr / tidyr / stringr)
#   3. Expected Output (as comments)
# =============================================================================
 
library(dplyr)
library(tidyr)
library(stringr)

 
# =============================================================================
# dplyr
# =============================================================================
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 51. relocate()
# Business Question: Before exporting the employee file to HR, move the
# status column right after employee_id for readability.
# ─────────────────────────────────────────────────────────────────────────────
 
employees %>%
  relocate(status, .after = employee_id)
 
# Output ──────────────────────────────────────────────────────────────────────
# employee_id  status  name        department  salary  hire_date
#         101  Active  Ana Ruiz    Sales        72000  2019-03-01
#         102  Active  James Chen  Finance      85000  2017-06-15
#         103  Active  Laura Pinto Sales        68000  2021-09-01
#         104 On Leave Mike Scott  Operations   61000  2020-01-10
#         105  Active  Sara Noel   Finance      90000  2016-11-20
#         106 Resigned Tom Bauer   Operations   58000  2022-04-05
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 52. rename_with()
# Business Question: The DWH convention requires all column names to be
# uppercase. Apply that transformation to the whole orders table at once.
# ─────────────────────────────────────────────────────────────────────────────
 
orders %>%
  rename_with(toupper)
 
# Output ──────────────────────────────────────────────────────────────────────
# ORDER_ID  PRODUCT  CATEGORY  QUANTITY  UNIT_PRICE  REGION  RETURNED  TOTAL_REVENUE
#     1001   Laptop  Electronics     2      1200  North   FALSE          2400
#     1002    Mouse  Accessories    10        25  South   FALSE           250
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 53. across()
# Business Question: Finance wants to round all numeric columns in the
# orders table to 2 decimal places before writing to the report.
# ─────────────────────────────────────────────────────────────────────────────
 
orders %>%
  mutate(across(where(is.numeric), ~ round(.x, 2)))
 
# Also useful for type coercion across a column set:
orders %>%
  mutate(across(c(quantity, unit_price, total_revenue), as.double))
 
# Output ──────────────────────────────────────────────────────────────────────
# All numeric columns rounded — no manual column listing needed
# unit_price → 89.99 stays 89.99; 1200 stays 1200.00
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 54. if_any() / if_all()
# Business Question: Flag employees where ANY field is missing, and
# separately find contacts where ALL contact fields are present.
# ─────────────────────────────────────────────────────────────────────────────
 
# Any NA in email or phone → incomplete record
contacts %>%
  filter(if_any(c(email, phone), is.na))
 
# All contact fields present
contacts %>%
  filter(if_all(c(email, phone), ~ !is.na(.x)))
 
# Output ──────────────────────────────────────────────────────────────────────
# if_any (incomplete) →
#  id  raw             email           phone
#   4  " mike SCOTT"   NA              +1-800-555-0100
#   5  "Sara noel  "   sara@ever.us    NA
 
# if_all (complete) →
#  id  raw              email              phone
#   1  "  Ana RUIZ  "   ana@acme.com       +1-305-844-2210
#   2  "james chen"     JAMES@BLUE.CA      +1-416-555-0198
#   3  "LAURA Pinto "   laura@crest.com    +52-55-1234-5678
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 55. coalesce()
# Business Question: The contact dataset has email from two sources;
# use the primary email but fall back to the backup when it's missing.
# ─────────────────────────────────────────────────────────────────────────────
 
email_backup <- tibble(
  id           = c(4, 5),
  backup_email = c("mike.scott@deltahold.com", "sara.noel@everpath.com")
)
 
contacts %>%
  left_join(email_backup, by = "id") %>%
  mutate(final_email = coalesce(email, backup_email)) %>%
  select(id, raw, email, backup_email, final_email)
 
# Output ──────────────────────────────────────────────────────────────────────
#  id  raw              email              backup_email               final_email
#   1  "  Ana RUIZ  "   ana@acme.com       NA                         ana@acme.com
#   4  " mike SCOTT"    NA                 mike.scott@deltahold.com   mike.scott@deltahold.com
#   5  "Sara noel  "    sara@ever.us       sara.noel@everpath.com     sara@ever.us
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 56. pull()
# Business Question: Extract the list of active employee names as a plain
# vector to pass into a downstream email notification script.
# ─────────────────────────────────────────────────────────────────────────────
 
active_names <- employees %>%
  filter(status == "Active") %>%
  pull(name)
 
active_names
 
# Output ──────────────────────────────────────────────────────────────────────
# [1] "Ana Ruiz"    "James Chen"  "Laura Pinto" "Sara Noel"
# Returns a plain character vector, not a tibble
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 57. nth() / first() / last() inside summarise()
# Business Question: For each department, get the first hire (earliest
# joiner) and the most recently hired employee.
# ─────────────────────────────────────────────────────────────────────────────
 
employees %>%
  group_by(department) %>%
  summarise(
    first_hire = first(name,  order_by = hire_date),
    last_hire  = last(name,   order_by = hire_date),
    third_emp  = nth(name, 2, order_by = hire_date)  # 2nd joiner
  )
 
# Output ──────────────────────────────────────────────────────────────────────
# department   first_hire  last_hire    third_emp
# Finance      Sara Noel   James Chen   NA          (only 2 Finance employees)
# Operations   Mike Scott  Tom Bauer    NA
# Sales        Ana Ruiz    Laura Pinto  NA
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 58. add_count()
# Business Question: Append a column showing how many orders each
# product has — without collapsing the dataframe — so analysts can
# filter on product frequency in the same pipeline.
# ─────────────────────────────────────────────────────────────────────────────
 
orders %>%
  add_count(product, name = "times_ordered") %>%
  select(order_id, product, total_revenue, times_ordered)
 
# Output ──────────────────────────────────────────────────────────────────────
# order_id  product   total_revenue  times_ordered
#     1001   Laptop         2400.00              2   ← Laptop appears twice
#     1002    Mouse          250.00              1
#     1003 Keyboard          375.00              1
#     1004  Monitor          400.00              1
#     1005  Headset          480.00              1
#     1006   Webcam          269.97              1
#     1007   Laptop         4800.00              2
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 59. lag() with group_by (within-group lag)
# Business Question: For each employee, calculate how their salary
# compares to the previous hire in the same department.
# ─────────────────────────────────────────────────────────────────────────────
 
employees %>%
  group_by(department) %>%
  arrange(hire_date, .by_group = TRUE) %>%
  mutate(
    prev_salary   = lag(salary),
    salary_change = salary - prev_salary
  ) %>%
  select(name, department, hire_date, salary, prev_salary, salary_change)
 
# Output ──────────────────────────────────────────────────────────────────────
# name        department  hire_date   salary  prev_salary  salary_change
# Sara Noel   Finance     2016-11-20   90000           NA             NA
# James Chen  Finance     2017-06-15   85000        90000          -5000
# Ana Ruiz    Sales       2019-03-01   72000           NA             NA
# Laura Pinto Sales       2021-09-01   68000        72000          -4000
# Mike Scott  Operations  2020-01-10   61000           NA             NA
# Tom Bauer   Operations  2022-04-05   58000        61000          -3000
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 60. rowwise() + c_across()
# Business Question: Each product has scores across three quality audits.
# Calculate the average audit score per product row without pivoting.
# ─────────────────────────────────────────────────────────────────────────────
 
audit_scores <- tibble(
  product  = c("Laptop", "Mouse", "Keyboard", "Monitor"),
  audit_1  = c(88, 92, 75, 81),
  audit_2  = c(84, 90, 78, 85),
  audit_3  = c(91, 88, 80, 79)
)
 
audit_scores %>%
  rowwise() %>%
  mutate(avg_score = mean(c_across(starts_with("audit")))) %>%
  ungroup()
 
# Output ──────────────────────────────────────────────────────────────────────
# product   audit_1  audit_2  audit_3  avg_score
# Laptop         88       84       91      87.67
# Mouse          92       90       88      90.00
# Keyboard       75       78       80      77.67
# Monitor        81       85       79      81.67
 
 
# =============================================================================
# tidyr
# =============================================================================
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 61. separate_wider_delim()
# Business Question: Order codes follow the pattern "REGION-CATEGORY-ID".
# Split them into three clean columns for routing logic.
# ─────────────────────────────────────────────────────────────────────────────
 
order_codes <- tibble(
  code    = c("NORTH-ELEC-1001", "SOUTH-ACC-1002", "WEST-ELEC-1003"),
  revenue = c(2400, 250, 400)
)
 
order_codes %>%
  separate_wider_delim(
    code,
    delim = "-",
    names = c("region", "category", "order_id")
  )
 
# Output ──────────────────────────────────────────────────────────────────────
# region  category  order_id  revenue
#  NORTH      ELEC      1001     2400
#  SOUTH       ACC      1002      250
#   WEST      ELEC      1003      400
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 62. unite()
# Business Question: Create a single composite key (region_category)
# for use as a dimension key in the data warehouse fact table.
# ─────────────────────────────────────────────────────────────────────────────
 
orders %>%
  unite("dim_key", region, category, sep = "_") %>%
  select(order_id, dim_key, total_revenue)
 
# Output ──────────────────────────────────────────────────────────────────────
# order_id  dim_key                  total_revenue
#     1001  North_Electronics               2400.0
#     1002  South_Accessories                250.0
#     1003  North_Accessories                375.0
#     1004  West_Electronics                 400.0
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 63. expand_grid()
# Business Question: The planning team needs a full matrix of every
# region × product category combination to populate a budgeting template,
# even combinations that had zero sales.
# ─────────────────────────────────────────────────────────────────────────────
 
expand_grid(
  region   = c("North", "South", "West"),
  category = c("Electronics", "Accessories")
)
 
# Output ──────────────────────────────────────────────────────────────────────
# region  category
#  North  Electronics
#  North  Accessories
#  South  Electronics
#  South  Accessories
#   West  Electronics
#   West  Accessories
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 64. complete()
# Business Question: The daily ops report has gaps on days with no
# orders. Fill in those missing dates with zero so the time series
# is continuous for charting.
# ─────────────────────────────────────────────────────────────────────────────
 
daily_ops <- tibble(
  date   = as.Date(c("2024-01-01","2024-01-02","2024-01-04","2024-01-06")),
  units  = c(320, 415, 280, 500)
)
 
daily_ops %>%
  complete(
    date = seq.Date(min(date), max(date), by = "day"),
    fill = list(units = 0)
  )
 
# Output ──────────────────────────────────────────────────────────────────────
# date        units
# 2024-01-01    320
# 2024-01-02    415
# 2024-01-03      0   ← gap filled
# 2024-01-04    280
# 2024-01-05      0   ← gap filled
# 2024-01-06    500
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 65. fill()
# Business Question: The inventory log only records the warehouse name
# when it changes. Forward-fill the blanks so every row has a value.
# ─────────────────────────────────────────────────────────────────────────────
 
inventory_log <- tibble(
  date      = as.Date(c("2024-01-01","2024-01-02","2024-01-03",
                         "2024-01-04","2024-01-05","2024-01-06")),
  warehouse = c("Chicago", NA, NA, "Dallas", NA, NA),
  units_in  = c(100, 80, 120, 200, 90, 110)
)
 
inventory_log %>%
  fill(warehouse, .direction = "down")
 
# Output ──────────────────────────────────────────────────────────────────────
# date        warehouse  units_in
# 2024-01-01  Chicago         100
# 2024-01-02  Chicago          80   ← filled
# 2024-01-03  Chicago         120   ← filled
# 2024-01-04  Dallas          200
# 2024-01-05  Dallas           90   ← filled
# 2024-01-06  Dallas          110   ← filled
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 66. unnest()
# Business Question: Each customer row holds a list of purchased product
# categories. Unnest it into one row per purchase for transaction analysis.
# ─────────────────────────────────────────────────────────────────────────────
 
customer_purchases <- tibble(
  customer = c("Acme Corp", "BlueStar Ltd", "CrestWave"),
  purchases = list(
    c("Laptop", "Monitor"),
    c("Mouse", "Keyboard", "Headset"),
    c("Webcam")
  )
)
 
customer_purchases %>%
  unnest(purchases)
 
# Output ──────────────────────────────────────────────────────────────────────
# customer      purchases
# Acme Corp     Laptop
# Acme Corp     Monitor
# BlueStar Ltd  Mouse
# BlueStar Ltd  Keyboard
# BlueStar Ltd  Headset
# CrestWave     Webcam
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 67. nest()
# Business Question: Package the orders data so each department has its
# own sub-tibble — useful for running a model or export per group.
# ─────────────────────────────────────────────────────────────────────────────
 
orders %>%
  nest(data = -region)
 
# Output ──────────────────────────────────────────────────────────────────────
# region  data
# North   <tibble [3 x 8]>   ← all North orders in one nested tibble
# South   <tibble [2 x 8]>
# West    <tibble [2 x 8]>
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 68. drop_na() / replace_na()
# Business Question: Remove records with no email before sending the
# campaign file; separately replace missing phone with "Not Provided".
# ─────────────────────────────────────────────────────────────────────────────
 
contacts %>% drop_na(email)
 
contacts %>% replace_na(list(phone = "Not Provided", email = "unknown@placeholder.com"))
 
# Output ──────────────────────────────────────────────────────────────────────
# drop_na(email) → removes row 4 (Mike Scott, email is NA)
 
# replace_na →
# id  email                        phone
#  4  unknown@placeholder.com      +1-800-555-0100
#  5  sara@ever.us                 Not Provided
 
 
# =============================================================================
# stringr
# =============================================================================
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 69. str_squish()
# Business Question: The name field from the CRM import has irregular
# internal spacing from copy-paste errors. Clean it in one step.
# ─────────────────────────────────────────────────────────────────────────────
 
messy_names <- c("  Ana   Ruiz  ", "James  Chen", " Laura    Pinto ")
 
str_squish(messy_names)
 
# Output ──────────────────────────────────────────────────────────────────────
# [1] "Ana Ruiz"    "James Chen"  "Laura Pinto"
# str_trim() only removes leading/trailing — str_squish() also collapses internal spaces
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 70. str_glue()
# Business Question: Generate a personalized onboarding message for each
# new employee using values directly from the dataframe.
# ─────────────────────────────────────────────────────────────────────────────
 
employees %>%
  mutate(message = str_glue(
    "Welcome {name}! You joined {department} on {hire_date}. Your ID is EMP-{employee_id}."
  )) %>%
  select(name, message)
 
# Output ──────────────────────────────────────────────────────────────────────
# name         message
# Ana Ruiz     Welcome Ana Ruiz! You joined Sales on 2019-03-01. Your ID is EMP-101.
# James Chen   Welcome James Chen! You joined Finance on 2017-06-15. Your ID is EMP-102.
# Laura Pinto  Welcome Laura Pinto! You joined Sales on 2021-09-01. Your ID is EMP-103.
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 71. str_count()
# Business Question: Count how many product names are mentioned in each
# contact's notes field — a proxy for purchase intent scoring.
# ─────────────────────────────────────────────────────────────────────────────
 
contacts %>%
  mutate(product_mentions = str_count(notes, "Laptop|Monitor|Keyboard|Mouse|Headset|Webcam")) %>%
  select(id, raw, notes, product_mentions)
 
# Output ──────────────────────────────────────────────────────────────────────
# id  raw              notes                                product_mentions
#  1  Ana RUIZ         Prefers email; follow up Q2                         0
#  2  james chen       Called 3x - no answer                               0
#  3  LAURA Pinto      Interested in: Laptop, Monitor                      2
#  4  mike SCOTT       On leave until 2024-06-01                           0
#  5  Sara noel        VIP client - handle with care                       0
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 72. str_locate() / str_sub()
# Business Question: Extract the date string embedded in the notes field
# (format YYYY-MM-DD) using position-based slicing after locating it.
# ─────────────────────────────────────────────────────────────────────────────
 
contacts %>%
  mutate(
    date_pos   = str_locate(notes, "\\d{4}-\\d{2}-\\d{2}")[, "start"],
    date_found = str_sub(notes, date_pos, date_pos + 9)
  ) %>%
  select(id, notes, date_found)
 
# Output ──────────────────────────────────────────────────────────────────────
# id  notes                         date_found
#  1  Prefers email; follow up Q2   NA
#  2  Called 3x - no answer         NA
#  3  Interested in: Laptop...      NA
#  4  On leave until 2024-06-01     2024-06-01
#  5  VIP client - handle...        NA
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 73. str_split_fixed()
# Business Question: The phone field stores country code and local number
# together. Split into exactly 2 parts on the first dash for the
# dialing system.
# ─────────────────────────────────────────────────────────────────────────────
 
contacts %>%
  filter(!is.na(phone)) %>%
  mutate(parts       = str_split_fixed(phone, "-", n = 2),
         country_code = parts[, 1],
         local_number = parts[, 2]) %>%
  select(id, phone, country_code, local_number)
 
# Output ──────────────────────────────────────────────────────────────────────
# id  phone                country_code  local_number
#  1  +1-305-844-2210      +1            305-844-2210
#  2  +1-416-555-0198      +1            416-555-0198
#  3  +52-55-1234-5678     +52           55-1234-5678
#  4  +1-800-555-0100      +1            800-555-0100
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 74. str_wrap()
# Business Question: Long product descriptions need to be wrapped at
# 30 characters for display in a narrow printed report column.
# ─────────────────────────────────────────────────────────────────────────────
 
descriptions <- c(
  "High-performance laptop with 16GB RAM and 512GB SSD storage",
  "Ergonomic wireless mouse with long battery life and USB receiver"
)
 
cat(str_wrap(descriptions[1], width = 30), "\n\n")
cat(str_wrap(descriptions[2], width = 30), "\n")
 
# Output ──────────────────────────────────────────────────────────────────────
# High-performance laptop with
# 16GB RAM and 512GB SSD
# storage
#
# Ergonomic wireless mouse with
# long battery life and USB
# receiver
 
 
# ─────────────────────────────────────────────────────────────────────────────
# 75. str_flatten() / str_flatten_comma()
# Business Question: The account summary report needs to list all products
# purchased by each customer as a single comma-separated string per row.
# ─────────────────────────────────────────────────────────────────────────────
 
orders %>%
  group_by(region) %>%
  summarise(products_sold = str_flatten(product, collapse = ", "))
 
# Output ──────────────────────────────────────────────────────────────────────
# region  products_sold
# North   Laptop, Keyboard, Laptop
# South   Mouse, Headset
# West    Monitor, Webcam