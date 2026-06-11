function varargout = UVPAT(varargin)
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @UVPAT_OpeningFcn, ...
    'gui_OutputFcn',  @UVPAT_OutputFcn, ...
    'gui_LayoutFcn',  [] , ...
    'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end
if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end

function UVPAT_OpeningFcn(hObject, eventdata, handles, varargin)
handles.output = hObject;

% Load saved values if they exist
if exist('settings.mat', 'file')
    S = load('settings.mat');
    % if isfield(S, 'val2')
    %     set(handles.edit2, 'String', S.val2);
    % end
    % if isfield(S, 'val3')
    %     set(handles.edit3, 'String', S.val3);
    % end
    if isfield(S, 'val4')
        set(handles.edit4, 'String', S.val4);
    end
    if isfield(S, 'val5')
        set(handles.edit5, 'String', S.val5);
    end
    if isfield(S, 'val6')
        set(handles.edit6, 'String', S.val6);
    end
    if isfield(S, 'val7')
        set(handles.edit7, 'String', S.val7);
    end
    % if isfield(S, 'val21')
    %     set(handles.edit21, 'String', S.val21);
    % end
    % if isfield(S, 'val22')
    %     set(handles.edit22, 'String', S.val22);
    % end
    if isfield(S, 'val27')
        set(handles.edit27, 'String', S.val27);
    end
    if isfield(S, 'val28')
        set(handles.edit28, 'String', S.val28);
    end
    if isfield(S, 'val29')
        set(handles.edit29, 'String', S.val29);
    end
    if isfield(S, 'val30')
        set(handles.edit30, 'String', S.val30);
    end
    if isfield(S, 'pcLED1')
        pcLED1 = S.pcLED1;
    end
    if isfield(S, 'plLED1')
        plLED1 = S.plLED1;
    end
    if isfield(S, 'MaxLED1')
        MaxLED1 = S.MaxLED1;
    end
    if isfield(S, 'pcLED2')
        pcLED2 = S.pcLED2;
    end
    if isfield(S, 'plLED2')
        plLED2 = S.plLED2;
    end
    if isfield(S, 'MaxLED2')
        MaxLED2 = S.MaxLED2;
    end
    if isfield(S, 'pcLED3')
        pcLED3 = S.pcLED3;
    end
    if isfield(S, 'plLED3')
        plLED3 = S.plLED3;
    end
    if isfield(S, 'MaxLED3')
        MaxLED3 = S.MaxLED3;
    end
    if isfield(S, 'pcLED4')
        pcLED4 = S.pcLED4;
    end
    if isfield(S, 'plLED4')
        plLED4 = S.plLED4;
    end
    if isfield(S, 'MaxLED4')
        MaxLED4 = S.MaxLED4;
    end
end

