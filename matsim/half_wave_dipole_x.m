function F = half_wave_dipole_x(theta_0, phi_0)
% theta_0 从 +z 轴起算,phi_0 从 +x 轴起算,单位均为 rad。
% alpha 为观察方向与振子轴 +x 的夹角,cos(alpha)=sin(theta_0)*cos(phi_0)。
% F = cos((pi/2)*cos(alpha))/sin(alpha),沿 ±x 轴的极限为 0。
cos_alpha = min(max(sin(theta_0) .* cos(phi_0), -1), 1);
sin_alpha = sqrt(max(0, 1 - cos_alpha.^2));
F = zeros(size(cos_alpha));
non_axial = sin_alpha > 1e-12;
F(non_axial) = cos((pi/2) * cos_alpha(non_axial)) ./ sin_alpha(non_axial);
end
