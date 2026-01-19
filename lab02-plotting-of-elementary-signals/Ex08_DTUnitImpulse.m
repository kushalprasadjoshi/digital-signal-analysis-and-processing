% To plot DT unit impulse signal
hold on;
for t = -10:1:10
    if t < 0
        stem(t, 0, 'd');
    elseif t == 0
        stem(t, 1, 'd');
    
    else
        stem(t, 0, 'd');
    end
end

grid on;
xlabel('time');
ylabel('amplitude');
title('DT Unit Impulse');