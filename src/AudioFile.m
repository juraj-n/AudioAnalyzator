classdef AudioFile
    properties (SetAccess = protected)
        FilePath
        FileName
        SampleRate
        AudioData
        Duration
    end

    methods
        function obj = AudioFile(filePath)
            obj.FilePath = filePath;
            [~, name, ext] = fileparts(filePath);
            obj.FileName = [name, ext];

            [y, fs] = audioread(filePath);
            obj.AudioData = y;
            obj.SampleRate = fs;
            obj.Duration = size(y, 1) / fs;
        end

        function infoStr = getBasicInfo(obj)
            infoStr = sprintf('File: %s | Fs: %d Hz | Duration: %.2f s', ...
                obj.FileName, obj.SampleRate, obj.Duration);
        end
    end
end