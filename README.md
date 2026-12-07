# Efficient Audio Signal Processing

A coursework-based MATLAB project comparing three linear convolution methods for digital audio filtering, with an emphasis on computational efficiency and numerical agreement.

**Course:** Digital Signal Processing Laboratory, IIIT Guwahati  
**Original experiment:** 16 April 2026

## Objective

Apply an impulse response to an audio signal and investigate how different convolution algorithms affect execution time while computing the same linear convolution.

## Methods

| Method | Implementation |
| --- | --- |
| Direct convolution | Sliding dot product with zero padding |
| FFT-based convolution | Zero-pad to the next power of two, multiply spectra, and apply the inverse FFT |
| Overlap-and-add (OLA) | Process blocks of length K, use an FFT length of 2K, and sum overlapping output blocks, where K is the impulse-response length |

The expected linear convolution output has length N + K - 1 for an input of length N and an impulse response of length K. The original functions are designed for real-valued column vectors.

## Historical results

The original laboratory script filtered `trumpet.wav` using `telephoneIR.wav` and recorded one timing measurement per method. The values below were transcribed from the saved MATLAB command-window output.

| Method | Runtime (ms) | Speedup relative to direct |
| --- | ---: | ---: |
| Direct | 68.2 | 1.00x |
| FFT-based | 26.4 | 2.58x |
| Overlap-and-add | 20.0 | 3.41x |

Overlap-and-add reduced runtime by approximately 70.7% relative to direct convolution in that particular test. These are historical measurements, not a general performance guarantee. Hardware, MATLAB version, signal length, impulse-response length and FFT block size affect runtime. The original test did not include repeated timing trials or a numerical error table.

## Reproduced MATLAB benchmark (December 2026)

The author ran the portfolio benchmark locally in MATLAB and uploaded the resulting CSV and figures. The test uses a deterministic synthetic audio-like input of 16,000 samples at 16 kHz and a 256-sample impulse response, with seven timed repetitions after warm-up per method.

| Method | Median runtime (ms) | Maximum absolute error vs. MATLAB conv | Speedup vs. direct |
| --- | ---: | ---: | ---: |
| Direct | 2.9075 | 1.3878e-16 | 1.00x |
| FFT-based | 0.4905 | 1.3878e-16 | 5.93x |
| Overlap-and-add | 0.5394 | 1.9429e-16 | 5.39x |

FFT-based convolution reduced median runtime by 83.13%, while overlap-and-add reduced it by 81.45%, relative to direct convolution. All three methods satisfied the benchmark's numerical agreement assertion. These values are from the uploaded CSV, not the earlier historical audio experiment or a separate console run. They describe one input/filter configuration and one local MATLAB environment; hardware and MATLAB release were not recorded.

![Locally generated waveform and runtime comparison](results/benchmark_comparison.png)

In contrast to the historical experiment, the FFT method was fastest in this synthetic test. Relative performance depends on signal and filter length, block size, and execution environment; the two benchmarks use different input data and timing procedures and are not a controlled comparison across those factors.

**Artifacts:** [Measured results (CSV)](results/benchmark_results.csv) · [Editable MATLAB figure](results/benchmark_comparison.fig) · [Historical timings](results/original_benchmark.csv).

## Repository structure

```text
.
├── README.md
├── run_benchmark.m
├── src/
│   ├── my_direct_convolution.m
│   ├── my_fft_convolution.m
│   └── my_fast_convolution.m
└── results/
    ├── original_benchmark.csv
    ├── benchmark_results.csv
    ├── benchmark_comparison.png
    └── benchmark_comparison.fig
```

## Run the reproducible benchmark

1. Open MATLAB and set the current folder to the repository root.
2. Run `run_benchmark` in the Command Window.
3. Inspect the median runtime, maximum absolute error relative to MATLAB's `conv`, and generated comparison plots.

The benchmark uses a deterministic synthetic audio-like signal and impulse response so that no external audio files are required. It performs seven timed runs per algorithm after warm-up and checks numerical agreement against MATLAB's built-in convolution function. This portfolio extension was prepared with AI assistance and subsequently executed locally by the author. The measured results and plots are included above. To save a new run's artifacts from the same MATLAB workspace, use:

```matlab
T = table(names(:), 1000*med(:), errors(:), ...
    'VariableNames', {'Method','Median_Runtime_ms','Max_Absolute_Error'});
writetable(T, 'results/benchmark_results.csv');
saveas(gcf, 'results/benchmark_comparison.png');
saveas(gcf, 'results/benchmark_comparison.fig');
```

These commands overwrite the saved artifacts locally. Keep the CSV and figure from the same execution.

## Limitations and future work

- Benchmark multiple input and filter lengths and investigate the effect of block size.
- Record hardware and MATLAB version alongside repeated timings.
- Expand numerical validation to multiple signal and filter lengths and reproduce the original audio experiment locally where those files are available.
- The current implementations are for real-valued column vectors, not general complex-valued or multichannel inputs.

## Academic provenance

The three convolution functions originate from the author's April 2026 DSP laboratory coursework, completed with AI assistance. The new benchmark and portfolio documentation were prepared with AI assistance; the author executed the benchmark locally and exported the measured results. The original laboratory handout, report and audio assets are not redistributed here; publication permissions and personal understanding should be confirmed before making this repository public.