while get(handles.togglebutton1,'Value') == 1 % I/O button
    drawnow limitrate

    if get(handles.togglebutton4,'Value') == 1% live button

        % New LIVE run: reset AO indicator and blink state
        if isfield(handles, 'aoStatus') && ishghandle(handles.aoStatus)
            set(handles.aoStatus, 'BackgroundColor', [0 1 0]);   % start as red
        end
        if isfield(handles, 'output') && ishghandle(handles.output)
            % next time through the loop we will start blinking from this state
            setappdata(handles.output, 'aoBlinkOn', false);
        end
        DCbias1 =  str2double(get(handles.edit4, 'String')); % volt, DC bias of LED driver from bottom of sine wave
        peak1 = str2double(get(handles.edit5, 'String'));    % volt, peak of the sine wave
        if DCbias1 > 4.2
            DCbias1 = 4.2;
            set(handles.edit4, 'String', num2str(DCbias1))
        end
        if peak1 >4.2
            peak1 = 4.2;
            set(handles.edit5, 'String', num2str(peak1))
        end
        amp1 = (peak1-DCbias1)/2; % volt, amplitude

        DCbias2 = str2double(get(handles.edit6, 'String')); % volt, DC bias of LED driver from bottom of sine wave
        peak2 = str2double(get(handles.edit7, 'String'));  % volt
        if DCbias2 > 4.2
            DCbias2 = 4.2;
            set(handles.edit6, 'String', num2str(DCbias2))
        end
        if peak2 >4.2
            peak2 = 4.2;
            set(handles.edit7, 'String', num2str(peak2))
        end
        amp2 = (peak2-DCbias2)/2; % volt, amplitude

        DCbias3 =  str2double(get(handles.edit27, 'String')); % volt, DC bias of LED driver from bottom of sine wave
        peak3 = str2double(get(handles.edit28, 'String')); % volt
        if DCbias3 > 4.2
            DCbias3 = 4.2;
            set(handles.edit27, 'String', num2str(DCbias3))
        end
        if peak3 >4.2
            peak3 = 4.2;
            set(handles.edit28, 'String', num2str(peak3))
        end
        amp3 = (peak3-DCbias3)/2; % volt, amplitude

        DCbias4 = str2double(get(handles.edit29, 'String')); % volt, DC bias of LED driver from bottom of sine wave
        peak4 = str2double(get(handles.edit30, 'String'));  % volt, amplitude
        if DCbias4 > 4.2
            DCbias4 = 4.2;
            set(handles.edit29, 'String', num2str(DCbias4))
        end
        if peak4 >4.2
            peak4 = 4.2;
            set(handles.edit30, 'String', num2str(peak4))
        end
        amp4 = (peak4-DCbias4)/2; % volt, amplitude

        asine1    = amp1 * sin(2*pi*fm*(t_o - op90dnr/fo)) + amp1 + DCbias1;
        asine2    = amp2 * sin(2*pi*fm*(t_o - op90dnr/fo)) + amp2 + DCbias2;
        asine3    = amp3 * sin(2*pi*fm*(t_o - op90dnr/fo)) + amp3 + DCbias3;
        asine4    = amp4 * sin(2*pi*fm*(t_o - op90dnr/fo)) + amp4 + DCbias4;
        odata =[asine1 asine2 asine3 asine4];

        if get(handles.radiobutton13,'Value') == 0 % offline button
            if ~exist('oh','var') || isempty(oh) || ~isvalid(oh)
                oh = addlistener(oSession, 'DataRequired', @(src,event) queueOutputData(src, odata));
                queueOutputData(oSession, odata);     % Queue data BEFORE starting session
                prepare(oSession);                    % Ensures the data is ready before output starts
            end

            if get(handles.togglebutton11,'Value') == 1 % run button
                set(handles.radiobutton4,'Value', 0)    % plot button
            end
            if ~exist('ih','var') || isempty(ih) || ~isvalid(ih)
                ih = addlistener(iSession, 'DataAvailable', @(src, event) ACcal(event.TimeStamps, event.Data, handles, get(handles.radiobutton4,'Value'), dispdnr, fi, fm, accX));
            end
            iSession.startBackground();

            while ~iSession.IsRunning % Wait until AI is definitely running
                pause(0.001);
            end
            oSession.startBackground();
            N = size(odata,1);
            if ~oSession.IsRunning
                oSession.NotifyWhenScansQueuedBelow = N;
                queueOutputData(oSession, odata);
                queueOutputData(oSession, odata);
                prepare(oSession);
            end

            if ~oSession.IsRunning
                oSession.startBackground();
            end
        end

        setappdata(handles.output,'newChunkReady',false);
        while get(handles.togglebutton4,'Value') == 1    % live button
            if get(handles.togglebutton1,'Value') == 0   % of I/O button off, live off also
                set(handles.togglebutton4,'Value', 0)
            end

            drawnow limitrate;   % let GUI breathe (buttons work)
            if get(handles.radiobutton13,'Value') == 1 && ...
                    get(handles.togglebutton11,'Value') == 1 && ...   % only sample when RUN is on
                    isappdata(handles.output,'emuRunning') && getappdata(handles.output,'emuRunning') == 1

                if ~isappdata(handles.output,'emuLastTick')
                    setappdata(handles.output,'emuLastTick', tic);
                    setappdata(handles.output,'emuT0', tic);
                    setappdata(handles.output,'emuForce', true);
                end
                emuFd = 100;   % fixed emulation rate (Hz), independent of emulate.csv time axis
                doSample = false;
                if isappdata(handles.output,'emuForce') && getappdata(handles.output,'emuForce')
                    doSample = true;
                    setappdata(handles.output,'emuForce', false);
                elseif toc(getappdata(handles.output,'emuLastTick')) >= 1/emuFd
                    doSample = true;
                end

                if doSample
                    setappdata(handles.output,'emuLastTick', tic);
                    [c1,c2,c3,c4,tCsv,ok] = emulateGetCon(handles);
                    if ok
                        setappdata(handles.output,'emuCon', [c1 c2 c3 c4]);
                        setappdata(handles.output,'emuTime', tCsv);
                        setappdata(handles.output,'newChunkReady', true);
                    else
                        setappdata(handles.output,'emuRunning', 0);
                        set(handles.togglebutton13,'Value',0);
                        set(handles.togglebutton11,'Value',0);
                        setappdata(handles.output,'newChunkReady', false);
                        msgbox('Emulation finished (end of CSV).');
                    end
                end
            end

            if getappdata(handles.output,'newChunkReady')
                setappdata(handles.output,'newChunkReady',false);

                % --- Check AO health and auto-restart if it failed ---
                if get(handles.radiobutton13,'Value') == 0 && exist('oSession','var') && isvalid(oSession)
                    ud = [];
                    if isprop(oSession,'UserData')
                        ud = oSession.UserData;
                    end
                    hasErrFlag = isstruct(ud) && isfield(ud,'errFlag') && ud.errFlag;

                    % AO considered failed if error flag set OR session stopped unexpectedly
                    if hasErrFlag || ~oSession.IsRunning
                        fprintf('[%s] Spot it, NI output fail! Auto-restarting AO...\n', ...
                            datetime('now','Format','yyyy-MM-dd HH:mm:ss.SSS'));
                        % Clear error flag (for this restart)
                        if isprop(oSession,'UserData')
                            ud.errFlag = false;
                            oSession.UserData = ud;
                        end

                        % Stop and release old AO session
                        try
                            stop(oSession);
                        catch
                        end
                        try
                            release(oSession);
                        catch
                        end

                        % Delete old AO listeners if they exist
                        if exist('oh','var') && ~isempty(oh) && isvalid(oh)
                            delete(oh);
                        end
                        if exist('ohError','var') && ~isempty(ohError) && isvalid(ohError)
                            delete(ohError);
                        end

                        % --- Recreate AO session exactly as in I/O setup ---
                        oSession = daq.createSession('ni');
                        o0 = addAnalogOutputChannel(oSession, 'cDAQ1Mod2', 0, 'Voltage');
                        o1 = addAnalogOutputChannel(oSession, 'cDAQ1Mod2', 1, 'Voltage');
                        o2 = addAnalogOutputChannel(oSession, 'cDAQ1Mod3', 0, 'Voltage');
                        o3 = addAnalogOutputChannel(oSession, 'cDAQ1Mod3', 1, 'Voltage');
                        oSession.Rate = fo;                 % Set output scan rate
                        oSession.IsContinuous = true;       % Set AO to continuous mode

                        % Initialize error flag for the new session
                        ud = struct();
                        ud.errFlag = false;
                        ud.errMsg  = '';
                        oSession.UserData = ud;

                        % Reattach NI error listener
                        if ~exist('ohError','var') || isempty(ohError) || ~isvalid(ohError)
                            ohError = addlistener(oSession, 'ErrorOccurred', ...
                                @(src,ev) handleDaqError(src, ev));
                        end

                        % Reattach DataRequired listener using the same odata waveform
                        if ~exist('oh','var') || isempty(oh) || ~isvalid(oh)
                            oh = addlistener(oSession, 'DataRequired', ...
                                @(src,event) queueOutputData(src, odata));
                        end

                        % Queue initial data and restart AO
                        queueOutputData(oSession, odata);
                        prepare(oSession);
                        oSession.startBackground();
                        if ~oSession.IsRunning
                            oSession.startBackground();
                        end

                        ud = oSession.UserData;
                        if ~isstruct(ud)
                            ud = struct();
                        end
                        ud.lastRestartT = tic;   % mark AO start time (cool-down anchor)
                        oSession.UserData = ud;

                        % Reset indicator so it starts blinking red again
                        if isfield(handles,'aoStatus') && ishghandle(handles.aoStatus)
                            set(handles.aoStatus, 'BackgroundColor', [1 0 0]);  % base red
                        end
                        if isfield(handles,'output') && ishghandle(handles.output)
                            setappdata(handles.output, 'aoBlinkOn', false);     % next timer tick toggles
                        end
                        fprintf('[%s] NI AO output successfully restarted...\n', ...
                            datetime('now','Format','yyyy-MM-dd HH:mm:ss.SSS'));
                    end
                end

                if get(handles.radiobutton13,'Value') == 0 % offline
                    set(handles.edit8, 'String', num2str(round(V1, 3, 'significant')));
                    set(handles.edit9, 'String', num2str(round(V2, 3, 'significant')));
                    set(handles.edit31, 'String', num2str(round(V3, 3, 'significant')));
                    set(handles.edit33, 'String', num2str(round(V4, 3, 'significant')));
                    set(handles.edit15, 'String', num2str(round(SNRV1)));
                    set(handles.edit16, 'String', num2str(round(SNRV2)));
                    set(handles.edit32, 'String', num2str(round(SNRV3)));
                    set(handles.edit34, 'String', num2str(round(SNRV4)));
                end

                if get(handles.togglebutton3,'Value') == 1 && get(handles.radiobutton13,'Value') == 0      % get but not offline button
                    set(handles.togglebutton3,'Value', 0)
                    mM = str2double(get(handles.edit17, 'String'));
                    set(handles.edit17, 'String', '');
                    if get(handles.radiobutton1,'Value') == 1
                        set(handles.radiobutton2,'Value', 0)
                        set(handles.radiobutton5,'Value', 0)
                        set(handles.radiobutton6,'Value', 0)
                        V = V1;
                    end
                    if get(handles.radiobutton2,'Value') == 1
                        set(handles.radiobutton1,'Value', 0)
                        set(handles.radiobutton5,'Value', 0)
                        set(handles.radiobutton6,'Value', 0)
                        V = V2;
                    end
                    if get(handles.radiobutton5,'Value') == 1
                        set(handles.radiobutton1,'Value', 0)
                        set(handles.radiobutton2,'Value', 0)
                        set(handles.radiobutton6,'Value', 0)
                        V = V3;
                    end
                    if get(handles.radiobutton6,'Value') == 1
                        set(handles.radiobutton1,'Value', 0)
                        set(handles.radiobutton2,'Value', 0)
                        set(handles.radiobutton5,'Value', 0)
                        V = V4;
                    end

                    [rcalx ccalx] = size(calx);
                    if all(~isnan(mM)) && all(~isnan(V))
                        calx = [calx; mM]; % concentration to be calibrated
                        caly = [caly; V];  % value measured at this concentration
                        clf(handles.fig2)
                        figure(handles.fig2)
                        plot(calx, caly, 'o')
                        xlabel('concentration (mM)')
                        ylabel('intensity (a. u.)')
                        title('calibration raw data')
                    end
                end % get button

                if get(handles.togglebutton6,'Value') == 1 && ~isempty(calx) && ~isempty(caly) && get(handles.radiobutton13,'Value') == 0   % cut button
                    set(handles.togglebutton6,'Value', 0)
                    figure(handles.fig2)
                    [dx, dy] = ginput(2);
                    x1 = dx(1);
                    x2 = dx(2);
                    if x1>x2
                        x1 = dx(2);
                        x2 = dx(1);
                    end
                    y1 = dy(1);
                    y2 = dy(2);
                    if y1>y2
                        y1 = dy(2);
                        y2 = dy(1);
                    end
                    tobeerasedX = (calx>x1 & calx<x2);
                    tobeerasedY = (caly>y1 & caly<y2);
                    tobeerased = (tobeerasedX & tobeerasedY);
                    calx(tobeerased) = [];
                    caly(tobeerased) = [];
                    figure(handles.fig2)
                    plot(calx, caly, 'o')
                    xlabel('concentration (mM)')
                    ylabel('intensity (a. u.)')
                    title('calibration raw data')
                end % cut button

                if get(handles.togglebutton9,'Value') == 1 && ~isempty(calx) && ~isempty(caly) && get(handles.radiobutton13,'Value') == 0  % save csv but not offline button
                    set(handles.togglebutton9,'Value', 0)
                    currentdatetime = datestr(datetime('now'), 'yyyy-mm-dd HH.MM.SS');
                    fidcalcsv = fopen([currentdatetime ' calibration data.csv'], 'w');
                    [rcalx ccalx] = size(calx);
                    for i = 1:rcalx
                        fprintf(fidcalcsv, '%d, %d\n', calx(i), caly(i));   % concentration to be calibrated (x) with measured value (y)
                    end
                    msgbox('csv saved');
                end

                if get(handles.togglebutton12,'Value') == 1 && ~isempty(V1) && ~isempty(V2) && ~isempty(V3) && ~isempty(V4) && get(handles.radiobutton13,'Value') == 0   % zero but not offline button
                    set(handles.togglebutton12,'Value', 0)
                    Zled1 = V1;
                    Zled2 = V2;
                    Zled3 = V3;
                    Zled4 = V4;
                    msgbox('zero saved');
                end % zero button

                if get(handles.togglebutton10,'Value') == 1  % load csv button
                    set(handles.togglebutton10,'Value', 0)
                    [file, path] = uigetfile([Path '*.csv']);
                    if isequal(file, 0)
                        disp('User canceled file selection.');
                    else
                        fullFileName = fullfile(path, file);   % Combine path and filename
                        datacsv = readmatrix(fullFileName); % Read the CSV into a matrix
                        calx = datacsv(:, 1);
                        caly = datacsv(:, 2);
                        msgbox('csv loaded');
                    end
                end

                if get(handles.togglebutton7,'Value') == 1 && ~isempty(calx) && ~isempty(caly) % cal button
                    set(handles.togglebutton7,'Value', 0)
                    zeroX = find(calx == 0);
                    if ~isempty(zeroX)
                        ConmM = calx;
                        Abs = log10(caly(zeroX)./caly); % absorbance with not the same spacing of ConmM
                        maxAbs = max(Abs);              % the maximum range of the Abs
                        AbsCoe = max(Abs)/max(ConmM);
                        AbsL = AbsCoe*ConmM;  % linearly absorbance with same spacing of ConmM
                        X = Abs;
                        Y = AbsL;
                        n = str2double(get(handles.edit20, 'String'));
                        pc = polyfit(X,Y,n);
                        AbsLC = polyval(pc,X); % linearly calibrated Abs vs Abs

                        Absx = 0:maxAbs/10:maxAbs;
                        AbsLCy = polyval(pc,Absx); % linearly calibrated Abs

                        figure('Position', [300 100 300 300])
                        plot(X,Y, 'o')
                        hold on
                        plot(Absx,AbsLCy, '--')
                        hold off
                        xlabel('raw')
                        ylabel('linearly calibrated')

                        X = AbsLC;
                        Y = ConmM;
                        pl = polyfit(X,Y,n);   % linearly calibrated Abs vs Concentration in mM
                        ConmMy = polyval(pl, AbsLCy);

                        figure('Position', [0 100 300 300])
                        plot(X, Y, 'o')        % linearly calibrated Abs vs Concentration in mM
                        hold on
                        plot(AbsLCy, ConmMy, '--')
                        hold off
                        grid on
                        grid minor
                        xlabel('Intensity (a. u.)')
                        ylabel('Concentration (mM)')
                        title('Calibrated system')

                        if get(handles.radiobutton1,'Value') == 1
                            set(handles.radiobutton2,'Value', 0)
                            set(handles.radiobutton5,'Value', 0)
                            set(handles.radiobutton6,'Value', 0)
                            pcLED1 = pc;
                            plLED1 = pl;
                            MaxLED1 = maxAbs;
                            if ~isnan(pc) & ~isnan(maxAbs)
                                save('settings.mat', 'pcLED1', 'plLED1', 'MaxLED1', '-append');
                                msgbox('Values saved');
                                calx = [];
                                caly = [];
                            end
                        end
                        if get(handles.radiobutton2,'Value') == 1
                            set(handles.radiobutton1,'Value', 0)
                            set(handles.radiobutton5,'Value', 0)
                            set(handles.radiobutton6,'Value', 0)
                            pcLED2 = pc;
                            plLED2 = pl;
                            MaxLED2 = maxAbs;
                            if ~isnan(pc) & ~isnan(maxAbs)
                                save('settings.mat', 'pcLED2', 'plLED2', 'MaxLED2', '-append');
                                msgbox('Values saved');
                                calx = [];
                                caly = [];
                            end
                        end
                        if get(handles.radiobutton5,'Value') == 1
                            set(handles.radiobutton1,'Value', 0)
                            set(handles.radiobutton2,'Value', 0)
                            set(handles.radiobutton6,'Value', 0)
                            pcLED3 = pc;
                            plLED3 = pl;
                            MaxLED3 = maxAbs;
                            if ~isnan(pc) & ~isnan(maxAbs)
                                save('settings.mat', 'pcLED3', 'plLED3', 'MaxLED3', '-append');
                                msgbox('Values saved');
                                calx = [];
                                caly = [];
                            end
                        end
                        if get(handles.radiobutton6,'Value') == 1
                            set(handles.radiobutton1,'Value', 0)
                            set(handles.radiobutton2,'Value', 0)
                            set(handles.radiobutton5,'Value', 0)
                            pcLED4 = pc;
                            plLED4 = pl;
                            MaxLED4 = maxAbs;
                            if ~isnan(pc) & ~isnan(maxAbs)
                                save('settings.mat', 'pcLED4', 'plLED4', 'MaxLED4', '-append');
                                msgbox('Values saved');
                                calx = [];
                                caly = [];
                            end
                        end
                    end
                end % cal

                if get(handles.togglebutton8,'Value') == 1 % try button
                    set(handles.togglebutton8,'Value', 0)
                    if exist('settings.mat', 'file')
                        S = load('settings.mat');
                        if get(handles.radiobutton1,'Value') == 1
                            set(handles.radiobutton2,'Value', 0)
                            set(handles.radiobutton5,'Value', 0)
                            set(handles.radiobutton6,'Value', 0)
                            pc = S.pcLED1;
                            pl = S.plLED1;
                            maxAbs = S.MaxLED1;
                        end
                        if get(handles.radiobutton2,'Value') == 1
                            set(handles.radiobutton1,'Value', 0)
                            set(handles.radiobutton5,'Value', 0)
                            set(handles.radiobutton6,'Value', 0)
                            pc = S.pcLED2;
                            pl = S.plLED2;
                            maxAbs = S.MaxLED2;
                        end
                        if get(handles.radiobutton5,'Value') == 1
                            set(handles.radiobutton1,'Value', 0)
                            set(handles.radiobutton2,'Value', 0)
                            set(handles.radiobutton6,'Value', 0)
                            pc = S.pcLED3;
                            pl = S.plLED3;
                            maxAbs = S.MaxLED3;
                        end
                        if get(handles.radiobutton6,'Value') == 1
                            set(handles.radiobutton1,'Value', 0)
                            set(handles.radiobutton2,'Value', 0)
                            set(handles.radiobutton5,'Value', 0)
                            pc = S.pcLED4;
                            pl = S.plLED4;
                            maxAbs = S.MaxLED4;
                        end

                        if all(~isnan(pc) & ~isnan(maxAbs))
                            Abs = 0:maxAbs/10:maxAbs;
                            AbsLC = polyval(pc,Abs); % linearly calibrated Abs
                            pc = [];
                            X = Abs;   % original Abs
                            Y = AbsLC; % linearly calibrated Abs
                            figure('Position', [300 100 300 300])
                            plot(Abs, AbsLC, '--o')
                            xlabel('raw')
                            ylabel('linearly calibrated')
                            ConmMy = polyval(pl, AbsLC);
                            pl = [];
                            figure('Position', [0 100 300 300])
                            plot(AbsLC, ConmMy, '--o') % linearly calibrated Abs vs Concentration in mM
                            grid on
                            grid minor
                            xlabel('Intensity (a. u.)')
                            ylabel('Concentration (mM)')
                            title('Calibrated system')
                            currentdatetime = datestr(datetime('now'), 'yyyy-mm-dd HH.MM.SS');
                            fidlinfitcsv = fopen([currentdatetime ' linear fit data.csv'], 'w');
                            [rcalx ccalx] = size(AbsLC);
                            for i = 1:ccalx
                                fprintf(fidlinfitcsv, '%d, %d\n', AbsLC(i), ConmMy(i));   % concentration to be calibrated (x) with measured value (y)
                            end
                            msgbox('linear fit saved');
                        end
                    end % if exist
                end % try button

                if get(handles.togglebutton11,'Value') == 1 % run button
                    set(handles.radiobutton4,'Value', 0)    % plot button
                    if ~isappdata(handles.output,'tRunStart')
                        setappdata(handles.output,'tRunStart', tic);
                    end

                    if ( get(handles.radiobutton13,'Value')==1 && ...
                            isappdata(handles.output,'emuRunning') && getappdata(handles.output,'emuRunning')==1 && ...
                            isappdata(handles.output,'emuCon') ) || ...
                            ( get(handles.radiobutton13,'Value')==0 && ...
                            all(~isnan(Zled1)) && all(~isnan(Zled2)) && all(~isnan(Zled3)) && all(~isnan(Zled4)) )

                        susl  = round(fd * str2double(get(handles.edit35, 'String'))); % sustaining data length
                        mavel = round(fd * str2double(get(handles.edit36, 'String'))); % moving average data length

                        offlineEmu = (get(handles.radiobutton13,'Value')==1 && isappdata(handles.output,'emuRunning') && getappdata(handles.output,'emuRunning')==1 && isappdata(handles.output,'emuCon'));

                        if ~offlineEmu
                            maxlt1 = str2double(get(handles.edit50, 'String')); % maximum value of last time
                            maxlt = maxlt1;
                            pc = pcLED1;
                            pl = plLED1;
                            V0 = Zled1;
                            V  = V1;
                            if all(~isnan(pc)) && all(~isnan(pl)) && all(~isnan(V0)) && all(~isnan(V))
                                Abs = log10(V0/V);
                                AbsLC = polyval(pc,Abs); % linearly calibrated Abs
                                Con = polyval(pl,AbsLC);
                                perct = 100*Con/maxlt;
                                perct1 = perct;
                                Con1 = Con;
                                CLED1 = [CLED1; Con];
                                PLED1 = [PLED1; perct];
                                tCLED(end+1,1) = toc(getappdata(handles.output,'tRunStart'));
                                set(handles.edit19, 'String', num2str(round(Con, 3, 'significant')))
                                set(handles.edit18, 'String', num2str(round(perct, 3, 'significant')))
                            end

                            maxlt2 = str2double(get(handles.edit51, 'String')); % maximum value of last time
                            maxlt = maxlt2;
                            pc = pcLED2;
                            pl = plLED2;
                            V0 = Zled2;
                            V  = V2;
                            if all(~isnan(pc)) && all(~isnan(pl)) && all(~isnan(V0)) && all(~isnan(V))
                                Abs = log10(V0/V);
                                AbsLC = polyval(pc,Abs); % linearly calibrated Abs
                                Con = polyval(pl,AbsLC);
                                perct = 100*Con/maxlt;
                                perct2 = perct;
                                Con2 = Con;
                                CLED2 = [CLED2; Con];
                                PLED2 = [PLED2; perct];
                                set(handles.edit38, 'String', num2str(round(Con, 3, 'significant')))
                                set(handles.edit37, 'String', num2str(round(perct, 3, 'significant')))
                            end

                            maxlt3 = str2double(get(handles.edit52, 'String')); % maximum value of last time
                            maxlt = maxlt3;
                            pc = pcLED3;
                            pl = plLED3;
                            V0 = Zled3;
                            V  = V3;
                            if all(~isnan(pc)) && all(~isnan(pl)) && all(~isnan(V0)) && all(~isnan(V))
                                Abs = log10(V0/V);
                                AbsLC = polyval(pc,Abs); % linearly calibrated Abs
                                Con = polyval(pl,AbsLC);
                                perct = 100*Con/maxlt;
                                perct3 = perct;
                                Con3 = Con;
                                CLED3 = [CLED3; Con];
                                PLED3 = [PLED3; perct];
                                set(handles.edit40, 'String', num2str(round(Con, 3, 'significant')))
                                set(handles.edit39, 'String', num2str(round(perct, 3, 'significant')))
                            end

                            maxlt4 = str2double(get(handles.edit53, 'String')); % maximum value of last time
                            maxlt = maxlt4;
                            pc = pcLED4;
                            pl = plLED4;
                            V0 = Zled4;
                            V  = V4;
                            if all(~isnan(pc)) && all(~isnan(pl)) && all(~isnan(V0)) && all(~isnan(V))
                                Abs = log10(V0/V);
                                AbsLC = polyval(pc,Abs); % linearly calibrated Abs
                                Con = polyval(pl,AbsLC);
                                perct = 100*Con/maxlt;
                                perct4 = perct;
                                Con4 = Con;
                                CLED4 = [CLED4; Con];
                                PLED4 = [PLED4; perct];
                                set(handles.edit42, 'String', num2str(round(Con, 3, 'significant')))
                                set(handles.edit41, 'String', num2str(round(perct, 3, 'significant')))
                            end
                        else % is emuRunning

                            emuCon = getappdata(handles.output,'emuCon');
                            if numel(emuCon) >= 4
                                Con1 = emuCon(1); Con2 = emuCon(2); Con3 = emuCon(3); Con4 = emuCon(4);

                                maxlt = str2double(get(handles.edit50,'String')); perct1 = 100*Con1/maxlt; maxlt1 = maxlt;
                                maxlt = str2double(get(handles.edit51,'String')); perct2 = 100*Con2/maxlt; maxlt2 = maxlt;
                                maxlt = str2double(get(handles.edit52,'String')); perct3 = 100*Con3/maxlt; maxlt3 = maxlt;
                                maxlt = str2double(get(handles.edit53,'String')); perct4 = 100*Con4/maxlt; maxlt4 = maxlt;

                                CLED1 = [CLED1; Con1]; PLED1 = [PLED1; perct1];
                                CLED2 = [CLED2; Con2]; PLED2 = [PLED2; perct2];
                                CLED3 = [CLED3; Con3]; PLED3 = [PLED3; perct3];
                                CLED4 = [CLED4; Con4]; PLED4 = [PLED4; perct4];

                                tCLED(end+1,1) = getappdata(handles.output,'emuTime');

                                set(handles.edit19,'String', num2str(round(Con1, 3, 'significant')));
                                set(handles.edit18,'String', num2str(round(perct1, 3, 'significant')));
                                set(handles.edit38,'String', num2str(round(Con2, 3, 'significant')));
                                set(handles.edit37,'String', num2str(round(perct2, 3, 'significant')));
                                set(handles.edit40,'String', num2str(round(Con3, 3, 'significant')));
                                set(handles.edit39,'String', num2str(round(perct3, 3, 'significant')));
                                set(handles.edit42,'String', num2str(round(Con4, 3, 'significant')));
                                set(handles.edit41,'String', num2str(round(perct4, 3, 'significant')));
                            end
                        end

                        if exist('offlineEmu','var') && offlineEmu && isappdata(handles.output,'emuTime')
                            % Emulation mode: use emulate.csv time axis (col 1)
                            currentime = sprintf('%.3f', getappdata(handles.output,'emuTime'));
                        else
                            % Non-emulation: keep wall-clock time
                            currentime = datestr(datetime('now'), 'HH.MM.SS');
                        end
                        fprintf(fidcsv1, '%d, %d, %d, %d, %d, %d, %d, %d, %s\n', Con1, Con2, Con3, Con4, perct1, perct2, perct3, perct4, currentime);

                        [rCLED1 cCLED1] = size(CLED1);
                        len = min([numel(tCLED), numel(CLED1), numel(CLED2), numel(CLED3), numel(CLED4)]);  % Determine a common length for all four channels
                        if len > 0
                            % --- force all CLEDs to be column vectors of same length ---
                            t = tCLED(1:len);
                            t = t(:);          % force into column vector
                            y1 = CLED1(1:len);
                            y1 = y1(:);
                            y2 = CLED2(1:len);
                            y2 = y2(:);
                            y3 = CLED3(1:len);
                            y3 = y3(:);
                            y4 = CLED4(1:len);
                            y4 = y4(:);
                            % --- update lines in Figure 3 ---
                            set(handles.hPlot11,'Parent',handles.ax3,'XData',t,'YData',y1);
                            set(handles.hPlot12,'Parent',handles.ax3,'XData',t,'YData',y2);
                            set(handles.hPlot13,'Parent',handles.ax3,'XData',t,'YData',y3);
                            set(handles.hPlot14,'Parent',handles.ax3,'XData',t,'YData',y4);
                            drawnow limitrate nocallbacks

                            % --- update x-limits only if there are at least 2 points ---
                            if len >= 2
                                if len > dispdnr
                                    xlim(handles.ax3, [t(len-dispdnr+1), t(len)]);
                                else
                                    xlim(handles.ax3, [t(1), t(end)]);
                                end
                            end
                        end

                        if rCLED1 > susl
                            tCLED(1) = [];
                            CLED1(1) = [];
                            CLED2(1) = [];
                            CLED3(1) = [];
                            CLED4(1) = [];
                            PLED1(1) = [];
                            PLED2(1) = [];
                            PLED3(1) = [];
                            PLED4(1) = [];
                            mCLED1 = mean(CLED1); % mean of concentration LED1
                            mCLED2 = mean(CLED2); % mean of concentration LED2
                            mCLED3 = mean(CLED3); % mean of concentration LED3
                            mCLED4 = mean(CLED4); % mean of concentration LED4
                            mPLED1 = mean(PLED1); % mean of percentage LED1
                            mPLED2 = mean(PLED2); % mean of percentage LED2
                            mPLED3 = mean(PLED3); % mean of percentage LED3
                            mPLED4 = mean(PLED4); % mean of percentage LED4

                            maCLED1 = movmean(CLED1, mavel); % moving average
                            maCLED2 = movmean(CLED2, mavel);
                            maCLED3 = movmean(CLED3, mavel);
                            maCLED4 = movmean(CLED4, mavel);

                            maPLED1 = movmean(PLED1, mavel); % moving average
                            maPLED2 = movmean(PLED2, mavel);
                            maPLED3 = movmean(PLED3, mavel);
                            maPLED4 = movmean(PLED4, mavel);

                            thre1 = str2double(get(handles.edit44, 'String'));
                            thre2 = str2double(get(handles.edit45, 'String'));
                            thre3 = str2double(get(handles.edit46, 'String'));
                            thre4 = str2double(get(handles.edit47, 'String'));

                            pass1 = 0;  % pass or not, channel one
                            passv1 = 0; % pass the criteria or not
                            if get(handles.radiobutton12,'Value') == 0     % pass button off
                                pass1 = 1;
                                if get(handles.radiobutton14,'Value') == 1 % the > of ch1
                                    if all(maPLED1 >= thre1)
                                        passv1 = 1; % pass the criteria
                                    end
                                else                                       % the < of ch1
                                    if all(maPLED1 <= thre1)
                                        passv1 = 1;% pass the criteria
                                    end
                                end
                            else
                                if get(handles.radiobutton14,'Value') == 1 % pass button on
                                    if all(maPLED1 >= thre1)
                                        pass1 = 1;
                                        passv1 = 1; % pass value
                                    end
                                else
                                    if all(maPLED1 <= thre1)
                                        pass1 = 1;
                                        passv1 = 1; % pass value
                                    end
                                end
                            end

                            pass2 = 0;
                            passv2 = 0; % pass value
                            if get(handles.radiobutton22,'Value') == 0
                                pass2 = 1;
                                if get(handles.radiobutton16,'Value') == 1
                                    if all(maPLED2 >= thre2)
                                        passv2 = 1;
                                    end
                                else
                                    if all(maPLED2 <= thre2)
                                        passv2 = 1;
                                    end
                                end
                            else
                                if get(handles.radiobutton16,'Value') == 1
                                    if all(maPLED2 >= thre2)
                                        pass2 = 1;
                                        passv2 = 1;
                                    end
                                else
                                    if all(maPLED2 <= thre2)
                                        pass2 = 1;
                                        passv2 = 1;
                                    end
                                end
                            end

                            pass3 = 0;
                            passv3 = 0;
                            if get(handles.radiobutton23,'Value') == 0
                                pass3 = 1;
                                if get(handles.radiobutton18,'Value') == 1
                                    if all(maPLED3 >= thre3)
                                        passv3 = 1;
                                    end
                                else
                                    if all(maPLED3 <= thre3)
                                        passv3 = 1;
                                    end
                                end
                            else
                                if get(handles.radiobutton18,'Value') == 1
                                    if all(maPLED3 >= thre3)
                                        pass3 = 1;
                                        passv3 = 1;
                                    end
                                else
                                    if all(maPLED3 <= thre3)
                                        pass3 = 1;
                                        passv3 = 1;
                                    end
                                end
                            end

                            pass4 = 0;
                            passv4 = 0;
                            if get(handles.radiobutton24,'Value') == 0
                                pass4 = 1;
                                if get(handles.radiobutton20,'Value') == 1
                                    if all(maPLED4 >= thre4)
                                        passv4 = 1;
                                    end
                                else
                                    if all(maPLED4 <= thre4)
                                        passv4 = 1;
                                    end
                                end
                            else
                                if get(handles.radiobutton20,'Value') == 1
                                    if all(maPLED4 >= thre4)
                                        pass4 = 1;
                                        passv4 = 1;
                                    end
                                else
                                    if all(maPLED4 <= thre4)
                                        pass4 = 1;
                                        passv4 = 1;
                                    end
                                end
                            end

                            % at least one of the four pass buttons is on
                            if get(handles.radiobutton12,'Value') == 1 || get(handles.radiobutton22,'Value') == 1 || get(handles.radiobutton23,'Value') == 1 || get(handles.radiobutton24,'Value') == 1
                                if pass1 == 1 && pass2 == 1 && pass3 == 1 && pass4 == 1 % all four channels passed
                                    tCLED  = [];
                                    CLED1 = []; % reset arrays so sustaining length must be reached again
                                    CLED2 = [];
                                    CLED3 = [];
                                    CLED4 = [];
                                    PLED1 = [];
                                    PLED2 = [];
                                    PLED3 = [];
                                    PLED4 = [];

                                    if get(handles.radiobutton14,'Value') == 1 % > button on
                                        set(handles.edit50, 'String', num2str(round(maxlt1*thre1/100, 4, 'significant')))
                                    end
                                    if get(handles.radiobutton16,'Value') == 1 % > button on
                                        set(handles.edit51, 'String', num2str(round(maxlt2*thre2/100, 4, 'significant')))
                                    end
                                    if get(handles.radiobutton18,'Value') == 1 % > button on
                                        set(handles.edit52, 'String', num2str(round(maxlt3*thre3/100, 4, 'significant')))
                                    end
                                    if get(handles.radiobutton20,'Value') == 1 % > button on
                                        set(handles.edit53, 'String', num2str(round(maxlt4*thre4/100, 4, 'significant')))
                                    end

                                    fprintf(fidcsv2, '%d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %s\n', passv1, passv2, passv3, passv4, mCLED1, mCLED2, mCLED3, mCLED4, mPLED1, mPLED2, mPLED3, mPLED4, currentime);
                                    fidcsvpass = fopen(['pass.csv'], 'w');
                                    fprintf(fidcsvpass, '%d, %d, %d, %d\n', passv1, passv2, passv3, passv4);
                                    fclose(fidcsvpass);
                                    passcount = passcount + 1;
                                    set(handles.edit54, 'String', num2str(passcount))
                                end
                            end
                        end
                    else
                        msgbox('please zero!');
                    end
                end % run button

                % --- AO status indicator: blink green when OK, grey on failure ---
                if exist('oSession', 'var')
                    ud = oSession.UserData;
                    hasErrFlag = isstruct(ud) && isfield(ud, 'errFlag') && ud.errFlag;

                    if hasErrFlag || ~oSession.IsRunning
                        % AO failed: turn indicator grey (no blinking)
                        if isfield(handles, 'aoStatus') && ishghandle(handles.aoStatus)
                            set(handles.aoStatus, 'BackgroundColor', [0.7 0.7 0.7]);
                        end
                    else
                        % AO healthy: blink green
                        if isfield(handles, 'aoStatus') && ishghandle(handles.aoStatus)
                            blinkOn = getappdata(handles.output, 'aoBlinkOn');
                            if isempty(blinkOn)
                                blinkOn = false;
                            end
                            blinkOn = ~blinkOn;  % toggle state
                            setappdata(handles.output, 'aoBlinkOn', blinkOn);

                            if blinkOn
                                set(handles.aoStatus, 'BackgroundColor', [0 1 0]);      % bright
                            else
                                set(handles.aoStatus, 'BackgroundColor', [0.6 1 0.6]);  % light
                            end
                        end
                    end
                end
            else
                pause(0.001); % idle sleep so CPU stays low
            end
        end % while loop, live button

        if get(handles.radiobutton13,'Value') == 0 % offline
            if iSession.IsRunning
                iSession.stop();
                pause(0.2);
                delete(ih);
            end
            if oSession.IsRunning
                stop(oSession);
                pause(0.2);
                delete(oh);
            end

            % zero the output
            if ~exist('oh','var') || isempty(oh) || ~isvalid(oh)
                oh = addlistener(oSession, 'DataRequired', @(src,event) queueOutputData(src, odatazero));
            end
            queueOutputData(oSession, odatazero);
            prepare(oSession);
            oSession.startBackground();
            oSession.stop();
            delete(oh);
        end
    end % live button

    if get(handles.togglebutton5,'Value') == 1 && get(handles.radiobutton13,'Value') == 0 % save button, but not offline
        set(handles.togglebutton5,'Value', 0)
        % val2 = get(handles.edit2, 'String');
        % val3 = get(handles.edit3, 'String');
        val4 = get(handles.edit4, 'String');
        val5 = get(handles.edit5, 'String');
        val6 = get(handles.edit6, 'String');
        val7 = get(handles.edit7, 'String');
        % val21 = get(handles.edit21, 'String');
        % val22 = get(handles.edit22, 'String');
        val27 = get(handles.edit27, 'String');
        val28 = get(handles.edit28, 'String');
        val29 = get(handles.edit29, 'String');
        val30 = get(handles.edit30, 'String');
        if ischar(val4) && ischar(val5) && ischar(val6) && ischar(val7) && ischar(val27) && ischar(val28) && ischar(val29) && ischar(val30)
            save('settings.mat', 'val4', 'val5', 'val6', 'val7', 'val27', 'val28', 'val29', 'val30', '-append');
            msgbox('Values saved');
        end
    end % save button
