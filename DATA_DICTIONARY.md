# Data Dictionary

## `otfs1000.mat`

| Field | Description |
| --- | --- |
| Top-level format | MATLAB 5.0 MAT-file |
| Variable name | `H_DD_Set` |
| Shape | `(192, 192, 1000)` |
| Element type | Complex double |
| Index 1 | OTFS equivalent receive dimension |
| Index 2 | OTFS equivalent transmit dimension |
| Index 3 | Held-out test-case index |
| Number of cases | 1,000 |

The channel matrices correspond to `N = 6` OTFS symbols, `M = 8`
subcarriers, `N_T = 4` transmit antennas, and `N_R = 4` receive antennas.
Consequently, each equivalent channel matrix has dimension
`N M N_R x N M N_T = 192 x 192`.

The test subset does not include the training data, validation data,
self-interference realizations, precoding matrices, or model checkpoints.
The complete generator is available under `code/matlab`.
