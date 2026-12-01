# Methodology

[← Back to README](../README.md)

This document describes how the application decides whether a reading is abnormal, how the risk level is
calculated, and which statistics and charts are produced.

## 1. Data

- **Sample dataset:** 30 fictional patients and 205 vital-sign readings recorded over about three days
  (`data/patients.csv`, `data/vitals.csv`).
- Patients were generated with typical clinical profiles (healthy, high blood pressure, fever, low oxygen,
  slow heart rate…) so that every feature can be demonstrated. **No real patient data is used.**
- Each reading contains: temperature (°C), systolic and diastolic blood pressure (mmHg), heart rate (beats per
  minute) and oxygen saturation SpO₂ (%).

### Input validation

Before a reading is saved:

- every value must be inside a realistic input range (for example temperature 30–45 °C), enforced by the form;
- diastolic blood pressure must be lower than systolic blood pressure.

Invalid readings are rejected with an error message and nothing is saved.

## 2. Abnormality detection

Each vital sign is compared with standard adult resting ranges using simple `if / elif / else` rules
(`analysis.py`, part 1). The most serious condition is checked first.

| Vital sign | Status | Condition |
|---|---|---|
| **Temperature** | High fever ⛔ | ≥ 39.5 °C |
| | Fever | 38.0 – 39.4 °C |
| | Normal | 36.1 – 37.9 °C |
| | Low temperature | < 36.1 °C |
| **Blood pressure** | Very high BP ⛔ | systolic ≥ 180 **or** diastolic ≥ 120 mmHg |
| | High BP | systolic ≥ 140 **or** diastolic ≥ 90 mmHg |
| | Low BP | systolic < 90 **or** diastolic < 60 mmHg |
| | Normal | otherwise |
| **Heart rate** | Fast heart rate | > 100 bpm |
| | Slow heart rate | < 60 bpm |
| | Normal | 60 – 100 bpm |
| **Oxygen (SpO₂)** | Very low oxygen ⛔ | < 90 % |
| | Low oxygen | 90 – 94 % |
| | Normal | 95 – 100 % |

⛔ = danger status (always High risk).

The 140/90 mmHg limit follows the World Health Organization definition of hypertension; the other ranges are
commonly taught adult reference values.

## 3. Risk level

<p align="center"><img src="images/risk-logic.svg" alt="Risk logic" width="90%"></p>

```
if any status is a danger status      -> High
else count the abnormal statuses:
     0 abnormal                        -> Low
     1 abnormal                        -> Medium
     2 or more abnormal                -> High
```

### Possible health risks

Each abnormal status is linked to a possible health risk, which is shown to the user:

| Status | Possible risk |
|---|---|
| Fever | Possible infection |
| High fever | Serious infection – needs urgent attention |
| Low temperature | Risk of hypothermia |
| High BP | Risk of heart disease and stroke (hypertension) |
| Very high BP | Hypertensive emergency – needs urgent attention |
| Low BP | Risk of dizziness, dehydration or shock |
| Fast heart rate | Heart under strain (infection, dehydration or anxiety) |
| Slow heart rate | Possible heart rhythm problem |
| Low oxygen | Possible breathing or lung problem |
| Very low oxygen | Breathing emergency – needs urgent attention |

### Worked examples

| Patient | Temperature | BP | Heart rate | SpO₂ | Abnormal | Risk |
|---|---|---|---|---|---|---|
| P0001 | 36.8 Normal | 119/72 Normal | 80 Normal | 98 Normal | 0 | **Low** |
| P0031 | 38.6 Fever | 104/66 Normal | 118 Fast | 93 Low oxygen | 3 | **High** |
| P0024 | 39.6 High fever ⛔ | 93/57 Low BP | 127 Fast | 93 Low oxygen | 4 | **High** |

## 4. Statistics

Calculated with pandas and NumPy (`analysis.py`, part 3):

| Statistic | How |
|---|---|
| Latest reading per patient | sort by date, keep the last row of each patient |
| Mean, median, standard deviation, min, max | `np.mean`, `np.median`, `np.std`, `np.min`, `np.max` |
| 25th and 75th percentiles | `np.percentile` |
| Abnormal readings per vital sign | count of statuses that are not Normal, and percentage |
| Patients per risk level | `value_counts()` |
| Averages by gender, age group or ward | `groupby().mean()`; age groups made with `pd.cut()` (Under 40, 40–59, 60+) |

## 5. Visualisations

Created with Matplotlib (`analysis.py`, part 4):

| Chart | Type | Purpose |
|---|---|---|
| Patients by risk level | Bar chart | How many patients are Low, Medium, High |
| Abnormal readings by vital sign | Horizontal bar chart | Which vital sign is abnormal most often |
| Distribution of a vital sign | Histogram | How values are spread, with the mean marked |
| Average by group | Bar chart | Compare genders, age groups or wards |
| Vital sign over time | Line chart | One patient's trend, with the normal range shaded green |

## 6. Limitations

- The ranges are for healthy adults at rest; they are not adjusted for age, pregnancy or medical conditions.
- The risk rule counts abnormal values equally; real clinical scores weight them differently.
- The system has not been validated clinically and must not be used for real medical decisions.
