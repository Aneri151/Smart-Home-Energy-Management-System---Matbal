% Step 1: Defining appliances, matrices, and parameters
appliances = {'AC', 'Refrigerator', 'Washing Machine', 'TV', 'Water Heater', 'Fan'};
power_consumption_per_hour = [2.5, 0.5, 1.5, 0.3, 3, 0.1]; % in kWh per hour
usage_hours_per_day = [5, 24, 2, 3, 2, 10]; 
hours = 24; 
num_appliances = length(appliances);
cost_per_unit = 6.5;  % Cost per kWh in INR
% step 2
% Calculate and genrate power usage by each appliance in 24 hours
% The utilization of each appliance is distributed evenly throughout the hours of the day.
power_usage = zeros(num_appliances, hours);
for i = 1:num_appliances
    % Distribute the appliance's power consumption across its usage hours
    active_hours = usage_hours_per_day(i);
    hourly_usage = power_consumption_per_hour(i) * active_hours / hours;
    power_usage(i, :) = repmat(hourly_usage, 1, hours);
end
%step 3
% Calculate initial daily consumption without optimization
daily_consumption = power_consumption_per_hour .* usage_hours_per_day;
total_consumption = sum(power_usage, 1);
initial_cost = sum(total_consumption) * cost_per_unit;

% Renewable energy availability data (24-hour data)
renewable_availability = [0, 0, 0, 0, 0.5, 1.5, 2.5, 3.5, 4.5, 5.5, 5.5, 5.5, ...
                          5.5, 5.5, 5, 4, 3, 1.5, 0.5, 0, 0, 0, 0, 0];
% Step 4
% Defining optimization variables
x = optimvar('x', num_appliances, hours, 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1);

% define Objective function
objective = sum(sum((1 - renewable_availability_expanded) .* (power_usage .* x))) * cost_per_unit;

% defining Constraints: Each appliance should only run within its daily usage limits
consumption_limit = usage_hours_per_day'; 
constraints = sum(x, 2) <= consumption_limit;

% Set up the optimization problem
problem = optimproblem('Objective', objective, 'Constraints', constraints);

% Solve the optimization problem
sol = solve(problem);

% Round the optimized schedule to binary (0 or 1)
optimized_schedule = round(sol.x);

% Calculate the optimized total cost
optimized_consumption = sum(optimized_schedule .* power_usage, 1);
optimized_cost = sum((1 - renewable_availability) .* optimized_consumption) * cost_per_unit;

% Display the results
fprintf('Total cost before optimization: INR %.2f\n', initial_cost);
fprintf('Total cost after optimization: INR %.2f\n', optimized_cost);

% Step 5 Plotting the results

figure;

% Plot Total Energy Consumption (Before Optimization)
subplot(2,1,1);
bar(total_consumption);
title('Total Energy Consumption (Before Optimization)');
xlabel('Hour');
ylabel('kWh');
grid on;

% Plot Total Energy Consumption (After Optimization)
subplot(2,1,2);
bar(optimized_consumption);
title('Total Energy Consumption (After Optimization)');
xlabel('Hour');
ylabel('kWh');
grid on;
