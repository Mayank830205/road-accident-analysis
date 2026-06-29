# 🚦 Road Accident Analysis

A comprehensive data analysis project that explores road accident patterns using **Python, Pandas, SQL, and Jupyter Notebook**. The project focuses on cleaning raw accident data, performing exploratory data analysis (EDA), and generating meaningful visualizations to uncover trends related to accident severity, weather conditions, vehicle types, road infrastructure, and casualties.

---

## 📌 Project Overview

Road accidents remain a major public safety concern. This project analyzes accident records to identify high-risk locations, common accident causes, and environmental factors contributing to road accidents.

The complete workflow includes:

* Data Cleaning
* Exploratory Data Analysis (EDA)
* SQL-based Analysis
* Data Visualization
* Insight Generation

---

## 🎯 Objectives

* Clean and preprocess raw accident data.
* Analyze accident trends across different cities and states.
* Identify major accident causes.
* Study the impact of weather and road conditions.
* Compare accident severity and casualty counts.
* Generate visual reports for better decision-making.

---

## 🛠️ Tech Stack

| Category      | Tools               |
| ------------- | ------------------- |
| Programming   | Python              |
| Data Analysis | Pandas, NumPy       |
| Visualization | Matplotlib, Seaborn |
| Database      | SQL                 |
| Environment   | Jupyter Notebook    |

---

## 📂 Project Structure

```text
road-accident-analysis/
│
├── data/
│   ├── raw/
│   │   └── road_accident_dirty.csv
│   └── processed/
│       └── cleaned.csv
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_eda_analysis.ipynb
│   └── 03_visualization.ipynb
│
├── sql/
│   ├── schema.sql
│   ├── data.sql
│   └── queries.sql
│
├── outputs/
│   ├── charts/
│   └── reports/
│       └── insights.txt
│
├── requirements.txt
└── README.md
```

---

## 🔄 Project Workflow

### 1️⃣ Data Cleaning

The first notebook prepares the raw dataset for analysis by:

* Loading the raw dataset
* Inspecting dataset structure
* Handling missing values
* Removing duplicate records
* Converting date columns
* Saving the cleaned dataset

**Output**

```
data/processed/cleaned.csv
```

---

### 2️⃣ Exploratory Data Analysis (EDA)

The second notebook investigates accident trends using descriptive statistics.

Analysis includes:

* Accident distribution by city
* Accident distribution by state
* Severity analysis
* Vehicle-wise accident analysis
* Weather condition analysis
* Road type analysis
* Casualty statistics
* Most dangerous cities
* Most frequent accident causes
* High-risk weather and road combinations

---

### 3️⃣ Data Visualization

The final notebook creates informative charts for better understanding of the dataset.

Visualizations include:

* Bar Charts
* Pie Charts
* Monthly Trend Analysis
* Heatmaps
* Category Comparisons

Generated charts are saved in:

```
outputs/charts/
```

---

## 🗃 SQL Analysis

The project also includes SQL scripts for performing database analysis.

| File        | Description                 |
| ----------- | --------------------------- |
| schema.sql  | Creates the database schema |
| data.sql    | Inserts accident records    |
| queries.sql | Analytical SQL queries      |

Example analyses include:

* Total accidents by state
* Top accident-prone cities
* Casualties by vehicle type
* Weather-wise accident counts
* Severity analysis
* Road type comparisons

---

## 📊 Key Insights

After cleaning and analyzing **1,000 accident records**, the project identified several important trends:

* 📍 Maharashtra recorded the highest number of accidents.
* 🚗 Delhi experienced the highest accident burden among cities.
* 🌧️ Rain was the most hazardous weather condition.
* 🛣️ Highways reported slightly more accidents than city roads.
* 🚙 Cars accounted for the largest share of casualties.
* ⚠️ Slippery roads emerged as the most common accident cause.
* 👥 Total casualties recorded: **2,087**

---

## 📈 Sample Analysis Questions

This project answers questions such as:

* Which state has the highest accident rate?
* Which cities are the most accident-prone?
* Which weather conditions are the most dangerous?
* Which vehicle type is involved in the most casualties?
* Which road conditions contribute most to accidents?
* What are the leading causes of road accidents?

---

## 🚀 Installation

Clone the repository:

```bash
git clone https://github.com/Mayank830205/road-accident-analysis.git
```

Navigate to the project directory:

```bash
cd road-accident-analysis
```

Install dependencies:

```bash
pip install -r requirements.txt
```

---

## ▶️ Running the Project

Execute the notebooks in the following order:

1. `01_data_cleaning.ipynb`
2. `02_eda_analysis.ipynb`
3. `03_visualization.ipynb`

Open the notebooks using:

* Jupyter Notebook
* JupyterLab
* VS Code

---

## 📁 Outputs

The project generates:

```
✔ Cleaned Dataset
✔ SQL Analysis
✔ Charts
✔ Heatmaps
✔ Statistical Insights
✔ Summary Report
```

Output files are stored in:

```
outputs/
├── charts/
└── reports/
```

---

## 📦 Dependencies

```text
pandas
numpy
matplotlib
seaborn
```

Install all dependencies:

```bash
pip install -r requirements.txt
```

---

## 🔮 Future Improvements

Possible enhancements include:

* Interactive Power BI Dashboard
* Streamlit Web Application
* Machine Learning Accident Prediction
* Time Series Forecasting
* Geographic (GIS) Accident Mapping
* Automated Reporting
* Real-time Data Integration

---

## 🤝 Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a new feature branch.
3. Commit your changes.
4. Push the branch.
5. Open a Pull Request.

---

## 📄 License

This project is available under the **MIT License**.

---

## 👨‍💻 Author

**Mayank Shringi**

* GitHub: https://github.com/Mayank830205
* LinkedIn: https://www.linkedin.com/in/mayank-shringi-28a536284

---

⭐ If you found this project useful, consider giving it a **Star** on GitHub.