end % I/O button

if get(handles.togglebutton1,'Value') == 0 && closeCount == 1  % I/O button
    if get(handles.radiobutton13,'Value') == 0 % not offline
        release(oSession)
        release(iSession)
    end
    fclose('all');
    close all
end

function uvpat_emuload(handles)
% Open a file picker GUI and load emulation CSV.
% CSV format: col1=time(s), col2..5 = concentrations for ch1..ch4 (mM)

[file, path] = uigetfile({'*.csv','CSV files (*.csv)'}, 'Select emulation CSV (time, ch1..ch4)');
if isequal(file,0)
    return;
end

fullFile = fullfile(path, file);
try
    emu = readmatrix(fullFile);
catch
    errordlg('Failed to read CSV. Please ensure it is a numeric CSV file.');
    return;
end

if isempty(emu) || size(emu,2) < 5
    errordlg('CSV must have at least 5 columns: time, ch1, ch2, ch3, ch4');
    return;
end

setappdata(handles.output,'emuFile', fullFile);
setappdata(handles.output,'emuData', emu);
setappdata(handles.output,'emuIdx', 1);

% Clear any running state (user must click "emulate" to start)
setappdata(handles.output,'emuRunning', 0);
if isappdata(handles.output,'emuLastTick'), rmappdata(handles.output,'emuLastTick'); end
if isappdata(handles.output,'emuT0'),       rmappdata(handles.output,'emuT0');       end
if isappdata(handles.output,'emuCon'),      rmappdata(handles.output,'emuCon');      end

