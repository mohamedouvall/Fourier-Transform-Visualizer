# Fourier Transform Visualizer

Explore how a waveform’s shape changes its frequency spectrum. This MATLAB GUI plots one second of a signal alongside its one-sided amplitude spectrum and phase spectrum.

![The running GUI displays a square wave and peaks at its odd harmonics](gui-screenshot.png)

The example uses a 10 Hz square wave with amplitude 3 and a 45° phase shift. The amplitude plot shows peaks at 10, 30, 50, 70, and 90 Hz.

## Open the saved GUI

[Download the project ZIP](https://github.com/mohamedouvall/Fourier-Transform-Visualizer/archive/refs/heads/main.zip), extract it, and select the extracted folder as your current folder in MATLAB. To open the [saved figure](FourierTransformVisualizer.fig) with the example plots already displayed, run

```matlab
openfig('FourierTransformVisualizer.fig')
```

## Plot your own signal

Run the [GUI source](FourierTransformVisualizer.m) from the same folder.

```matlab
FourierTransformVisualizer
```

Choose a square, triangle, or ramp wave, or a full-wave or half-wave rectified sine or cosine. Set the frequency in hertz, amplitude, and phase in degrees, then select **Plot**. The GUI samples at 1,000 Hz, accepts frequencies from 0 up to but excluding 500 Hz, and displays the spectra from 0 to 100 Hz.

## Requirements

Developed with MATLAB R2024b. The square, triangle, and ramp waveforms use Signal Processing Toolbox.

## Author

Mohamedou M. Vall
