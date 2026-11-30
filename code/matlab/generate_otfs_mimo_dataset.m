function generate_otfs_mimo_dataset(outputFile, seed)
% Generate independent 4 x 4 OTFS MIMO channel realizations.
%
% Usage:
%   generate_otfs_mimo_dataset('otfs1000.mat', 1)

    if nargin < 1
        outputFile = 'otfs1000.mat';
    end
    if nargin < 2
        seed = 1;
    end

    rng(seed, 'twister');

    %% System parameters
    NT = 4;
    NR = 4;
    K = 2;
    theta_t = 10;
    N = 6;
    M = 8;
    MN = N * M;
    numRealizations = 1000;

    [a_t, ap_t] = steering_vector(theta_t, NT);
    [a_r, ap_r] = steering_vector(theta_t, NR);

    % Retained as metadata for the sensing array model.
    a_theta_a = kron(a_r * a_t.', eye(MN));
    A_theta = kron(eye(MN), (a_r * ap_t.' + ap_r * a_t.'));

    FN = fft(eye(N));
    IM = eye(M);

    %% Generate independent communication-channel realizations
    H_DD_Set = complex(zeros(MN*NR, MN*NT, numRealizations));
    channelCoefficients = cell(numRealizations, NR, NT);

    for realizationIdx = 1:numRealizations
        for rxIdx = 1:NR
            for txIdx = 1:NT
                [taps, delay_taps, Doppler_taps, chan_coef] = ...
                    OTFS_channel_gen(N, M);

                h = OTFS_channel_matrix(N, M, taps, delay_taps, ...
                    Doppler_taps, chan_coef);
                H_DD = kron(FN, IM) * h * kron(FN', IM);

                rowRange = (rxIdx-1)*MN + (1:MN);
                colRange = (txIdx-1)*MN + (1:MN);
                H_DD_Set(rowRange, colRange, realizationIdx) = H_DD;
                channelCoefficients{realizationIdx, rxIdx, txIdx} = ...
                    chan_coef;
            end
        end
    end

    assert(isequal(size(H_DD_Set), [MN*NR, MN*NT, numRealizations]), ...
        'Unexpected dataset dimensions.');

    save(outputFile, 'H_DD_Set', 'channelCoefficients', ...
        'NT', 'NR', 'K', 'N', 'M', 'theta_t', 'seed', ...
        'numRealizations', 'a_theta_a', 'A_theta', '-v7');
end