msgbox(['Loaded emulation CSV:' newline file]);

function uvpat_emutoggle(hObject, handles)
% Start/stop emulation (offline mode)

if get(handles.radiobutton13,'Value') ~= 1
    errordlg('Please enable OFFLINE first.');
    set(hObject,'Value',0);
    return;
end

if ~isappdata(handles.output,'emuData') || isempty(getappdata(handles.output,'emuData'))
    errordlg('Please click "load csv" first to load emulate.csv (time, ch1..ch4).');
    set(hObject,'Value',0);
    return;
end

v = get(hObject,'Value');
if v == 1
    % start
    setappdata(handles.output,'emuRunning', 1);
    setappdata(handles.output,'emuIdx', 1);
    setappdata(handles.output,'emuT0', tic);
    setappdata(handles.output,'emuLastTick', tic);
    setappdata(handles.output,'emuForce', true);
else
    % stop
    setappdata(handles.output,'emuRunning', 0);
end

function [c1,c2,c3,c4,tCsv,ok] = emulateGetCon(handles)
% Return next emulated concentrations using sequential rows of emulate.csv.
% Column 1 = time axis (tCsv), columns 2..5 = ch1..ch4.

ok  = false;
c1  = NaN; c2 = NaN; c3 = NaN; c4 = NaN;
tCsv = NaN;

