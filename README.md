# Airline Delay & Airport Operational Efficiency | USA 2025

## Project Overview

An end-to-end data analytics project examining US domestic
flight performance across 2025. The project identifies delay
patterns, evaluates airline and airport performance, and
provides data-driven recommendations for improving
operational efficiency.

## Dataset

- Source: Bureau of Transportation Statistics (BTS)
- Period: January–December 2025
- Total flight records: 7,001,619
- Reporting airlines: 14
- Airports: 352
- Routes: 6,938
- Processed dataset: 24 columns

[Original Data Source](https://www.transtats.bts.gov/)

## Tools and Technologies

- Python (Pandas, NumPy, Matplotlib)
- SQL (SQLite, DBeaver)
- Tableau Public
- Jupyter Notebook
- VS Code
- Git and GitHub

## Project Workflow

1. Collected 12 months of raw flight data from BTS.
2. Consolidated, cleaned and transformed data using Python.
3. Performed exploratory data analysis and feature engineering.
4. Imported the processed dataset into SQLite.
5. Conducted business analysis and cross-validated results
   using SQL.
6. Developed two interactive Tableau dashboards.
7. Published and documented the project.

## Key Performance Indicators

| Metric | Value |
|---|---:|
| Total Flights | 7,001,619 |
| On-Time Arrival Rate | 77.69% |
| Average Arrival Delay | 8.50 minutes |
| Cancellation Rate | 1.47% |
| Diversion Rate | 0.28% |
| Completed Flights | 6,879,485 |
| Cancelled Flights | 102,876 |
| Diverted Flights | 19,258 |

On-time arrival is defined as arriving less than 15 minutes
after the scheduled arrival time. Arrival performance
metrics exclude cancelled and diverted flights.

## Key Business Findings

- Late aircraft accounted for 39.19% of attributed delay
  minutes, followed by carrier-related delays at 32.45%.
- Morning departures achieved an 85.20% on-time arrival
  rate, compared with 69.16% for evening departures.
- July recorded a 71.11% on-time arrival rate, compared
  with 83.37% in September.
- Average arrival delay among late flights was 72.94 minutes.
- Airline and airport performance varied considerably,
  highlighting opportunities for targeted improvements.

## Business Recommendations

- Prioritize aircraft turnaround efficiency to reduce
  cascading delays.
- Review staffing and scheduling during high-delay periods.
- Strengthen operational planning during summer months.
- Investigate underperforming airports and routes while
  accounting for flight volume.
- Monitor carrier-related delays to identify opportunities
  for operational improvements.

## SQL Analysis

The SQL analysis is organized into six modules:

1. Airline Performance
2. Airport Performance
3. Route Reliability
4. Time Trends
5. Delay Causes
6. Data Validation

## Interactive Tableau Dashboards

### Dashboard 1: Executive Overview

Provides a high-level summary of flight volume, on-time
performance, arrival delays, cancellations, diversions
and monthly performance trends.

### Dashboard 2: Operational Performance

Examines airline performance, airport efficiency,
delay causes, departure periods and relationships
between flight volume and arrival delays.

[View Interactive Tableau Dashboards](https://public.tableau.com/app/profile/akshay.banala/viz/AirlineDelayAirportOperationalEfficiencyUSA2025/OperationalPerformance)

## Repository Structure

    airline-delay-analysis-2025/
    ├── notebooks/
    │   └── 01_data_inspection.ipynb
    ├── sql/
    │   ├── 01_airline_performance.sql
    │   ├── 02_airport_performance.sql
    │   ├── 03_route_reliability.sql
    │   ├── 04_time_trends.sql
    │   ├── 05_delay_causes.sql
    │   └── 06_data_validation.sql
    ├── dashboard/
    ├── requirements.txt
    ├── .gitignore
    └── README.md

## Reproducing the Analysis

1. Clone this repository.
2. Create and activate a Python virtual environment.
3. Install dependencies using:

       pip install -r requirements.txt

4. Download the January–December 2025 BTS On-Time
   Reporting Carrier datasets.
5. Place the raw CSV files in data/raw/.
6. Run the Python notebook to prepare the dataset.
7. Import the processed dataset into SQLite.
8. Execute the SQL analysis files.

Raw datasets, processed CSV files and the SQLite database
are excluded from this repository due to their large size.

## Author

Akshay Banala

Master's in Business Analytics

Skills demonstrated: Data Cleaning, Exploratory Data
Analysis, SQL, Data Validation, Business Intelligence,
Data Visualization and Analytical Storytelling.

## Dashboard Previews

### Executive Overview

![Executive Overview](dashboard/executive_overview.png)

### Operational Performance

![Operational Performance](dashboard/operational_performance.png)
