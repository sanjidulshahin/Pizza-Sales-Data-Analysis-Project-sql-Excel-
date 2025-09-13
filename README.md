<h1>🍕 Pizza Sales Data Analysis (SQL Server + Excel Dashboard)</h1>

<p>
This project demonstrates <b>end-to-end data analysis</b> using <b>Microsoft SQL Server (MSSQL)</b> and <b>Excel</b>.<br>
I used <b>SQL Server Management Studio (SSMS)</b> to validate and cross-check the dataset with Excel to ensure data integrity.<br>
The analysis extracts <b>business KPIs</b> from raw sales data and visualizes them in an <b>interactive Excel dashboard</b>.
</p>

<img src="Excel-Dashboard-ss.png" alt="Excel Dashboard" width="700">

<hr>

<h2>🔑 Key Skills Demonstrated</h2>
<ul>
  <li><b>SQL Server (MSSQL)</b> → Querying, aggregations, and KPI calculation</li>
  <li><b>Excel</b> → PivotTables, slicers, KPI cards, and dashboard design</li>
  <li><b>Validation</b> → Used SQL Server Management Studio (SSMS) to cross-check Excel results and ensure data consistency</li>
  <li><b>Business Insight</b> → Identifying top products, sales trends, and performance drivers</li>
  <li><b>Reporting</b> → Automated dashboards for decision-making</li>
</ul>

<hr>

<h2>📊 Insights from the Analysis</h2>
<ul>
  <li><b>Total Revenue:</b> $817K+ generated</li>
  <li><b>Peak Ordering Times:</b> Friday & Saturday evenings, especially 12–1 PM and 5–8 PM</li>
  <li><b>Top Categories:</b> Classic pizzas and Large size pizzas contributed the most revenue</li>
  <li><b>Best Seller:</b> Classic Deluxe Pizza</li>
  <li><b>Lowest Seller:</b> Brie Carre Pizza (underperformed in both orders & revenue)</li>
</ul>

<hr>

<h2>📂 Files in this Repository</h2>
<ul>
  <li><code>Pizza Sales Project-Excel.xlsx</code> → Interactive Excel dashboard</li>
  <li><code>pizza_sales_queries.sql</code> → Full SQL queries used in the project</li>
  <li><code>Excel-Dashboard-ss.png</code> → Dashboard preview screenshot</li>
</ul>

<hr>

<h2>🛠️ SQL Queries Used</h2>

<b>1. Total Revenue</b>
<pre><code>SELECT SUM(total_price) AS Total_Revenue
FROM pizza_sales;
</code></pre>

<b>2. Average Order Value</b>
<pre><code>SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS Average_Order_Value
FROM pizza_sales;
</code></pre>

<b>3. Total Pizzas Sold</b>
<pre><code>SELECT SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales;
</code></pre>

<b>4. Total Number of Orders</b>
<pre><code>SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales;
</code></pre>

<b>5. Average Pizzas per Order</b>
<pre><code>SELECT CAST((SUM(quantity) * 1.0 / COUNT(DISTINCT order_id)) AS DECIMAL(10,2)) 
FROM pizza_sales;
</code></pre>

<b>6. Orders by Day of Week</b>
<pre><code>SELECT DATENAME(WEEKDAY, order_date) AS Order_day,
       COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY DATENAME(WEEKDAY, order_date);
</code></pre>

<b>7. Orders by Hour</b>
<pre><code>SELECT DATEPART(HOUR, order_time) AS order_hours,
       COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY DATEPART(HOUR, order_time)
ORDER BY DATEPART(HOUR, order_time);
</code></pre>

<b>8. Percentage of Sales by Pizza Category</b>
<pre><code>SELECT pizza_category, SUM(total_price) AS Total_Sales,
       SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales) AS PCT
FROM pizza_sales
GROUP BY pizza_category;
</code></pre>

<b>9. Percentage of Sales by Pizza Size (Quarter Wise)</b>
<pre><code>SELECT pizza_size,
       CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(SUM(total_price) * 100 / (SELECT SUM(total_price)
                                      FROM pizza_sales
                                      WHERE DATEPART(quarter, order_date)=1) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
WHERE DATEPART(quarter, order_date)=1
GROUP BY pizza_size
ORDER BY PCT DESC;
</code></pre>

<b>10. Pizzas Sold by Category</b>
<pre><code>SELECT pizza_category, SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_category;
</code></pre>

<b>11. Top 5 Best Sellers</b>
<pre><code>SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY SUM(quantity) DESC;
</code></pre>

<b>12. Bottom 5 Worst Sellers (Example: February)</b>
<pre><code>SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_name
ORDER BY SUM(quantity);
</code></pre>

<hr>

<h2>🚀 How to Reproduce</h2>
<ol>
  <li>Import the dataset into <b>Microsoft SQL Server</b> (MSSQL).</li>
  <li>Run queries in <code>pizza_sales_queries.sql</code> using <b>SQL Server Management Studio (SSMS)</b>.</li>
  <li>Export or connect results to Excel.</li>
  <li>Open <code>Pizza Sales Project-Excel.xlsx</code> and refresh data.</li>
  <li>Explore the dashboard with slicers and charts.</li>
</ol>

<hr>

<h2>📌 Recruiter-Focused Summary</h2>
<p>
This project shows how I used <b>MSSQL (SQL Server)</b> and <b>Excel</b> together to analyze pizza sales data.<br>
I validated Excel dashboard metrics using SQL Server Management Studio, ensuring accurate business insights.<br>
Key highlights include revenue analysis, sales trends, top products, and category breakdowns — all presented in a <b>clear, interactive Excel dashboard</b>.
</p>

<hr>

<h2>📬 Contact</h2>
<p>
<b>Sanjidul Alam Chowdhury</b><br>
📧 <a href="mailto:sanjidulshahin@gmail.com">sanjidulshahin@gmail.com</a>
</p>
