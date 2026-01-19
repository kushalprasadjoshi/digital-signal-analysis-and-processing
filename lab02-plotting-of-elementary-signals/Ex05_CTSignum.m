% To plot CT Signum signal
hold on;
for t = -10:0.01:10
    if t < 0
        plot(t, -1, 'd');
    else
        plot(t, 1, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('CT Signum Signal');