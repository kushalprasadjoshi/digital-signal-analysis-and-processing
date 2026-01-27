fprintf('=== CHECK YOUR PASSWORD ===\n');
user_password = input('Enter a password to check: ', 's');
[strength, score] = checkpasswordstrength(user_password);
fprintf('\nPassword Analysis: \n');
fprintf('Length: %d characters\n', length(user_password));
fprintf('Strength: %s\n', strength);
fprintf('Score: %d/5 \n', score);