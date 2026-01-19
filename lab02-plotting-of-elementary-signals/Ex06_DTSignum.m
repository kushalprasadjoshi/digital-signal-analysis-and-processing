% To plot DT Signum signal
hold on;
for t = -10:1:10
    if t < 0
        stem(t, -1, 'd');
    elseif t == 0
            continue
    
    else
        stem(t, 1, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('DT Signum');