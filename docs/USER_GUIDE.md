# User Guide

[← Back to README](../README.md)

## 1. Installation

You need **Python 3.10 or newer**.

**Windows (easiest):** double-click `1_install.bat` once.

**Any computer:** open a terminal (or *Anaconda Prompt*) in the project folder and run:

```bash
pip install -r requirements.txt
```

## 2. Starting the app

**Windows:** double-click `2_run_app.bat`.

**Any computer:**

```bash
python -m streamlit run app.py
```

Your browser opens at **http://localhost:8501**. Keep the terminal window open while you use the app; close
it (or press `Ctrl + C`) to stop the app.

Use the menu on the left to move between the five pages.

---

## 3. Dashboard

<img src="images/dashboard.png" alt="Dashboard" width="100%">

- **Totals:** number of patients, readings, high-risk and medium-risk patients.
- **Patients who need attention:** every patient whose latest reading is Medium or High risk, worst first.
- **Charts:** patients per risk level, and the percentage of abnormal readings for each vital sign.

## 4. Patient Records

### Add a new patient

<img src="images/add-patient.png" alt="Add patient" width="100%">

1. Open the **Add new patient** tab.
2. Fill in the name (at least 3 letters), age, gender, blood group, phone, ward and medical history.
3. Click **Add patient**. The new patient ID (for example `P0031`) is shown.

### Search, edit or delete

<img src="images/patient-records.png" alt="Patient records" width="100%">

1. Open the **Search, edit or delete** tab and type an ID, name or ward (for example `Cardiology`).
2. Choose a patient from the drop-down list.
3. Change the details and click **Save changes**, or
4. tick *"I want to delete this patient and all their readings"* and click **Delete patient**.

## 5. Record Vital Signs

<img src="images/record-vitals.png" alt="Record vital signs" width="100%">

1. Choose the patient.
2. Enter temperature, systolic and diastolic blood pressure, heart rate and oxygen level.
3. Click **Save and check**.

The reading is saved and checked immediately. Each vital sign appears in a **green box (Normal)** or a
**red box (abnormal)**, followed by the **risk level** and the **possible health risks**.

If the numbers are not valid (for example diastolic higher than systolic), an error is shown and nothing is saved:

<img src="images/input-validation.png" alt="Input validation" width="100%">

## 6. Patient Report

<img src="images/patient-report.png" alt="Patient report" width="100%">

1. Choose a patient.
2. See the **latest reading** with its checks and risk level.
3. Under **Change over time**, choose a vital sign to see its trend. The green band is the normal range.
4. **All readings** lists every reading with its statuses and risk level.

## 7. Statistics and Reports

<img src="images/statistics.png" alt="Statistics" width="100%">

- **Summary statistics:** mean, median, standard deviation, minimum, maximum and percentiles for each vital sign.
- **Abnormal readings:** number and percentage of abnormal readings for each vital sign.
- **Distribution:** histogram of the chosen vital sign.
- **Compare groups:** averages by gender, age group or ward.
- **Download report:** a CSV file with the current status of every patient (opens in Excel).

---

## 8. Troubleshooting

| Problem | Solution |
|---|---|
| `python is not recognized` | Install Python with *"Add Python to PATH"* ticked, or use *Anaconda Prompt* |
| `No module named streamlit` | Run `pip install -r requirements.txt` (or `1_install.bat`) |
| `Port 8501 is already in use` | The app is already running in another window; close it, or run `python -m streamlit run app.py --server.port 8502` |
| Changes are not shown | Press `R` in the browser, or click *Rerun* at the top right |
| Start with the original sample data | Download the original `data/patients.csv` and `data/vitals.csv` from the repository again |
