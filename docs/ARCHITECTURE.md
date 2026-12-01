# Architecture

[← Back to README](../README.md)

This document explains how the application is organised, how data moves through it, and why it was designed
this way.

## 1. Overview

<p align="center"><img src="images/architecture.svg" alt="System architecture" width="100%"></p>

The application follows a simple **three-layer design**:

| Layer | File | Responsibility | Libraries |
|---|---|---|---|
| Presentation | `app.py` | Shows pages, forms, tables and charts; reacts to clicks | Streamlit |
| Data | `patient_data.py` | Reads and writes the CSV files (create, read, update, delete) | pandas |
| Analysis | `analysis.py` | Checks vital signs, decides risk, calculates statistics, draws charts | pandas, NumPy, Matplotlib |

`app.py` is the only file that talks to the user. It calls `patient_data.py` to get or save data and
`analysis.py` to process it. `analysis.py` never reads or writes files, and `patient_data.py` never draws
anything. This separation keeps each file short and easy to understand.

## 2. Modules

### `app.py` – user interface

| Function | Purpose |
|---|---|
| `dashboard_page()` | Totals, patients who need attention, risk and abnormal-rate charts |
| `patients_page()` | Add a patient; search, edit and delete patients |
| `record_vitals_page()` | Vital-sign form → validation → save → instant check |
| `patient_report_page()` | Latest check, trend chart and history of one patient |
| `statistics_page()` | Summary statistics, abnormal rates, histogram, group comparison, CSV download |
| `show_reading_result()` | Shared helper: four status boxes plus the risk level for one reading |
| `choose_patient()` | Shared helper: patient drop-down list |

The sidebar menu at the bottom of the file decides which page function runs.

### `patient_data.py` – data layer

| Function | Operation |
|---|---|
| `load_patients()`, `load_vitals()` | **Read** the CSV files into pandas DataFrames |
| `save_patients()`, `save_vitals()` | Write DataFrames back to the CSV files |
| `add_patient()`, `add_reading()` | **Create** new rows |
| `update_patient()` | **Update** a patient's details |
| `delete_patient()` | **Delete** a patient and all of their readings |
| `search_patients()` | Find patients by ID, name or ward |
| `next_patient_id()` | Generate the next ID (P0030 → P0031) |
| `vitals_with_patient_details()` | Join readings with patient name, age, gender and ward (`merge`) |

### `analysis.py` – analysis layer

| Part | Functions | Purpose |
|---|---|---|
| 1. Checks | `check_temperature()`, `check_blood_pressure()`, `check_heart_rate()`, `check_spo2()` | Label each value Normal or abnormal |
| 2. Risk | `check_reading()`, `add_check_columns()` | Risk level for one reading / for every reading in a table |
| 3. Statistics | `latest_readings()`, `summary_statistics()`, `abnormal_counts()`, `risk_counts()`, `average_by_group()` | pandas and NumPy calculations |
| 4. Charts | `risk_bar_chart()`, `abnormal_bar_chart()`, `histogram()`, `group_bar_chart()`, `trend_chart()` | Matplotlib figures returned to `app.py` |

## 3. Data flow: recording a reading

<p align="center"><img src="images/workflow.svg" alt="Workflow" width="100%"></p>

The same flow as a sequence diagram:

```mermaid
sequenceDiagram
    actor Nurse
    participant App as app.py
    participant Data as patient_data.py
    participant Analysis as analysis.py
    participant CSV as data/vitals.csv

    Nurse->>App: Enter vital signs, click "Save and check"
    App->>App: Validate (diastolic < systolic)
    alt input not valid
        App-->>Nurse: Show error, nothing saved
    else input valid
        App->>Data: add_reading(reading)
        Data->>CSV: append row and save
        App->>Analysis: check_reading(values)
        Analysis-->>App: statuses, abnormal count, risk level, possible risks
        App-->>Nurse: Green / red status boxes and risk level
    end
```

Because every page reads the latest data from the CSV files each time it is shown, the dashboard and
statistics update automatically after a new reading.

## 4. Data model

<p align="center"><img src="images/data-model.svg" alt="Data model" width="85%"></p>

- `patients.csv` has one row per patient; `patient_id` (e.g. `P0031`) is unique.
- `vitals.csv` has one row per reading; `patient_id` links each reading to a patient (one patient → many readings).
- When a patient is deleted, their readings are deleted too, so no reading is left without a patient.
- Only the raw measurements are stored. Statuses and risk levels are **calculated when needed**, so changing a
  rule in `analysis.py` immediately applies to all old readings.

## 5. How Streamlit runs the app

Streamlit re-runs `app.py` from top to bottom every time the user interacts with the page (clicks a button,
changes a value). Each run:

1. reads the sidebar choice,
2. calls the matching page function,
3. loads the latest data from the CSV files,
4. processes it with `analysis.py`,
5. draws the page.

Forms (`st.form`) collect several inputs and send them together only when the submit button is pressed.

## 6. Design decisions

| Decision | Reason |
|---|---|
| **Three files, one responsibility each** | Easy to read, test and divide between team members |
| **Streamlit** for the interface | A complete web interface in pure Python; shows pandas tables and Matplotlib charts directly |
| **CSV files** for storage | Small dataset; readable in Excel; pandas reads and writes them in one line |
| **Rule-based risk assessment** | Transparent and explainable; no labelled outcome data is needed |
| **Results calculated, not stored** | Data never gets out of date when a rule changes |
| **Chart functions return figures** | Drawing (analysis.py) stays separate from displaying (app.py) |
