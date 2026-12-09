import pandas as pd


class FidelityImporter:
    def __init__(self, filepath):
        self.filepath = filepath

    def load_positions(self):
        df = pd.read_csv(self.filepath)

        # Clean Fidelity formatting
        for col in [
            "Current value",
            "Cost basis total",
            "Total gain/loss dollar",
        ]:
            if col in df.columns:
                df[col] = (
                    df[col]
                    .astype(str)
                    .str.replace("$", "", regex=False)
                    .str.replace(",", "", regex=False)
                    .str.replace("+", "", regex=False)
                )

                df[col] = pd.to_numeric(df[col], errors="coerce")

        return df

    def summarize_accounts(self):
        df = self.load_positions()

        return (
            df.groupby("Account name")
            ["Current value"]
            .sum()
            .sort_values(ascending=False)
        )


if __name__ == "__main__":
    importer = FidelityImporter(
        "sample-data/Portfolio_Positions_Dec-08-2026.csv"
    )

    positions = importer.load_positions()

    print(positions.head())

    print("\nAccount Summary\n")
    print(importer.summarize_accounts())