if ~isappdata(handles.output,'emuData'), return; end
emu = getappdata(handles.output,'emuData');

% Expect at least 5 columns: [time ch1 ch2 ch3 ch4]
if isempty(emu) || size(emu,2) < 5, return; end

n = size(emu,1);

% Current row index (1-based)
idx = 1;
if isappdata(handles.output,'emuIdx')
    idx = getappdata(handles.output,'emuIdx');
end

% End of file
if idx > n
    ok = false;
    return;
end

% Read current row
tCsv = emu(idx,1);
c1   = emu(idx,2);
c2   = emu(idx,3);
c3   = emu(idx,4);
c4   = emu(idx,5);
ok   = true;

% Advance to next row for next tick
setappdata(handles.output,'emuIdx', idx + 1);

function handleDaqError(src, event)
fprintf('Spot it, NI output failure!\n');
errMsg = '';
if isstruct(event) && isfield(event, 'ErrorMessage')
    errMsg = event.ErrorMessage;
elseif isobject(event) && isprop(event, 'ErrorMessage')
    errMsg = event.ErrorMessage;
end
if ~isempty(errMsg)
    fprintf('DAQmx says: %s\n', errMsg);
end

if ~isempty(src) && isprop(src, 'UserData')
    ud = src.UserData;
    if ~isstruct(ud)
        ud = struct();
    end
    ud.errFlag = true;
    ud.errMsg = errMsg;
    src.UserData = ud;
