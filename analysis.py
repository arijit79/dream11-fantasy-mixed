import pandas as pd
df = pd.read_csv("data/dream11_fantasy_mixed_cleaned.csv", parse_dates=["date"])
print(df.groupby("sport").agg(records=("record_id","count"), total=("entry_fee_inr","sum"), flag_rate=("won_prize","mean")).sort_values("total",ascending=False))
print(df.set_index("date").resample("M")["entry_fee_inr"].sum())
print("Correlation:", df[["entry_fee_inr","teams_created"]].corr().iloc[0,1])
