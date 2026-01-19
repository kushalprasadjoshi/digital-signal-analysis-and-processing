% To plot DT unit step signal
hold on;
for t = -10:10
    if t < 0
        stem(t, 0, 'd');
    else
        stem(t, 1, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('Discrete Time Unit Step');