# OTFS UAV ISAC Test Dataset

The `v1.1.0` release of this repository contains the 1,000 held-out test
cases used in:

**Deep-Unfolding-Aided Joint Precoding for OTFS-Enabled UAV Integrated
Sensing and Communication Systems**

## Dataset scope

The file `otfs1000.mat` is a test subset selected from a generated corpus of
10,000 simulated channel realizations. It does not contain the remaining 9,000
training cases.

Download the dataset from:

https://github.com/ws1647910964-eng/otfs-uav-isac-test-dataset/releases/download/v1.1.0/otfs1000.mat

The dataset is provided to support independent evaluation of the precoding
framework and verification of the reported test results.

## File description

| Item | Value |
| --- | --- |
| File | `otfs1000.mat` |
| MATLAB variable | `H_DD_Set` |
| Array dimensions | `192 x 192 x 1000` |
| MATLAB numeric class | `double` |
| Value type | complex |
| Number of test cases | 1,000 |
| File size | 99,898,682 bytes |
| SHA-256 | `AAE566C26465C299332FD7D51821AAA4202B40C1779135F4FF0A631AFD8658A3` |

The first two dimensions denote the complete equivalent OTFS delay-Doppler
MIMO channel matrix, including all `N_T = 4` transmit and `N_R = 4` receive
antennas. The third dimension is the test-case index.

## Simulation setting

The subset follows the setting reported in the manuscript:

- OTFS dimensions: `N = 6`, `M = 8`
- Transmit antennas: `N_T = 4`
- Receive antennas: `N_R = 4`
- Each `192 x 192` channel therefore corresponds to
  `N M N_T = N M N_R = 192`.
- Total transmit power in the paper: 30 dBm (1 W)
- Reference SNR for the reported baseline results: 10 dB
- Communication weighting used for the main trained model: `w_c = 0.5`

## Loading example

```python
import scipy.io

data = scipy.io.loadmat("otfs1000.mat")
H_DD_Set = data["H_DD_Set"]

assert H_DD_Set.shape == (192, 192, 1000)
assert H_DD_Set.dtype.kind == "c"
```

## Integrity check

PowerShell:

```powershell
Get-FileHash .\otfs1000.mat -Algorithm SHA256
```

The result must match:

```text
4D672968116A72675F281C1D73074AB7113B0AEC2F55A6610465755030BDE807
```

## Data availability

This repository provides the exact 1,000-case test subset. The training
realizations are not included in this repository. Any claim of complete
reproducibility should therefore also provide the data-generation code, random
seeds, and train-validation-test split protocol.

## License

The dataset is released under the Creative Commons Attribution 4.0
International License. See `LICENSE`.

## Citation

If you use this dataset, please cite the accompanying manuscript and this
dataset release. Citation metadata is provided in `CITATION.cff`.
