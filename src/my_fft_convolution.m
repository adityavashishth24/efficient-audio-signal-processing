function output_signal = my_fft_convolution(input_signal, impulse_response)

N = length(input_signal);
K = length(impulse_response);

P = 2^nextpow2(N + K - 1);

x_padded = zeros(P,1);
h_padded = zeros(P,1);

x_padded(1:N) = input_signal;
h_padded(1:K) = impulse_response;

Fx = fft(x_padded);
Fh = fft(h_padded);

Fy = Fx .* Fh;

y = real(ifft(Fy));

output_signal = y(1:N+K-1);

end
