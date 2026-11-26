
import pandas as pd
from pathlib import Path
from getpass import getpass
from sqlalchemy import create_engine, URL, text

# 1. Database connection
username = "root"
password = getpass("Enter MySQL password: ")

url = URL.create(
    drivername="mysql+pymysql",
    username=username,
    password=password,
    host="localhost",
    port=3307,
    database="ev_demand_db"
)

engine = create_engine(url)

# 2. Locate original CSV
csv_file = Path(__file__).parent / "Electric_Vehicle_Population_Size_History_By_County_.csv"

try:
    # 3. Read CSV
    df = pd.read_csv(csv_file)
    print("CSV loaded:", len(df), "records")

    # 4. Rename CSV columns to match MySQL
    df = df.rename(columns={
        "Date": "date_text",
        "County": "county",
        "State": "state",
        "Vehicle Primary Use": "vehicle_primary_use",
        "Battery Electric Vehicles (BEVs)": "battery_electric_vehicles",
        "Plug-In Hybrid Electric Vehicles (PHEVs)": "plug_in_hybrid_electric_vehicles",
        "Electric Vehicle (EV) Total": "ev_total",
        "Non-Electric Vehicle Total": "non_ev_total",
        "Total Vehicles": "total_vehicles",
        "Percent Electric Vehicles": "percent_ev"
    })

    # 5. Select the database columns
    columns = [
        "date_text", "county", "state",
        "vehicle_primary_use",
        "battery_electric_vehicles",
        "plug_in_hybrid_electric_vehicles",
        "ev_total", "non_ev_total",
        "total_vehicles", "percent_ev"
    ]

    if not set(columns).issubset(df.columns):
        raise ValueError("CSV columns do not match expected schema")

    df = df[columns]

    # 6. Convert numeric columns
    numeric_columns = [
        "battery_electric_vehicles",
        "plug_in_hybrid_electric_vehicles",
        "ev_total",
        "non_ev_total",
        "total_vehicles",
        "percent_ev"
    ]

    for col in numeric_columns:
        df[col] = pd.to_numeric(df[col], errors="coerce")

    # 7. Prevent accidental duplicate imports
    with engine.begin() as connection:
        count = connection.execute(
            text("SELECT COUNT(*) FROM ev_sales_raw")
        ).scalar()

        if count > 0:
            raise RuntimeError(
                f"Table already contains {count} records. Import stopped."
            )

        # 8. Insert records into MySQL
        df.to_sql(
            "ev_sales_raw",
            con=connection,
            if_exists="append",
            index=False,
            chunksize=500,
            method="multi"
        )

    print("Data imported successfully!")
    print("Total records:", len(df))

except Exception as e:
    print("Import failed:", e)

finally:
    engine.dispose()
