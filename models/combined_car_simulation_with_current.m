
% Combined Simulation: Regenerative Charging + Capacitor Discharge
% Now includes: Capacitor Voltage, Motor Current, Angular Velocity, and Car Position

% Radius of wheel is 30.5mm

% Common Parameters
C = 0.000470; R = 1; ke = 0.05; kt = 0.05;
J = 0.00296; b = 0.001; m = 1.0; r = 0.05; n = 5;

% Initial Conditions (Regenerative Phase)
Vc0 = 0;
v_push = 1.0;
omega0 = (n / r) * v_push;
x0 = 0;
x_init_regen = [Vc0; omega0; x0];

% Time settings
t_switch = 2.5;
t_total = 5;
dt = 0.01;

% Phase 1: Regenerative Charging
function dxdt = regen_dynamics(t, x)
    C = 0.00047; R = 1; ke = 0.05; kt = 0.05;
    J = 0.00296; b = 0.001; m = 1.0; r = 0.05; n = 5;

    dxdt = zeros(3,1);
    i = (ke * x(2) - x(1)) / R;
    dxdt(1) = i / C;
    dxdt(2) = (-kt * i - b * x(2)) / (J + (m * r^2) / (n^2));
    dxdt(3) = (r / n) * x(2);
end

[t1, x1] = ode45(@regen_dynamics, 0:dt:t_switch, x_init_regen);

% Compute current during regen
i1 = (ke * x1(:,2) - x1(:,1)) / R;

% Extract final state from regen
Vc_regen = x1(end,1);
x_init_discharge = [Vc_regen; 0; 0; x1(end,3)];  % [Vc; i; omega; x]

% Phase 2: Capacitor Discharge
function dxdt = discharge_dynamics(t, x)
    C = 0.000470; L = 0.1; R = 1; ke = 0.05; kt = 0.05;
    J = 0.00296; b = 0.001; m = 1.0; r = 0.05; n = 5;

    dxdt = zeros(4,1);
    dxdt(1) = -(1/C) * x(2);
    dxdt(2) = (1/L) * (x(1) - R * x(2) - ke * x(3));
    dxdt(3) = (1/(J + (m * r^2) / (n^2))) * (kt * x(2) - b * x(3));
    dxdt(4) = (r / n) * x(3);
end

[t2, x2] = ode45(@discharge_dynamics, t_switch:dt:t_total, x_init_discharge);

% Extract values
Vc = [x1(:,1); x2(:,1)];
i = [i1; x2(:,2)];
omega = [x1(:,2); x2(:,3)];
xpos = [x1(:,3); x2(:,4)];
t = [t1; t2];

% Plot results
figure;
subplot(4,1,1); plot(t, Vc); title('Capacitor Voltage (Vc)'); xlabel('Time (s)'); ylabel('Volts');
