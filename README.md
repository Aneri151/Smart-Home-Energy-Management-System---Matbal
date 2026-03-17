# Smart Home Energy Management System
This project implements a **Smart Home Energy Management System (SHEMS)** using Matlab to optimize domestic energy consumption.By applying **Linear Algebra** and linear programming techniques, the system develops an appliance schedule that maximizes the use of renewable energy while minimizing electricity expenses[cite: 9, 11].

## 📄 Project Documentation
You can find the full project details and mathematical derivations here:
[**Download Report.pdf**](./Report.pdf)

---

## 🎯 Objectives
* **Cost Reduction**: Decrease electricity bills by managing power supply distribution.
* *Sustainability**: Reduce grid dependence by prioritizing renewable sources like solar power.
* **Peak Shifting**: Move power consumption to off-peak hours to optimize appliance utilization.

---

## 🛠️ Technical Features
The system uses optimization variables to determine the most efficient schedule for six household appliances (AC, Refrigerator, Washing Machine, TV, Water Heater, and Fan).

### Optimization Model
The core of the system is a cost-minimization formula]:
$$Z=\sum_{t=1}^{24}[\sum_{i=1}^{n}((1-renewable_{availability,t}) \times power\_usage_{i,t} \times x_{i,t})] \times cost\_per\_unit$$
* **$Z$**: Minimized Total Cost.
**$x_{i,t}$**: Binary optimization variable (0 or 1) representing whether an appliance is running.
* **Renewable Data**: Models solar generation peaking between 5 AM and 6 PM.

---

## 💻 Matlab Implementation
The project follows a five-step execution flow:
1.  **Matrix Creation**: Defining appliance consumption and solar availability matrices.
2.  **Initial Calculation**: Calculating energy usage without optimization for baseline comparison.
3.  **Optimization Setup**: Using `optimvar` and `optimproblem` to define the objective and constraints.
4.  **Solver Execution**: Using the `solve()` function to find the optimal schedule.
5.  **Visualization**: Plotting bar graphs to compare energy consumption "Before" and "After" optimization.

---

## 📊 Results
* [cite_start]**Baseline Cost**: INR 230.10.
* [cite_start]**Optimized Cost**: The system successfully reduces costs by aligning usage with high solar availability periods.
* **Efficiency**: The optimized schedule effectively shifts the heaviest loads to peak solar generation hours (roughly hour 10 to 15).

