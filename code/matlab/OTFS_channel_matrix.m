function H = OTFS_channel_matrix(N, M, taps, delay_taps, ...
    Doppler_taps, chan_coef)
% Build the delay-Doppler-domain matrix of one OTFS multipath channel.

    NM = N * M;
    permutation = circshift(eye(NM), 1);
    H = complex(zeros(NM));

    for pathIdx = 1:taps
        Doppler = diag(exp(1i * 2 * pi / M * ...
            (0:NM-1) * Doppler_taps(pathIdx) / N));
        H = H + chan_coef(pathIdx) * ...
            permutation^delay_taps(pathIdx) * Doppler;
    end
end
