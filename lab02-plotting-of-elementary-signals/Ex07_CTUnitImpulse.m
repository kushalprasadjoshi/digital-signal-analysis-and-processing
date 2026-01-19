% To plot CT unit impulse signal
hold on;
for t = -10:0.01:10
    if t < 0
        plot(t, 0, 'd');
    elseif t == 0
        plot(t, 1, 'd');
    else
        plot(t, 0, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('CT Unit Impulse');