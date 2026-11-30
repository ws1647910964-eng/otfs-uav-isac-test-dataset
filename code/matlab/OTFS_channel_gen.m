function [taps, delay_taps, Doppler_taps, chan_coef] = ...
    OTFS_channel_gen(N, M)
% Generate the path parameters of one OTFS multipath realization.

    if N <= 0 || M <= 0
        error('N and M must be positive integers.');
    end

    taps = 4;
    delay_taps = [0, 1, 2, 3];
    Doppler_taps = [0, 1, 2, 3];

    % Equal average power for the four complex Gaussian path coefficients.
    chan_coef = sqrt(1/2) * ...
        (randn(1, taps) + 1i * randn(1, taps));
end
