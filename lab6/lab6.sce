// Exercise 3 - Amplitude and phase spectra of discrete-time signals
disp('Exercise 3');
w = linspace(-%pi, %pi, 1001);

// x1(n) = 0.1^n * u(n) => X1(w) = 1 / (1 - 0.1*exp(-%i*w))
X1 = 1 ./ (1 - 0.1*exp(-%i*w));
mag_X1 = abs(X1);
pha_X1 = atan(imag(X1), real(X1));

// x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
X2 = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);
mag_X2 = abs(X2);
x2_re = real(X2); x2_im = imag(X2);
x2_re(abs(x2_re) < 1e-12) = 0;
x2_im(abs(x2_im) < 1e-12) = 0;
pha_X2 = atan(x2_im, x2_re);

disp([mag_X1(501), mag_X1(1)], '|X1(0)| and |X1(-pi)| =');
disp([mag_X2(501), mag_X2(751), mag_X2(1001)], '|X2(0)|, |X2(pi/2)|, |X2(pi)| =');

clf();
subplot(2,2,1); plot(w, mag_X1);
title('|X1(w)| for x1(n) = 0.1^n u(n)'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(2,2,2); plot(w, pha_X1);
title('Phase of X1(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');
subplot(2,2,3); plot(w, mag_X2);
title('|X2(w)| for x2(n) = sum_{k=0}^3 delta(n-k)'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(2,2,4); plot(w, pha_X2);
title('Phase of X2(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');

// Exercise 4 - Frequency response of y(n) + 0.1*y(n-1) + 0.2*y(n-2) = x(n)
disp('Exercise 4');
H4 = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));
mag_H4 = abs(H4);
pha_H4 = atan(imag(H4), real(H4));

// Verify causal impulse response samples from the difference equation
h4_td = zeros(1, 12);
h4_td(1) = 1;
h4_td(2) = -0.1*h4_td(1);
for k = 3:12
    h4_td(k) = -0.1*h4_td(k-1) - 0.2*h4_td(k-2);
end
disp(h4_td(1:6), 'First 6 samples of h(n) (n = 0..5) =');
disp([mag_H4(501), mag_H4(1001), max(mag_H4)], '|H(0)|, |H(pi)|, max|H(w)| =');

clf();
subplot(2,1,1); plot(w, mag_H4);
title('Magnitude response |H(w)|'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(2,1,2); plot(w, pha_H4);
title('Phase response angle H(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');

// Exercise 5 - Output y(n) via Fourier transform: h(n)=delta(n)+delta(n-1), x(n)=0.5^n u(n)
disp('Exercise 5');
X5 = 1 ./ (1 - 0.5*exp(-%i*w));
H5 = 1 + exp(-%i*w);
Y5 = H5 .* X5;

mag_X5 = abs(X5); pha_X5 = atan(imag(X5), real(X5));
mag_H5 = abs(H5);
h5_re = real(H5); h5_im = imag(H5);
h5_re(abs(h5_re) < 1e-12) = 0; h5_im(abs(h5_im) < 1e-12) = 0;
pha_H5 = atan(h5_im, h5_re);

mag_Y5 = abs(Y5);
y5_re = real(Y5); y5_im = imag(Y5);
y5_re(abs(y5_re) < 1e-12) = 0; y5_im(abs(y5_im) < 1e-12) = 0;
pha_Y5 = atan(y5_im, y5_re);

// Time-domain verification on n = 0..10
n5 = 0:10;
x5_td = 0.5.^n5;
y5_td = 3*(0.5.^n5) - 2*bool2s(n5 == 0);
y5_conv = zeros(1, length(n5));
y5_conv(1) = x5_td(1);
for k = 2:length(n5)
    y5_conv(k) = x5_td(k) + x5_td(k-1);
end
disp(y5_td(1:6), 'y(n) for n = 0..5 =');
disp(max(abs(y5_td - y5_conv)), 'Max |y_analytical - y_conv| =');
disp([mag_Y5(501), mag_Y5(1001)], '|Y(0)| and |Y(pi)| =');

clf();
subplot(2,2,1); plot2d3(n5, y5_td);
title('Output y(n) = 3(0.5)^n u(n) - 2 delta(n)'); xlabel('n'); ylabel('Amplitude');
subplot(2,2,2); plot(w, [mag_X5; mag_H5]');
title('|X(w)| and |H(w)|'); xlabel('w (rad)'); ylabel('Magnitude');
legend('|X(w)|', '|H(w)|');
subplot(2,2,3); plot(w, mag_Y5);
title('Output amplitude spectrum |Y(w)|'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(2,2,4); plot(w, pha_Y5);
title('Output phase spectrum angle Y(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');
