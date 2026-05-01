# Road Accident Analysis

This project analyzes road accident data using Jupyter notebooks. The workflow is split into three stages: data cleaning, exploratory data analysis (EDA), and visualization. The project reads a raw accident dataset, prepares a cleaned version, explores accident patterns, and generates charts and written insights.

## Project Goal

The main goal of this project is to identify patterns in road accidents based on:

- city
- state
- weather
- road type
- vehicle type
- accident cause
- severity
- casualties

## Project Structure

```text
road-accident-analysis/
|-- data/
|   |-- raw/
|   |   `-- road_accident_dirty.csv
|   `-- processed/
|       `-- cleaned.csv
|-- notebooks/
|   |-- 01_data_cleaning.ipynb
|   |-- 02_eda_analysis.ipynb
|   `-- 03_visualization.ipynb
|-- outputs/
|   |-- charts/
|   `-- reports/
|       `-- insights.txt
|-- requirements.txt
`-- README.md
```

## Notebook Workflow

### 1. Data Cleaning

Notebook: `notebooks/01_data_cleaning.ipynb`

This notebook:

- loads the raw dataset
- checks dataset shape and column information
- identifies missing values
- fills missing values in selected columns
- removes duplicate rows
- converts the `Date` column
- saves the cleaned dataset to `data/processed/cleaned.csv`

### 2. Exploratory Data Analysis

Notebook: `notebooks/02_eda_analysis.ipynb`

This notebook analyzes:

- accidents by city and state
- accidents by severity
- accidents by weather, vehicle type, and road type
- total casualties by state, weather, and road type
- most dangerous cities
- most frequent causes
- highest-risk weather and road combinations

### 3. Visualization

Notebook: `notebooks/03_visualization.ipynb`

This notebook creates visual outputs such as:

- bar charts for accident distribution
- pie charts for casualty distribution
- monthly casualty trend
- heatmaps for city vs severity
- heatmaps for weather vs road type

Generated charts are saved in `outputs/charts/`.

## Key Results

Based on the notebook analysis:

- the cleaned dataset contains 1,000 accident records
- total casualties are 2,087
- Maharashtra has the highest number of accidents and casualties at the state level
- Delhi is the highest-burden city in terms of both accidents and casualties
- rain is the most critical weather condition in this dataset
- highways and city roads both contribute heavily to accident burden, with highways slightly higher
- cars contribute the highest total casualties among vehicle types
- slippery road is the most frequent accident cause

Detailed insights are available in `outputs/reports/insights.txt`.

## Requirements

Install the required Python libraries:

```bash
pip install -r requirements.txt
```

Current dependencies listed in `requirements.txt`:

- pandas
- numpy
- matplotlib
- seaborn

## How To Run

Open the notebooks in the following order:

1. `notebooks/01_data_cleaning.ipynb`
2. `notebooks/02_eda_analysis.ipynb`
3. `notebooks/03_visualization.ipynb`

You can run them in Jupyter Notebook or JupyterLab.

## Outputs

- Cleaned dataset: `data/processed/cleaned.csv`
- Charts: `outputs/charts/`
- Written insight summary: `outputs/reports/insights.txt`

## Notes

- This project follows a simple notebook-based data analysis workflow.
- The notebooks are organized clearly by stage, making the analysis easier to follow.
- The project can be extended further with dashboards, predictive modeling, or more advanced statistical analysis.
