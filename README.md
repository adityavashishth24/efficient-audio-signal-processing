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
    └── original_benchmark.csv
```

## Run the reproducible benchmark

1. Open MATLAB and set the current folder to the repository root.
2. Run `run_benchmark` in the Command Window.
3. Inspect the median runtime, maximum absolute error relative to MATLAB's `conv`, and generated comparison plots.

The benchmark uses a deterministic synthetic audio-like signal and impulse response so that no external audio files are required. It performs seven timed runs per algorithm after warm-up and checks numerical agreement against MATLAB's built-in convolution function. This is a new portfolio extension prepared with AI assistance; it has not yet been executed in MATLAB. Its results must not be confused with the historical timings above.

## Limitations and future work

- Benchmark multiple input and filter lengths and investigate the effect of block size.
- Record hardware and MATLAB version alongside repeated timings.
- Verify the numerical error and reproduce the original experiment locally where the audio files are available.
- The current implementations are for real-valued column vectors, not general complex-valued or multichannel inputs.

## Academic provenance

The three convolution functions originate from the author's April 2026 DSP laboratory coursework, completed with AI assistance. The new benchmark and portfolio documentation were prepared with AI assistance. The original laboratory handout, report and audio assets are not redistributed here; publication permissions and personal understanding should be confirmed before making this repository public.
