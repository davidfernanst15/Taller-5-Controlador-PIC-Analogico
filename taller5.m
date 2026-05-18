R = 5;
L = 0.1;
Cap = 220e-6;

num= 1/ (L*Cap);
den = [1 R/L 1/(L*Cap)];

Gs = tf(num,den)

step(Gs)


kp=8.550708849654760;
ki=637.3347176513480;
kd= 0.020057248667004;



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
R6 = 10e3;      % 10k ohms
C2 = 1e-6;      % 1uF 
C1_fixed = 1e-6; % 1uF 

% --- 3. Cálculo de Componentes Variables ---

% Acción Proporcional: R10 = Kp * R6
R10 = kp * R6;

% Acción Integral: R11 = 1 / (Ki * C2)
if ki > 0
    R11 = 1 / (ki * C2);
else
    R11 = Inf; 
end

% Acción Derivativa: R7 = Kd / C1
if kd > 0
    R7 = kd / C1_fixed;
else
    R7 = 0; 
end

% --- 4. Visualización de Resultados ---
fprintf('--- Valores para LTSpice ---\n');
fprintf('Resistencia R10 (Proporcional): %.2f Ohm\n', R10);
fprintf('Resistencia R11 (Integral):     %.2f Ohm\n', R11);
fprintf('Resistencia R7  (Derivativa):   %.2f Ohm\n', R7);
fprintf('Capacitor C1    (Fijo):         %.2e F\n', C1_fixed);
fprintf('----------------------------\n');