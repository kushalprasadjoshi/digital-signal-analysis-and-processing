% To plot DT Sine Signal
hold on;
for t = -10:0.25:10
    stem(t, sin(t), 'd');
end

grid on;
xlabel('time');
ylabel('amplitude');
title('DT Sine Signal');