end

function cleanupGUIAxes(handles)
if ~isfield(handles, 'figure1') || ~ishandle(handles.figure1)
    return;
end

axAll = findall(handles.figure1, 'Type', 'axes');

% keep = GUI axes you actually want to keep
keep = [];
if isfield(handles, 'axes1') && ishandle(handles.axes1)
    keep = handles.axes1;
end

axToDelete = setdiff(axAll, keep);
delete(axToDelete);

function y = nice125(x)
candidates = [1 2 5 10];
[~, idx] = min(abs(x - candidates));
y = candidates(idx);

% Create AO status indicator: blinks red when AO is OK, grey on failure
handles.aoStatus = uicontrol('Parent', hObject, ...
    'Style', 'text', ...
    'String', '  ', ...
    'Units', 'pixels', ...
    'Position', [416 155 12 12], ...        % [x y width height] in pixels
    'BackgroundColor', [0.7 0.7 0.7], ...   % start as grey (idle)
    'ForegroundColor', [1 1 1], ...
    'FontWeight', 'bold');

% store blink state on the main figure
setappdata(hObject, 'aoBlinkOn', false);

% --- GUI lockout: prevent main UVPAT figure being used as plot target ---
set(hObject, 'HandleVisibility', 'callback'); % only callbacks can see it
set(hObject, 'IntegerHandle', 'off');         % it won't become figure(1), etc.
set(hObject, 'NextPlot', 'new');              % any stray plot -> new figure
% --- end GUI lockout ---

