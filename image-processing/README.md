# Grayscale digital image processing

This project refactors the supplied exercises on contrast, histogram equalization and inversion.

| Method | Calculation |
| --- | --- |
| Contrast stretch | Map the original minimum and maximum to 0 and 255 |
| Histogram equalization | Map each gray level i to round(255 × CDF(i)) |
| Inversion | 255 − i |

The new `process_grayscale(img)` accepts a nonempty 2D uint8 array, casts to double before indexing and arithmetic, and protects contrast stretching against division by zero. The CDF mapping preserves the approach in the supplied script; it is not intended to produce identical results to MATLAB's toolbox-specific histeq output.

`demo_image_processing(true)` creates its own test pattern. No test photograph or Image Processing Toolbox is needed.

![Independent reference](../docs/image-reference.png)

The archived legacy exercises refer to MATLAB's pout.tif sample and use toolbox routines; the first also contains an invalid figure assignment. They are retained for historical context only. Use the new base-MATLAB functions for the documented demos.
