# Lab 6 — Signals and Systems in the Frequency Domain

Exercises 1–2 are derived analytically in the report. `lab6.sce` implements Exercises 3–5 and `additional.sce` covers Additional Chapter 4 Problems.

## `lab6.sce`

```scilab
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
```

## `additional.sce`

```scilab
// Problem 4.1 - Full-wave rectified sinusoid (normalized A = 1, tau = 1)
disp('Problem 4.1');
A41 = 1; tau41 = 1;
k41 = -6:6;
ck41 = (2*A41) ./ (%pi * (1 - 4*(k41.^2)));
psd41 = abs(ck41).^2;
k41_big = -500:500;
P41_sum = sum(((2*A41) ./ (%pi * (1 - 4*(k41_big.^2)))).^2);
disp(psd41(5:9), 'Normalized |c_k|^2/A^2 for k = -2..2:');
disp([P41_sum, A41^2/2], 'Parseval check [sum|ck|^2 (|k|<=500), Px=A^2/2] =');

clf();
plot2d3(k41, psd41);
title('Problem 4.1(c): Power spectral density |c_k|^2 / A^2');
xlabel('Harmonic index k'); ylabel('|c_k|^2 / A^2');

// Problem 4.2 - Exponential signals (A = 2, a = 4)
disp('Problem 4.2');
A42 = 2; a42 = 4;
F42 = linspace(-10, 10, 1001);
Xa42a = A42 ./ (a42 + %i*2*%pi*F42);
mag42a = abs(Xa42a);
pha42a = atan(imag(Xa42a), real(Xa42a));

Xa42b = (2*a42*A42) ./ (a42^2 + (2*%pi*F42).^2);
mag42b = abs(Xa42b);
pha42b = zeros(F42);

disp([mag42a(501), mag42b(501)], '|Xa(0)| for (a) and (b) =');

clf();
subplot(2,2,1); plot(F42, mag42a);
title('4.2(a): |Xa(F)|, A=2, a=4'); xlabel('F (Hz)'); ylabel('Magnitude');
subplot(2,2,2); plot(F42, pha42a);
title('4.2(a): Phase of Xa(F)'); xlabel('F (Hz)'); ylabel('Phase (rad)');
subplot(2,2,3); plot(F42, mag42b);
title('4.2(b): |Xa(F)|, A=2, a=4'); xlabel('F (Hz)'); ylabel('Magnitude');
subplot(2,2,4); plot(F42, pha42b);
title('4.2(b): Phase of Xa(F) = 0'); xlabel('F (Hz)'); ylabel('Phase (rad)');

// Problem 4.3 - Triangular pulse (normalized tau = 1)
disp('Problem 4.3');
tau43 = 1;
t43 = linspace(-2, 2, 401);
F43 = linspace(-4, 4, 1001);
xt43 = (1 - abs(t43)/tau43) .* bool2s(abs(t43) <= tau43);

Xa43 = tau43 * ones(F43);
nz43 = find(F43 <> 0);
Xa43(nz43) = tau43 * (sin(%pi*F43(nz43)*tau43) ./ (%pi*F43(nz43)*tau43)).^2;
mag43 = abs(Xa43);
pha43 = zeros(F43);

// Part (c) check for Tp = 3
Tp43 = 3;
k43 = -6:6;
t43_p = linspace(-Tp43/2, Tp43/2, 6001);
xt43_p = (1 - abs(t43_p)/tau43) .* bool2s(abs(t43_p) <= tau43);
ck43_num = zeros(k43);
ck43_ana = zeros(k43);
for idx = 1:length(k43)
    k = k43(idx);
    ck43_num(idx) = real(inttrap(t43_p, xt43_p .* exp(-%i*2*%pi*k*t43_p/Tp43))) / Tp43;
    if k == 0 then
        ck43_ana(idx) = tau43 / Tp43;
    else
        ck43_ana(idx) = (tau43 / Tp43) * (sin(%pi*k*tau43/Tp43) / (%pi*k*tau43/Tp43))^2;
    end
end
disp(max(abs(ck43_num - ck43_ana)), 'Problem 4.3(c) max |ck_num - (1/Tp)Xa(k/Tp)| =');

clf();
subplot(3,1,1); plot(t43, xt43);
title('4.3(a): Triangular pulse x(t) (tau = 1)'); xlabel('t'); ylabel('x(t)');
subplot(3,1,2); plot(F43, mag43);
title('4.3(a): Magnitude spectrum |Xa(F)|'); xlabel('F'); ylabel('|Xa(F)|');
subplot(3,1,3); plot(F43, pha43);
title('4.3(a): Phase spectrum angle Xa(F) = 0'); xlabel('F'); ylabel('Phase (rad)');

// Problem 4.4 - Periodic DT signal DTFS and Parseval check
disp('Problem 4.4');
N44 = 6;
n44_p = 0:5;
x44_p = [3, 2, 1, 0, 1, 2];
ck44 = zeros(1, N44);
for k = 0:N44-1
    ck44(k+1) = (1/N44) * sum(x44_p .* exp(-%i*2*%pi*k*n44_p/N44));
end
ck44_re = real(ck44); ck44_im = imag(ck44);
ck44_re(abs(ck44_re) < 1e-12) = 0;
ck44_im(abs(ck44_im) < 1e-12) = 0;
mag_ck44 = abs(ck44);
pha_ck44 = atan(ck44_im, ck44_re);
Pt44 = sum(abs(x44_p).^2) / N44;
Pf44 = sum(abs(ck44).^2);
disp(ck44_re, 'c_k (k = 0..5) =');
disp([Pt44, Pf44], 'Parseval [Pt, Pf] =');

n44_ext = -6:11;
idx44 = modulo(n44_ext + 12, N44) + 1;
x44_ext = x44_p(idx44);
mag_ck44_ext = mag_ck44(idx44);
pha_ck44_ext = pha_ck44(idx44);

clf();
subplot(3,1,1); plot2d3(n44_ext, x44_ext);
title('4.4(a): Periodic signal x(n) (N = 6)'); xlabel('n'); ylabel('x(n)');
subplot(3,1,2); plot2d3(n44_ext, mag_ck44_ext);
title('4.4(a): Magnitude spectrum |c_k|'); xlabel('k'); ylabel('|c_k|');
subplot(3,1,3); plot2d3(n44_ext, pha_ck44_ext);
title('4.4(a): Phase spectrum angle c_k'); xlabel('k'); ylabel('Phase (rad)');

// Problem 4.5 - Power density spectrum and total power
disp('Problem 4.5');
N45 = 8;
n45_p = 0:7;
x45_p = 2 + 2*cos(%pi*n45_p/4) + cos(%pi*n45_p/2) + 0.5*cos(3*%pi*n45_p/4);
ck45 = zeros(1, N45);
for k = 0:N45-1
    ck45(k+1) = (1/N45) * sum(x45_p .* exp(-%i*2*%pi*k*n45_p/N45));
end
psd45 = abs(ck45).^2;
P45_time = sum(abs(x45_p).^2) / N45;
P45_freq = sum(psd45);
disp(real(ck45), 'c_k (k = 0..7) =');
disp([P45_time, P45_freq], 'Power [P_time, P_freq] =');

k45_ext = -8:15;
psd45_ext = psd45(modulo(k45_ext + 16, N45) + 1);

clf();
plot2d3(k45_ext, psd45_ext);
title('Problem 4.5(a): Power density spectrum |c_k|^2 (N = 8)');
xlabel('Harmonic index k'); ylabel('|c_k|^2');

// Problem 4.9 - Magnitude and phase sketches for (a), (f), and (g)
disp('Problem 4.9');
w49 = linspace(-%pi, %pi, 1001);

n49a = 0:5;
X49a = ones(1,6) * exp(-%i*(n49a'*w49));
mag49a = abs(X49a);
x49a_re = real(X49a); x49a_im = imag(X49a);
x49a_re(abs(x49a_re) < 1e-12) = 0; x49a_im(abs(x49a_im) < 1e-12) = 0;
pha49a = atan(x49a_im, x49a_re);

n49f = -4:4;
x49f = 2 - (0.5).^n49f;
X49f = x49f * exp(-%i*(n49f'*w49));
mag49f = abs(X49f);
x49f_re = real(X49f); x49f_im = imag(X49f);
x49f_re(abs(x49f_re) < 1e-12) = 0; x49f_im(abs(x49f_im) < 1e-12) = 0;
pha49f = atan(x49f_im, x49f_re);

n49g = -2:2;
x49g = [-2, -1, 0, 1, 2];
X49g = x49g * exp(-%i*(n49g'*w49));
mag49g = abs(X49g);
x49g_re = real(X49g); x49g_im = imag(X49g);
x49g_re(abs(x49g_re) < 1e-12) = 0; x49g_im(abs(x49g_im) < 1e-12) = 0;
pha49g = atan(x49g_im, x49g_re);

disp([mag49a(501), mag49f(501), mag49g(501)], '|X(0)| for 4.9(a), (f), (g) =');

clf();
subplot(3,2,1); plot(w49, mag49a);
title('4.9(a): |X(w)|'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(3,2,2); plot(w49, pha49a);
title('4.9(a): Phase angle X(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');
subplot(3,2,3); plot(w49, mag49f);
title('4.9(f): |X(w)| (2 - (1/2)^n)'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(3,2,4); plot(w49, pha49f);
title('4.9(f): Phase angle X(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');
subplot(3,2,5); plot(w49, mag49g);
title('4.9(g): |X(w)|'); xlabel('w (rad)'); ylabel('Magnitude');
subplot(3,2,6); plot(w49, pha49g);
title('4.9(g): Phase angle X(w)'); xlabel('w (rad)'); ylabel('Phase (rad)');

// Problem 4.10 - Numerical IDTFT verification for (a)-(d)
disp('Problem 4.10');
n410 = -8:8;
w410 = linspace(-%pi, %pi, 4001);

// (a) Bandstop spectrum with test cutoff w0 = pi/3
w0_a = %pi/3;
X410a = bool2s(abs(w410) > w0_a);
x410a_num = zeros(n410); x410a_ana = zeros(n410);
for idx = 1:length(n410)
    n = n410(idx);
    x410a_num(idx) = real(inttrap(w410, X410a .* exp(%i*n*w410))) / (2*%pi);
    if n == 0 then
        x410a_ana(idx) = 1 - w0_a/%pi;
    else
        x410a_ana(idx) = -sin(w0_a*n) / (%pi*n);
    end
end

// (b) X(w) = cos^2(w)
X410b = cos(w410).^2;
x410b_num = zeros(n410);
for idx = 1:length(n410)
    n = n410(idx);
    x410b_num(idx) = real(inttrap(w410, X410b .* exp(%i*n*w410))) / (2*%pi);
end
x410b_ana = 0.25*bool2s(n410 == -2) + 0.5*bool2s(n410 == 0) + 0.25*bool2s(n410 == 2);

// (c) Bandpass spectrum with test center w0 = pi/2, bandwidth dw = pi/4
w0_c = %pi/2; dw_c = %pi/4;
X410c = bool2s(abs(abs(w410) - w0_c) <= dw_c/2);
x410c_num = zeros(n410); x410c_ana = zeros(n410);
for idx = 1:length(n410)
    n = n410(idx);
    x410c_num(idx) = real(inttrap(w410, X410c .* exp(%i*n*w410))) / (2*%pi);
    if n == 0 then
        x410c_ana(idx) = dw_c / %pi;
    else
        x410c_ana(idx) = (dw_c/%pi) * (sin(n*dw_c/2)/(n*dw_c/2)) * cos(w0_c*n);
    end
end

// (d) Fig. P4.10 spectrum
aw = abs(w410);
X410d = 2*bool2s(aw <= %pi/8) + bool2s(aw > %pi/8 & aw <= 3*%pi/8) ...
      + bool2s(aw >= 6*%pi/8 & aw <= 7*%pi/8) + 2*bool2s(aw > 7*%pi/8);
x410d_num = zeros(n410); x410d_ana = zeros(n410);
for idx = 1:length(n410)
    n = n410(idx);
    x410d_num(idx) = real(inttrap(w410, X410d .* exp(%i*n*w410))) / (2*%pi);
    if n == 0 then
        x410d_ana(idx) = 7/8;
    else
        x410d_ana(idx) = (sin(%pi*n/8) + sin(3*%pi*n/8) - sin(6*%pi*n/8) - sin(7*%pi*n/8)) / (%pi*n);
    end
end
disp([max(abs(x410a_num - x410a_ana)), max(abs(x410b_num - x410b_ana)), ...
      max(abs(x410c_num - x410c_ana)), max(abs(x410d_num - x410d_ana))], ...
     'Max IDTFT quadrature vs analytical diff for 4.10(a..d) =');

// Problem 4.11 - Even/odd frequency-domain manipulation
disp('Problem 4.11');
n411 = -5:3;
x411_sym = [1, 0, -1, 2, 3, 0, 0]; // n = -3..3
xe411 = 0.5*(x411_sym + x411_sym($:-1:1));
xo411 = 0.5*(x411_sym - x411_sym($:-1:1));
x411_pad = [0, 0, x411_sym];
y411_re = [xe411, 0, 0];
y411_im = [0, 0, -xo411];

// Independent IDTFT check from Y(w) = XI(w) + XR(w)*exp(%i*2*w)
n411_s = -3:3;
X411 = x411_sym * exp(-%i*(n411_s'*w410));
Y411 = imag(X411) + real(X411).*exp(%i*2*w410);
y411_num = zeros(n411);
for idx = 1:length(n411)
    y411_num(idx) = inttrap(w410, Y411 .* exp(%i*n411(idx)*w410)) / (2*%pi);
end
disp([n411; y411_re; y411_im], 'Rows: n, Re{y(n)}, Im{y(n)}:');
disp(max(abs((y411_re + %i*y411_im) - y411_num)), 'Max |y_analytical - y_IDTFT| =');

clf();
subplot(3,1,1); plot2d3(n411, x411_pad);
title('4.11: Original signal x(n)'); xlabel('n'); ylabel('x(n)');
subplot(3,1,2); plot2d3(n411, y411_re);
title('4.11: Re{y(n)} = xe(n+2)'); xlabel('n'); ylabel('Re{y(n)}');
subplot(3,1,3); plot2d3(n411, y411_im);
title('4.11: Im{y(n)} = -xo(n)'); xlabel('n'); ylabel('Im{y(n)}');
```