guidata(hObject, handles);

function varargout = UVPAT_OutputFcn(hObject, eventdata, handles)
varargout{1} = handles.output;
function edit1_Callback(hObject, eventdata, handles)
function edit1_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit2_Callback(hObject, eventdata, handles)
function edit2_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit3_Callback(hObject, eventdata, handles)
function edit3_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit4_Callback(hObject, eventdata, handles)
function edit4_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit5_Callback(hObject, eventdata, handles)
function edit5_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit6_Callback(hObject, eventdata, handles)
function edit6_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit7_Callback(hObject, eventdata, handles)
function edit7_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit8_Callback(hObject, eventdata, handles)
function edit8_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit9_Callback(hObject, eventdata, handles)
function edit9_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit10_Callback(hObject, eventdata, handles)
function edit10_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit11_Callback(hObject, eventdata, handles)
function edit11_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit12_Callback(hObject, eventdata, handles)
function edit12_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit13_Callback(hObject, eventdata, handles)
function edit13_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit14_Callback(hObject, eventdata, handles)
function edit14_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit15_Callback(hObject, eventdata, handles)
function edit15_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit16_Callback(hObject, eventdata, handles)
function edit16_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit17_Callback(hObject, eventdata, handles)
function edit17_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit18_Callback(hObject, eventdata, handles)
function edit18_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit19_Callback(hObject, eventdata, handles)
function edit19_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit20_Callback(hObject, eventdata, handles)
function edit20_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit21_Callback(hObject, eventdata, handles)
function edit21_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit22_Callback(hObject, eventdata, handles)
function edit22_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit23_Callback(hObject, eventdata, handles)
function edit23_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit24_Callback(hObject, eventdata, handles)
function edit24_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit25_Callback(hObject, eventdata, handles)
function edit25_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit26_Callback(hObject, eventdata, handles)
function edit26_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit27_Callback(hObject, eventdata, handles)
function edit27_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit28_Callback(hObject, eventdata, handles)
function edit28_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit29_Callback(hObject, eventdata, handles)
function edit29_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit30_Callback(hObject, eventdata, handles)
function edit30_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit31_Callback(hObject, eventdata, handles)
function edit31_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit32_Callback(hObject, eventdata, handles)
function edit32_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit33_Callback(hObject, eventdata, handles)
function edit33_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit34_Callback(hObject, eventdata, handles)
function edit34_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit35_Callback(hObject, eventdata, handles)
function edit35_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit36_Callback(hObject, eventdata, handles)
function edit36_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function edit37_Callback(hObject, eventdata, handles)
function edit37_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit38_Callback(hObject, eventdata, handles)
function edit38_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit39_Callback(hObject, eventdata, handles)
function edit39_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit40_Callback(hObject, eventdata, handles)
function edit40_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit41_Callback(hObject, eventdata, handles)
function edit41_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit42_Callback(hObject, eventdata, handles)
function edit42_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit43_Callback(hObject, eventdata, handles)
function edit43_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit44_Callback(hObject, eventdata, handles)
function edit44_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit45_Callback(hObject, eventdata, handles)
function edit45_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit46_Callback(hObject, eventdata, handles)
function edit46_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit47_Callback(hObject, eventdata, handles)
function edit47_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit48_Callback(hObject, eventdata, handles)
function edit48_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit49_Callback(hObject, eventdata, handles)
function edit49_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit50_Callback(hObject, eventdata, handles)
function edit50_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit51_Callback(hObject, eventdata, handles)
function edit51_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit52_Callback(hObject, eventdata, handles)
function edit52_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit53_Callback(hObject, eventdata, handles)
function edit53_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit54_Callback(hObject, eventdata, handles)
function edit54_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit55_Callback(hObject, eventdata, handles)
function edit55_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit56_Callback(hObject, eventdata, handles)
function edit56_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
function edit57_Callback(hObject, eventdata, handles)
function edit57_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function radiobutton1_Callback(hObject, eventdata, handles)
function radiobutton2_Callback(hObject, eventdata, handles)
function radiobutton4_Callback(hObject, eventdata, handles)
function radiobutton5_Callback(hObject, eventdata, handles)
function radiobutton6_Callback(hObject, eventdata, handles)
function radiobutton12_Callback(hObject, eventdata, handles) % pass
function radiobutton13_Callback(hObject, eventdata, handles) % offline
function radiobutton14_Callback(hObject, eventdata, handles)
if get(hObject, 'Value') == 1
    set(hObject, 'String', '>');
else
    set(hObject, 'String', '<');
end

function radiobutton15_Callback(hObject, eventdata, handles)
function radiobutton16_Callback(hObject, eventdata, handles)
if get(hObject, 'Value') == 1
    set(hObject, 'String', '>');
else
    set(hObject, 'String', '<');
end
function radiobutton17_Callback(hObject, eventdata, handles)
function radiobutton18_Callback(hObject, eventdata, handles)
if get(hObject, 'Value') == 1
    set(hObject, 'String', '>');
else
    set(hObject, 'String', '<');
end
function radiobutton19_Callback(hObject, eventdata, handles)
function radiobutton20_Callback(hObject, eventdata, handles)
if get(hObject, 'Value') == 1
    set(hObject, 'String', '>');
else
    set(hObject, 'String', '<');
end
function radiobutton21_Callback(hObject, eventdata, handles)
function radiobutton22_Callback(hObject, eventdata, handles)
function radiobutton23_Callback(hObject, eventdata, handles)
function radiobutton24_Callback(hObject, eventdata, handles)
function radiobutton25_Callback(hObject, eventdata, handles)
function radiobutton26_Callback(hObject, eventdata, handles)
function togglebutton2_Callback(hObject, eventdata, handles)
function togglebutton3_Callback(hObject, eventdata, handles)
function togglebutton4_Callback(hObject, eventdata, handles)
function togglebutton5_Callback(hObject, eventdata, handles) % save button
function togglebutton6_Callback(hObject, eventdata, handles)
function togglebutton7_Callback(hObject, eventdata, handles)
function togglebutton8_Callback(hObject, eventdata, handles)
function togglebutton9_Callback(hObject, eventdata, handles)
function togglebutton10_Callback(hObject, eventdata, handles)
function togglebutton11_Callback(hObject, eventdata, handles)
function togglebutton12_Callback(hObject, eventdata, handles)
function togglebutton13_Callback(hObject, eventdata, handles)
% Top-right button (normally "emulate"). Dispatch by button label text so
% even if UVPAT.fig wiring is swapped, the correct action happens.

btn = lower(string(get(hObject,'String')));
if contains(btn,"load")
    uvpat_emuload(handles);
elseif contains(btn,"emul")
    uvpat_emutoggle(hObject, handles);
else
    % fallback: togglebutton13 is expected to be emulate
    uvpat_emutoggle(hObject, handles);
end

function togglebutton14_Callback(hObject, eventdata, handles)
% Top-right button (normally "load csv"). Dispatch by label text.

btn = lower(string(get(hObject,'String')));
if contains(btn,"emul")
    uvpat_emutoggle(hObject, handles);
