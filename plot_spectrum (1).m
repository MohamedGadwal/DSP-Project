function plot_spectrum(signal,Fs,wnumber)
Nfft= 2^10;     %fft size
precentage_overlap = 0.5 ;    
Window_length = Nfft;         
if wnumber == 1
    window= hanning(Window_length);
    PSD = pwelch(signal,window,round(precentage_overlap*Nfft), Nfft ,Fs);
Freq=0:Fs/Nfft:Fs/2;
Freq = Freq/1e3;
figure;plot(Freq,10*log10(PSD))
grid on 
title('hanning window')
xlabel('freq(KHz)')
ylabel('PSD(dB/Hz)')
end
if wnumber==2
    window=hamming(Window_length);
    PSD = pwelch(signal,window,precentage_overlap*Nfft, Nfft ,Fs);
Freq=0:Fs/Nfft:Fs/2;
Freq = Freq/1e3;
figure;plot(Freq,10*log10(PSD))
grid on 
title('hamming window')
xlabel('freq(KHz)')
ylabel('PSD(dB/Hz)')
end
if wnumber == 3
    kaiser_parametar = 7;
    window = kaiser(Window_length,kaiser_parametar);
    PSD = pwelch(signal,window,precentage_overlap*Nfft, Nfft ,Fs);
Freq=0:Fs/Nfft:Fs/2;
Freq = Freq/1e3;
figure;plot(Freq,10*log10(PSD))
grid on 
title('kaiser window')
xlabel('freq(KHz)')
ylabel('PSD(dB/Hz)')
end
if wnumber==0
    window= ones(Nfft , 1);
    PSD = pwelch(signal,window,precentage_overlap*Nfft, Nfft ,Fs);
Freq=0:Fs/Nfft:Fs/2;
Freq = Freq/1e3;
figure;plot(Freq,10*log10(PSD))
grid on 
title('rect window')
xlabel('freq(KHz)')
ylabel('PSD(dB/Hz)')
end 
