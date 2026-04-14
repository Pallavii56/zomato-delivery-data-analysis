# 🍽️ Zomato Delivery Data Analysis

## 📌 Project Overview
This project analyzes food delivery operations to identify factors affecting delivery time and improve overall efficiency.

Using real-world delivery data, the project performs end-to-end analysis — from data cleaning to business insights and dashboard visualization.

---

## 🎯 Business Objective
To analyze delivery performance and answer key questions such as:
- What factors increase delivery time?
- How do traffic and weather affect operations?
- When are peak delivery hours?
- How can delivery efficiency be improved?

---

## 📂 Dataset Information
- Contains delivery-level data including:
  - Delivery time
  - Traffic conditions
  - Weather conditions
  - City
  - Order timestamps
  - Delivery ratings

---

## 🛠️ Tools & Technologies
- Python (Pandas, Matplotlib, Seaborn)
- SQL (MySQL)
- Power BI

---

## 📊 Key Analysis Performed
- Data Cleaning & Preprocessing
- Feature Engineering (Prep Time Calculation)
- Exploratory Data Analysis (EDA)
- Traffic Impact on Delivery Time
- City-wise Performance Analysis
- Weather Impact Analysis
- Peak Delivery Hours Identification
- Prep Time vs Delivery Time Analysis

---

## 💡 Key Insights
- 🚦 Traffic congestion is the biggest factor affecting delivery time  
- 🌆 Certain cities show higher delivery delays indicating inefficiencies  
- ⏰ Peak delivery hours occur in the evening (7 PM – 10 PM)  
- 🌧️ Weather conditions negatively impact delivery efficiency  
- 🎉 Festivals increase delivery time due to higher demand  
- 🍳 Faster preparation time significantly reduces total delivery time  

---

## 📌 Business Impact
- Helps optimize delivery operations  
- Identifies peak hours for better resource planning  
- Improves delivery efficiency by reducing delays  


## 📈 Power BI Dashboard
An interactive dashboard was built to monitor delivery performance.

### Dashboard Features:
- KPI Cards (Avg Delivery Time, Total Orders, Ratings)
- Traffic vs Delivery Time Analysis
- City-wise Performance Comparison
- Weather Impact Visualization
- Peak Hour Analysis

👉 ![alt text](<Screenshot 2026-04-08 222313.png>)

---

## 📁 Project Structure
zomato-data-analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│       └── cleaned_data.csv
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_eda.ipynb
│
├── powerbi/
│   └── dashboard.pbix
│
├── sql/
│   └── business_analysis.sql
│
├── visual_charts/
│   ├── city_vs_delivery.png
│   ├── correlation_heatmap.png
│   ├── traffic_vs_delivery.png 
│   └── weather_vs_delivery.png 
│
├── README.md
├── requirements.txt
---

## 🚀 Outcome
This project demonstrates the ability to:
- Perform end-to-end data analysis
- Derive actionable business insights
- Build interactive dashboards
- Translate data into decision-making strategies

---

## 🔗 Future Improvements
- Predict delivery time using Machine Learning  
- Deploy dashboard online (Power BI Service)  
- Automate data pipeline for real-time insights  