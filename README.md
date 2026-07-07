# ❤️ Heart Disease Analysis — Data Visualization Project

> **NASSCOM IT-ITeS Sector Skills Council Internship | ICFAI University, Jaipur | BCA**

---

## 🔗 Live Demo
**➡️ [View Live Website](https://YOUR-USERNAME.github.io/heart-disease-analysis)**
*(Replace YOUR-USERNAME with your GitHub username after deployment)*

---

## 📸 Project Highlights
- 🎨 **Animated UI** — Scroll animations, gradient hero, floating effects
- 📊 **8 Interactive Charts** — Bar, Doughnut, Pie, Line, Grouped-Bar with Chart.js
- 🔽 **4 Live Filters** — Gender, Age Group, Disease Status, Chest Pain Type
- 📖 **5-Scene Data Story** — Guided narrative with progress bar
- 📱 **Fully Responsive** — Works on mobile, tablet, desktop
- 🚀 **GitHub Pages Ready** — Pure HTML/CSS/JS, no server needed

---

## 📁 Project Structure
```
heart-disease-analysis/
├── index.html                    ← Home page (hero + features + scenarios)
├── dashboard.html                ← 8 charts + 4 live filters + KPI cards
├── story.html                    ← 5-scene guided narrative
├── about.html                    ← Team, dataset, tools, task assignments
├── css/
│   └── style.css                 ← All styles + animations
├── js/
│   ├── data.js                   ← Dataset + chart helpers
│   └── animations.js             ← Scroll observer + counter animation
├── heart_disease_dataset.csv     ← Raw UCI dataset (302 rows, 14 cols)
├── heart_disease_cleaned.csv     ← Cleaned + 6 derived columns
├── heart_disease_sql.sql         ← Full MySQL script (15+ queries)
├── data_preparation.py           ← Python cleaning script
└── README.md                     ← This file
```

---

## 👥 Team & Task Assignments

| Member | Role | Tasks |
|---|---|---|
| 👩 **Jyoti Sharma** | Team Leader | Downloading Dataset · Prepare Data for Visualization · Record Explanation Video |
| 👨 **Ravi Saini** | Dashboard & Data | Responsive Dashboard Design · Amount of Data to DB · No. of Calculation Fields |
| 👨 **Vishal Kumawat** | SQL & Web | Storing Data in DB + SQL Operations · Connect DB with Tableau · Flask Web Embed |
| 👨 **Shyanu Rajput** | Visualizations | No. of Unique Visualizations · Utilization of Data Filters · No. of Graphs |
| 👨 **Rohit Sharma** | Story & Docs | No. of Scenes of Story · Publishing · Project Documentation |

---

## 📊 Dashboard Features

### KPI Cards (5)
Total Patients · Heart Disease Count · Disease Rate % · Male Count · Female Count

### Charts (8 Unique Visualizations)
| # | Chart Type | Fields |
|---|---|---|
| 1 | Grouped Bar | Age Group × Disease Status |
| 2 | Doughnut | Overall Disease Split |
| 3 | Grouped Bar | Gender × Disease |
| 4 | Grouped Bar | Chest Pain Type × Disease |
| 5 | Line Chart | Age vs Max Heart Rate |
| 6 | Grouped Bar | Cholesterol Category |
| 7 | Grouped Bar | Blood Pressure Category |
| 8 | Pie Chart | Thalassemia Type |

### Filters (4)
- Gender: All / Male / Female
- Age Group: All / Below 40 / 40–50 / 51–60 / Above 60
- Disease Status: All / Heart Disease / No Disease
- Chest Pain Type: All / Typical / Atypical / Non-Anginal / Asymptomatic

---

## 📖 Story Scenes (5)
1. **Project Overview** — Dataset summary and goals
2. **Patient Demographics** — Age and gender distribution
3. **Risk Factor Analysis** — Chest pain, cholesterol, BP patterns
4. **Disease vs No Disease** — Side-by-side comparison (HR, BP, ST depression)
5. **Conclusion & Insights** — Key findings + risk factor importance chart

---

## 🗃️ Dataset
| Property | Value |
|---|---|
| Source | UCI Machine Learning Repository — Cleveland Heart Disease |
| File | heart_disease_dataset.csv |
| Records | 302 patients (303 original − 1 duplicate) |
| Features | 14 original + 6 derived = 20 columns |
| Target | 1 = Heart Disease · 0 = No Disease |
| Disease Rate | 54.3% (164 out of 302) |

---

## 🚀 HOW TO PUBLISH ON GITHUB PAGES

### ✅ Step 1 — Create GitHub Account
Go to **[github.com](https://github.com)** → Sign Up (free)

### ✅ Step 2 — Create New Repository
1. Click **"+"** (top right) → **"New repository"**
2. Repository name: `heart-disease-analysis`
3. Set visibility: **Public** ✅
4. Click **"Create repository"**

### ✅ Step 3 — Upload All Files
1. On the repository page, click **"uploading an existing file"**
2. **Extract the ZIP** on your computer first
3. Drag and drop **ALL files and folders** from the extracted folder
4. Scroll down → Click **"Commit changes"**

### ✅ Step 4 — Enable GitHub Pages
1. Go to repository **Settings** tab
2. Click **"Pages"** in the left sidebar
3. Under **"Source"** → Select **"Deploy from a branch"**
4. Branch: **main** · Folder: **/ (root)**
5. Click **Save**

### ✅ Step 5 — Get Your Live Link
Wait **1–2 minutes**, then your website is live at:
```
https://YOUR-USERNAME.github.io/heart-disease-analysis
```
Share this link with your mentor and team! 🎉

---

## 🛠️ Technologies Used
| Tech | Purpose |
|---|---|
| HTML5 + CSS3 | Structure & animated styling |
| Vanilla JavaScript | Chart logic + filter functionality |
| Chart.js 4.4 | 8 interactive animated charts |
| Google Fonts (Poppins) | Typography |
| Python 3 | Data cleaning & preparation |
| MySQL | Database & SQL operations |
| GitHub Pages | Free static hosting |

---

## 📄 License
Educational/Internship project. © 2025 NASSCOM Internship | ICFAI University, Jaipur
