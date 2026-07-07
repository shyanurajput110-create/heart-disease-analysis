"""
HEART DISEASE ANALYSIS PROJECT - DATA PREPARATION SCRIPT
Team Member: Jyoti Sharma (Team Leader)
NASSCOM Internship | ICFAI University Jaipur

Run this script BEFORE loading data into Tableau.
"""

import csv
import os

# ============================================================
# STEP 1: Load the Dataset
# ============================================================
input_file  = "heart_disease_dataset.csv"
output_file = "heart_disease_cleaned.csv"

print("=" * 60)
print("  HEART DISEASE DATA PREPARATION")
print("=" * 60)

rows = []
with open(input_file, "r") as f:
    reader = csv.DictReader(f)
    original_headers = reader.fieldnames
    for row in reader:
        rows.append(row)

print(f"\n✅ Dataset loaded: {len(rows)} rows, {len(original_headers)} columns")

# ============================================================
# STEP 2: Check for Missing Values
# ============================================================
print("\n📋 Checking missing values...")
missing_found = False
for col in original_headers:
    missing = sum(1 for row in rows if row[col].strip() == "")
    if missing > 0:
        print(f"   ⚠️  Column '{col}': {missing} missing values")
        missing_found = True
if not missing_found:
    print("   ✅ No missing values found!")

# ============================================================
# STEP 3: Check for Duplicates
# ============================================================
print("\n📋 Checking duplicate rows...")
seen = set()
duplicates = 0
unique_rows = []
for row in rows:
    key = tuple(row[c] for c in original_headers)
    if key in seen:
        duplicates += 1
    else:
        seen.add(key)
        unique_rows.append(row)

if duplicates > 0:
    print(f"   ⚠️  Found {duplicates} duplicate row(s). Removing...")
    rows = unique_rows
else:
    print("   ✅ No duplicate rows found!")

# ============================================================
# STEP 4: Check & Fix Data Types
# ============================================================
print("\n📋 Checking data types...")
errors = 0
numeric_cols = ["age", "sex", "cp", "trestbps", "chol", "fbs",
                "restecg", "thalach", "exang", "oldpeak", "slope",
                "ca", "thal", "target"]

for row in rows:
    for col in numeric_cols:
        try:
            float(row[col])
        except ValueError:
            print(f"   ⚠️  Invalid value in column '{col}': '{row[col]}'")
            errors += 1

if errors == 0:
    print("   ✅ All data types are correct!")

# ============================================================
# STEP 5: Add Readable/Derived Columns
# ============================================================
print("\n📋 Adding human-readable columns...")

def age_group(age):
    age = int(age)
    if age < 40:   return "Below 40"
    elif age <= 50: return "40-50"
    elif age <= 60: return "51-60"
    else:           return "Above 60"

def gender(sex):
    return "Male" if str(sex) == "1" else "Female"

def chest_pain(cp):
    cp = int(cp)
    return ["Typical Angina", "Atypical Angina",
            "Non-Anginal Pain", "Asymptomatic"][cp] if cp in range(4) else str(cp)

def cholesterol_cat(chol):
    c = int(chol)
    if c < 200: return "Desirable"
    elif c <= 239: return "Borderline High"
    else: return "High"

def bp_cat(bp):
    b = int(bp)
    if b < 120: return "Normal"
    elif b <= 139: return "Prehypertension"
    else: return "Hypertension"

def disease_status(t):
    return "Heart Disease" if str(t) == "1" else "No Disease"

for row in rows:
    row["Age_Group"]            = age_group(row["age"])
    row["Gender"]               = gender(row["sex"])
    row["Chest_Pain_Type"]      = chest_pain(row["cp"])
    row["Cholesterol_Category"] = cholesterol_cat(row["chol"])
    row["BP_Category"]          = bp_cat(row["trestbps"])
    row["Disease_Status"]       = disease_status(row["target"])

print("   ✅ Added: Age_Group, Gender, Chest_Pain_Type, Cholesterol_Category, BP_Category, Disease_Status")

# ============================================================
# STEP 6: Summary Statistics
# ============================================================
print("\n" + "=" * 60)
print("  DATASET SUMMARY")
print("=" * 60)

total = len(rows)
disease = sum(1 for r in rows if r["target"] == "1")
no_disease = total - disease
males = sum(1 for r in rows if r["sex"] == "1")
females = total - males

avg_age  = sum(int(r["age"]) for r in rows) / total
avg_chol = sum(int(r["chol"]) for r in rows) / total
avg_bp   = sum(int(r["trestbps"]) for r in rows) / total

print(f"\n  Total Records      : {total}")
print(f"  Heart Disease Cases: {disease} ({disease/total*100:.1f}%)")
print(f"  No Disease Cases   : {no_disease} ({no_disease/total*100:.1f}%)")
print(f"  Male Patients      : {males}")
print(f"  Female Patients    : {females}")
print(f"  Average Age        : {avg_age:.1f} years")
print(f"  Average Cholesterol: {avg_chol:.1f} mg/dl")
print(f"  Average Blood Press: {avg_bp:.1f} mm Hg")
print(f"  Total Columns      : {len(original_headers) + 6} (14 original + 6 derived)")

# ============================================================
# STEP 7: Save Cleaned File
# ============================================================
new_headers = original_headers + [
    "Age_Group", "Gender", "Chest_Pain_Type",
    "Cholesterol_Category", "BP_Category", "Disease_Status"
]

with open(output_file, "w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=new_headers)
    writer.writeheader()
    writer.writerows(rows)

print(f"\n✅ Cleaned file saved: '{output_file}'")
print("✅ Use 'heart_disease_cleaned.csv' in Tableau for better labels!")
print("\n" + "=" * 60)
