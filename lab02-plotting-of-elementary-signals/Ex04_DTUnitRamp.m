% To plot DT unit ramp signal
hold on;
for t = -10:1:10
    if t < 0
        stem(t, 0, 'd');
    else
        stem(t, t, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('Discrete Time Unit Ramp Signal');