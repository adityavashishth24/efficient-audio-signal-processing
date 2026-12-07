% Portfolio extension: reproducible benchmark and numerical validation.
% Original algorithm functions are preserved from the April 2026 DSP lab.
% Uses synthetic real-valued signals, not the original lab audio.
clear; clc; close all;
root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'src'));

fs = 16000;
t = (0:fs-1)' / fs;
x = (sin(2*pi*440*t) + 0.4*sin(2*pi*880*t)) .* exp(-2*t);
k = (0:255)';
h = exp(-k/40) .* cos(2*pi*1000*k/fs);
h = h / sum(abs(h));

methods = {@my_direct_convolution, @my_fft_convolution, @my_fast_convolution};
names = {'Direct', 'FFT', 'Overlap-add'};
reference = conv(x,h);
repeats = 7;
times = zeros(repeats,3);
errors = zeros(1,3);
outputs = cell(1,3);
for j = 1:3
    f = methods{j};
    outputs{j} = f(x,h); % warm-up
    errors(j) = max(abs(outputs{j} - reference));
    assert(errors(j) <= 1e-10 * max(1,max(abs(reference))), ...
        'Convolution differs from reference');
    for r = 1:repeats
        tic;
        y = f(x,h);
        times(r,j) = toc;
    end
end
med = median(times,1);
fprintf('Method           Median ms    Max absolute error\n');
for j = 1:3
    fprintf('%-15s %10.3f %20.3g\n', names{j}, 1000*med(j), errors(j));
end
fprintf('Overlap-add speedup vs direct: %.3fx\n', med(1)/med(3));

figure('Name','Convolution benchmark');
subplot(2,1,1);
plot((0:length(reference)-1)/fs, reference, 'k');
hold on;
plot((0:length(reference)-1)/fs, outputs{3}, '--');
xlabel('Time (s)'); ylabel('Amplitude'); legend('MATLAB conv','Overlap-add');
title('Reference and block-based convolution'); grid on;
subplot(2,1,2);
bar(1000*med);
set(gca,'XTick',1:3,'XTickLabel',names);
ylabel('Median runtime (ms)'); title('Seven timed runs per method'); grid on;
