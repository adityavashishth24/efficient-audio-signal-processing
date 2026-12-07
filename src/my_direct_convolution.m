function output_signal = my_direct_convolution(input_signal, impulse_response)

N = length(input_signal);
K = length(impulse_response);

output_signal = zeros(N+K-1, 1);

xp = [zeros(K-1,1); input_signal; zeros(K-1,1)];

for i = 1:N+K-1
    output_signal(i) = xp(i+K-1:-1:i)' * impulse_response;
end

end