elseif contains(btn,"load")
    uvpat_emuload(handles);
else
    % fallback: togglebutton14 is expected to be load csv
    uvpat_emuload(handles);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function togglebutton1_Callback(hObject, eventdata, handles)
closeCount = 0;
if get(handles.togglebutton1,'Value') == 1 % I/O button
    closeCount = 1;
    passcount = 0;
    Path = [get(handles.edit1,'String') '\'];
    cd(Path);
    daqreset;     % Clear previous DAQ sessions
    fi = 50000;   % Hz, NI 9239 Sampling Rate 50 kHZ
    fd = str2double(get(handles.edit48,'String')); % Hz, refresh rate, data dumping frequency
    fd = nice125(fd);                              % snap to 1, 2, 5, or 10
    set(handles.edit48,'String', num2str(fd));
    fo = 10240;   % Hz, NI 9260 Output scanning Rate
    accX = fd*2;  % accumulation times of data to be processed
    fm = 500;     % Hz, modulating frequency of lock in
    op360dnr  = round(fo/fm); % output channel, data points number of 360 degree phase
    op90dnr   = round(0.25*op360dnr); % output channel, data points number of 90 degree phase
    ip360dnr  = round(fi/fm); % input channel, data points number of 360 degree phase
    dispdnr   = ip360dnr * 2; % data number to display in plotting

    % --- Create real fig1 ---
    handles.fig1 = figure('Name','Figure 1','WindowState','minimized');
    set(handles.fig1,'defaultLegendAutoUpdate','off');
    handles.ax1 = axes('Parent',handles.fig1);
    hold(handles.ax1,'on');
    handles.hPlot1 = plot(handles.ax1,NaN,NaN,'b');
    handles.hPlot2 = plot(handles.ax1,NaN,NaN,'r');
    handles.hPlot3 = plot(handles.ax1,NaN,NaN,'--b');
    handles.hPlot4 = plot(handles.ax1,NaN,NaN,'--r');
    hold(handles.ax1,'off');
    xlabel(handles.ax1,'Time (s)');
    ylabel(handles.ax1,'Intensity (a.u.)');
    title(handles.ax1,['Data displaying ' num2str(dispdnr) ' points']);
    legend(handles.ax1,'ch1','ch2','ch3','ch4');
    grid(handles.ax1,'on');

    handles.fig2 = figure('Name','Figure 2','WindowState','minimized'); % calibration

    handles.fig3 = figure('Name','Figure 3','WindowState','minimized');
    set(handles.fig3,'defaultLegendAutoUpdate','off');
    handles.ax3 = axes('Parent', handles.fig3);
    hold(handles.ax3,'on');
    handles.hPlot11 = plot(handles.ax3,NaN,NaN,'b');
    handles.hPlot12 = plot(handles.ax3,NaN,NaN,'r');
    handles.hPlot13 = plot(handles.ax3,NaN,NaN,'--b');
    handles.hPlot14 = plot(handles.ax3,NaN,NaN,'--r');
    xlabel(handles.ax3,'Time (s)');
    ylabel(handles.ax3,'mM');
    title(handles.ax3,'concentration');
    legend(handles.ax3,'ch1','ch2','ch3','ch4');
    grid(handles.ax3,'on');
    hold(handles.ax3,'off');

    guidata(hObject,handles);

    currentdatetime = datestr(datetime('now'), 'yyyy-mm-dd HH.MM.SS');
    fidcsv1 = fopen([currentdatetime ' concentration log.csv'], 'w');
    fidcsv2 = fopen([currentdatetime ' pass log.csv'], 'w');

    global timeBuffer dataBuffer V1buffer V2buffer V3buffer V4buffer V1 V2 V3 V4 SNRV1 SNRV2 SNRV3 SNRV4;
    timeBuffer = [];
    dataBuffer = [];
    V1buffer = [];
    V2buffer = [];
    V3buffer = [];
    V4buffer = [];
    V1  = [];
    V2  = [];
    V3  = [];
    V4  = [];
    SNRV1 = [];
    SNRV2 = [];
    SNRV3 = [];
    SNRV4 = [];

    if get(handles.radiobutton13,'Value') == 1 % offline button
        Zled1 =    0.1523;
        Zled2 =    0.0973;
        Zled3 =    0.1672;
        Zled4 =    0.1039;
        V1 =    0.1523;
        V2 =    0.0973;
        V3 =    0.1672;
        V4 =    0.1039;
    end
    if get(handles.radiobutton13,'Value') == 0 % not offline
        iSession = daq.createSession('ni'); % Create AI Session (NI 9239)
        addAnalogInputChannel(iSession, 'cDAQ1Mod1', 0, 'Voltage');
        addAnalogInputChannel(iSession, 'cDAQ1Mod1', 1, 'Voltage');
        addAnalogInputChannel(iSession, 'cDAQ1Mod1', 2, 'Voltage');
        addAnalogInputChannel(iSession, 'cDAQ1Mod1', 3, 'Voltage');
        iSession.Rate = fi;                               % sampling rate
        iSession.IsContinuous = true;                     % Enable continuous acquisition
        iSession.NotifyWhenDataAvailableExceeds = fi/fd;  % Collect data in fi/fd chunks
        oSession = daq.createSession('ni');
        o0 = addAnalogOutputChannel(oSession, 'cDAQ1Mod2', 0, 'Voltage');
        o1 = addAnalogOutputChannel(oSession, 'cDAQ1Mod2', 1, 'Voltage');
        o2 = addAnalogOutputChannel(oSession, 'cDAQ1Mod3', 0, 'Voltage');
        o3 = addAnalogOutputChannel(oSession, 'cDAQ1Mod3', 1, 'Voltage');
        oSession.Rate = fo;                 % Set output scan rate
        oSession.IsContinuous = true;       % Set AO to continuous mode

        % Initialize NI-DAQ error monitor for the AO session
        oSession.UserData.errFlag = false;
        oSession.UserData.errMsg  = '';

        % Listener that fires if NI-DAQmx reports an error on this session.
        if ~exist('ohError','var') || isempty(ohError) || ~isvalid(ohError)
            ohError = addlistener(oSession, 'ErrorOccurred', ...
                @(src,ev) handleDaqError(src, ev));
        end
    end
    t_o       = (1/fo:1/fo:256*op360dnr/fo)'; % at least 5120 points
    [tR, tC]  = size(t_o);              % tR = 5120, tC = 1
    azero     = zeros(tR, tC);
    odatazero = [azero azero azero azero]; % zero output
    calx = [];
    caly = [];
    pc = [];
    pl = [];
    V = [];
    mM = [];
    maxAbs = [];
    CLED1 = [];
    CLED2 = [];
    CLED3 = [];
    CLED4 = [];
    PLED1 = [];
    PLED2 = [];
    PLED3 = [];
    PLED4 = [];
    tCLED = [];
    ch1True = 0;
    ch2True = 0;
    ch3True = 0;
    ch4True = 0;

    if exist('settings.mat', 'file')
        S = load('settings.mat');
        if isfield(S, 'pcLED1')
            pcLED1 = S.pcLED1;
        end
        if isfield(S, 'plLED1')
            plLED1 = S.plLED1;
        end
        if isfield(S, 'MaxLED1')
            MaxLED1 = S.MaxLED1;
        end
        if isfield(S, 'pcLED2')
            pcLED2 = S.pcLED2;
        end
        if isfield(S, 'plLED2')
            plLED2 = S.plLED2;
        end
        if isfield(S, 'MaxLED2')
            MaxLED2 = S.MaxLED2;
        end
        if isfield(S, 'pcLED3')
            pcLED3 = S.pcLED3;
        end
        if isfield(S, 'plLED3')
            plLED3 = S.plLED3;
        end
        if isfield(S, 'MaxLED3')
            MaxLED3 = S.MaxLED3;
        end
        if isfield(S, 'pcLED4')
            pcLED4 = S.pcLED4;
        end
        if isfield(S, 'plLED4')
            plLED4 = S.plLED4;
        end
        if isfield(S, 'MaxLED4')
            MaxLED4 = S.MaxLED4;
        end
    end
end
