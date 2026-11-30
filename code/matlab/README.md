# OTFS MIMO Dataset Generation Code

This directory contains the MATLAB code used to generate independent
OTFS delay-Doppler channel realizations for the 4 x 4 MIMO setting.

## Files

- `generate_otfs_mimo_dataset.m`: generates the channel dataset and saves
  `H_DD_Set`;
- `OTFS_channel_gen.m`: generates four multipath delay and Doppler indices
  together with their complex coefficients;
- `OTFS_channel_matrix.m`: constructs the delay-Doppler representation of
  one multipath channel;
- `steering_vector.m`: constructs the uniform linear array steering vector
  and its angular derivative.

## Requirements

- MATLAB
- No additional toolbox is required by these files.

## Generation

Run from this directory:

```matlab
generate_otfs_mimo_dataset('otfs1000.mat', 1)
```

The output contains:

```text
H_DD_Set: 192 x 192 x 1000
```

The third dimension indexes independent channel realizations. The first two
dimensions contain all `N_R = 4` receive-antenna and `N_T = 4` transmit-antenna
blocks for `N = 6` OTFS symbols and `M = 8` subcarriers.

The generator uses `rng(1, 'twister')`, so the ordering and values of the
realizations are reproducible when the same MATLAB random-number generator
version is used.

## Reproducibility note

The saved file also includes the path coefficients, simulation dimensions,
steering-vector matrices, transmit angle, random seed, and number of
realizations.
