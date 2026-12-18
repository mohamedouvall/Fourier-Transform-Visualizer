function FourierTransformVisualizer
% Fourier Transform Visualizer GUI

fig = figure('Name','Fourier Visualizer',...
             'NumberTitle','off',...
             'Position',[100 100 1200 650]);

% Main title
uicontrol('Style','text','String','Fourier Transform Visualizer',...
          'FontSize',14,'FontWeight','bold',...
          'Position',[40 600 320 30],'HorizontalAlignment','center');

% Input parameters panel
paramPanel = uipanel('Title','Input Parameters',...
                'FontSize',11,...
                'Position',[0.03 0.35 0.3 0.55]);

% Plot button
uicontrol(paramPanel,'Style','pushbutton','Position',[20 250 260 35],...
    'String','Plot','FontSize',11,'Callback',@plotSignals);

% Signal Type
uicontrol(paramPanel,'Style','text','Position',[20 200 100 25],...
    'String','Signal Type:','HorizontalAlignment','left','FontSize',10);
signalType = uicontrol(paramPanel,'Style','popupmenu',...
    'Position',[120 205 160 25],'FontSize',10,...
    'String',{'Square Wave','Triangle Wave','Ramp Wave',...
              'Full-Wave Rectified Sine','Full-Wave Rectified Cosine',...
              'Half-Wave Rectified Sine','Half-Wave Rectified Cosine'});

% Frequency
uicontrol(paramPanel,'Style','text','Position',[20 160 100 25],...
    'String','Frequency (Hz):','HorizontalAlignment','left','FontSize',10);
freqEdit = uicontrol(paramPanel,'Style','edit',...
    'Position',[120 165 160 25],'FontSize',10,'String','10');

% Amplitude
uicontrol(paramPanel,'Style','text','Position',[20 120 100 25],...
    'String','Amplitude:','HorizontalAlignment','left','FontSize',10);
ampEdit = uicontrol(paramPanel,'Style','edit',...
    'Position',[120 125 160 25],'FontSize',10,'String','3');

% Phase Shift
uicontrol(paramPanel,'Style','text','Position',[20 80 100 25],...
    'String','Phase (°):','HorizontalAlignment','left','FontSize',10);
phaseEdit = uicontrol(paramPanel,'Style','edit',...
    'Position',[120 85 160 25],'FontSize',10,'String','45');

% Signature
uicontrol(fig,'Style','text','String','Mohamedou M. Vall',...
    'Units','normalized','Position',[0.03 0.035 0.3 0.04],...
    'HorizontalAlignment','left','FontSize',10,'FontAngle','italic');

% Plot areas
subplot('Position',[0.37 0.72 0.6 0.22]); title('Input Signal'); grid on;
subplot('Position',[0.37 0.40 0.6 0.22]); title('Amplitude Spectrum'); grid on;
subplot('Position',[0.37 0.08 0.6 0.22]); title('Phase Spectrum'); grid on;

fs = 1000;
t = (0:fs-1)/fs;

function plotSignals(~,~)
    freq = str2double(get(freqEdit,'String'));
    amp = str2double(get(ampEdit,'String'));
    phase = deg2rad(str2double(get(phaseEdit,'String')));
    if ~isfinite(freq) || freq < 0 || freq >= fs/2 || ...
            ~isfinite(amp) || ~isfinite(phase)
        errordlg('Enter a frequency from 0 to 499 Hz and finite amplitude and phase values.', ...
                 'Invalid input');
        return;
    end
    type = get(signalType,'Value');

    switch type
        case 1, signal = amp * square(2*pi*freq*t + phase);
        case 2, signal = amp * sawtooth(2*pi*freq*t + phase,0.5);
        case 3, signal = amp * sawtooth(2*pi*freq*t + phase);
        case 4, signal = amp * abs(sin(2*pi*freq*t + phase));
        case 5, signal = amp * abs(cos(2*pi*freq*t + phase));
        case 6, signal = amp * max(sin(2*pi*freq*t + phase),0);
        case 7, signal = amp * max(cos(2*pi*freq*t + phase),0);
    end

    Y = fft(signal);
    L = length(signal);
    f = (0:L/2)*(fs/L);

    P2 = abs(Y/L);
    P1 = P2(1:L/2+1);
    P1(2:end-1) = 2*P1(2:end-1);
    phaseY = angle(Y(1:L/2+1));

    subplot('Position',[0.37 0.72 0.6 0.22]);
    plot(t,signal,'b','LineWidth',1.5);
    xlabel('t (s)'); ylabel('Amplitude');
    title('Input Signal'); grid on;

    subplot('Position',[0.37 0.40 0.6 0.22]);
    stem(f,P1,'filled');
    xlabel('f (Hz)'); ylabel('|X(f)|');
    title('Amplitude Spectrum'); grid on; xlim([0 100]);

    subplot('Position',[0.37 0.08 0.6 0.22]);
    stem(f,phaseY,'filled');
    xlabel('f (Hz)'); ylabel('Phase (rad)');
    title('Phase Spectrum'); grid on; xlim([0 100]);
end

end
