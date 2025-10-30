% MATLAB script to calculate the sum of a series
% The series used here is the sum of squares from 1 to n

n = 10;  % Define the number of terms
sum_series = 0;  % Initialize the sum

% Loop to calculate the sum of squares
for i = 1:n
    sum_series = sum_series + i^2;
end

% Display the result
fprintf('The sum of the series is: %d\n', sum_series);

% Save the result to a file with a random name
random_filename = ['result_' num2str(randi(10000)) '.txt'];
fid = fopen(random_filename, 'w');
fprintf(fid, 'The sum of the series is: %d\n', sum_series);
fclose(fid);

fprintf('Result saved to file: %s\n', random_filename);