function [ strength, score ] = checkpasswordstrength( password )
% Summary of this function goes here
% Detailed explanation goes here
score = 0;
if length(password) >= 8
    score = score + 1;
end

if any(isstrprop(password, 'upper'))
    score = score + 1;
end

if any(isstrprop(password, 'lower'))
    score = score + 1;
end

if any(isstrprop(password, 'digit'))
    score = score + 1;
end

special_chars = '!@#$%^&*()_+=[]{}|;:",.<>?/';
if any(ismember(password, special_chars))
    score = score + 1;
end

% To determine strength
switch score
    case 0
        strength = 'Invalid';
    case 1
        strength = 'Very Weak';
    case 2
        strength = 'Weak';
    case 3
        strength = 'Medium';
    case 4
        strength = 'Strong';
    case 5
        strength = 'Very Strong';
    otherwise
        strength = 'Unknown';
end
        
end

