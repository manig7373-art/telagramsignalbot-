import pandas as pd

# ---------------------------------------------
# Nifty Options Analysis - Google Colab Ready
# ---------------------------------------------
# This script reads an NSE option chain CSV file uploaded by the user,
# calculates key metrics (Max Pain, PCR, OI totals, Net Change in OI),
# and prints a simple bias (UP/DOWN/RANGE) with an explanation.

try:
    from google.colab import files
    print("Please upload the NSE option chain CSV file.")
    uploaded = files.upload()

    if not uploaded:
        raise ValueError("No file uploaded. Please upload a CSV file.")

    # Get the uploaded filename
    file_name = list(uploaded.keys())[0]
except Exception:
    # Fallback for non-Colab environments (optional)
    file_name = input("Enter path to NSE option chain CSV file: ").strip()

# Read CSV using pandas
options_df = pd.read_csv(file_name)

# Expected column names (case-insensitive matching)
required_columns = {
    "strike price": "Strike Price",
    "ce oi": "CE OI",
    "pe oi": "PE OI",
    "ce change in oi": "CE Change in OI",
    "pe change in oi": "PE Change in OI",
}

# Normalize columns to lower-case for matching
normalized_columns = {col.lower().strip(): col for col in options_df.columns}

# Ensure all required columns exist
missing_columns = [
    required for required in required_columns
    if required not in normalized_columns
]

if missing_columns:
    raise ValueError(
        "Missing required columns in CSV: " + ", ".join(missing_columns)
    )

# Rename columns to standard names
options_df = options_df.rename(
    columns={normalized_columns[k]: v for k, v in required_columns.items()}
)

# Convert numeric columns safely
numeric_cols = [
    "Strike Price",
    "CE OI",
    "PE OI",
    "CE Change in OI",
    "PE Change in OI",
]

for col in numeric_cols:
    options_df[col] = pd.to_numeric(options_df[col], errors="coerce").fillna(0)

# Total OI and PCR
total_ce_oi = options_df["CE OI"].sum()
total_pe_oi = options_df["PE OI"].sum()

pcr = (total_pe_oi / total_ce_oi) if total_ce_oi != 0 else 0

# Net Change in OI (PE Change - CE Change)
net_change_oi = (
    options_df["PE Change in OI"].sum()
    - options_df["CE Change in OI"].sum()
)

# Max Pain Calculation (Total OI method)
strikes = options_df["Strike Price"].values
ce_oi = options_df["CE OI"].values
pe_oi = options_df["PE OI"].values

pain_values = []

for i, strike in enumerate(strikes):
    # CE pain: for strikes below current strike
    ce_pain = ((strike - strikes[strikes <= strike]) * ce_oi[strikes <= strike]).sum()
    # PE pain: for strikes above current strike
    pe_pain = ((strikes[strikes >= strike] - strike) * pe_oi[strikes >= strike]).sum()

    total_pain = ce_pain + pe_pain
    pain_values.append(total_pain)

max_pain_strike = strikes[pain_values.index(min(pain_values))]

# Decision Logic
ce_change_total = options_df["CE Change in OI"].sum()
pe_change_total = options_df["PE Change in OI"].sum()

if pcr > 1 and pe_change_total > ce_change_total:
    bias = "UP"
    explanation = (
        "PCR > 1 and Put OI change is higher than Call OI change, "
        "showing bullish bias."
    )
elif pcr < 1 and ce_change_total > pe_change_total:
    bias = "DOWN"
    explanation = (
        "PCR < 1 and Call OI change is higher than Put OI change, "
        "showing bearish bias."
    )
else:
    bias = "RANGE / NO TRADE"
    explanation = (
        "PCR and OI change do not strongly favor one side, "
        "indicating a range-bound market."
    )

# Output results
print("\n===== NIFTY OPTIONS ANALYSIS =====")
print(f"Max Pain Strike: {max_pain_strike}")
print(f"Total CE OI: {total_ce_oi}")
print(f"Total PE OI: {total_pe_oi}")
print(f"PCR (Put/Call Ratio): {pcr:.2f}")
print(f"Net Change in OI (PE - CE): {net_change_oi}")
print(f"Bias: {bias}")
print(f"Reason: {explanation}")
