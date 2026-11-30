function [a,ap] = steering_vector(theta, N)
% theta = 90;
% N = 4;
    % 生成ULA的导向向量
    for i = 1:N 
    theta_rad = deg2rad(theta);
    a1(i) = (1/sqrt(N)) * exp(-1j * pi * (i-1) * sin(theta_rad));
    %b(i)=(-1j*pi*(i-1)*cos(theta_rad));
    ap1(i) = (1/sqrt(N)) * exp(-1j * pi * (i-1)* sin(theta_rad))*(-1j*pi*(i-1)*cos(theta_rad));
    end
a = a1.';
ap = ap1.';
end
%a(theta)