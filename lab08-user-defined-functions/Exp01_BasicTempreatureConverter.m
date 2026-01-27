user_temp = input('\n Enter tempreature: ');
unit = input('Is this in (C)elsius or (F)ahrenheit? ', 's');

if upper(unit) == 'C'
    converted = celsiustofah(user_temp);
    fprintf('\nResult: %.1fC = %.1fF\n', user_temp, converted);
elseif upper(unit) == 'F'
    converted = fahtocelsius(user_temp);
    fprintf('\nResult: %.1fF = %.1fC\n', user_temp, converted);
else
    fprintf('Invalid unit entered!\n');
end

    
        