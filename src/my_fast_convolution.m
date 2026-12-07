function output_signal = my_fast_convolution(input_signal, impulse_response)

N = length(input_signal);
K = length(impulse_response);

output_signal = zeros(N+K-1,1);

L = K;          % block size
P = 2*K;        % FFT size

h_padded = [impulse_response; zeros(K,1)];
H = fft(h_padded, P);

start = 1;

while start <= N

    stop = min(start+L-1, N);
    block = input_signal(start:stop);

    block_padded = [block; zeros(K,1)];

    X_block = fft(block_padded, P);

    Y_block = X_block .* H;

    y_block = real(ifft(Y_block));

    out_start = start;
    out_end = min(start + P - 1, N + K - 1);

    output_signal(out_start:out_end) = ...
        output_signal(out_start:out_end) + y_block(1:(out_end - out_start + 1));

    start = start + L;
end

end
