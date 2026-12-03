classdef MonoAudio < AudioFile
    properties (SetAccess = private)
        MaxAmplitude
        MeanAmplitude
    end

    methods
        function obj = MonoAudio(filePath)
            obj@AudioFile(filePath);
            obj.MaxAmplitude = max(abs(obj.AudioData));
            obj.MeanAmplitude = mean(abs(obj.AudioData));
        end

        function reportStr = getAnalysisReport(obj)
            baseInfo = obj.getBasicInfo();
            reportStr = sprintf('%s\nType: Mono (1 channel)\nMax Amplitude: %.4f\nMean Amplitude: %.4f', ...
                baseInfo, obj.MaxAmplitude, obj.MeanAmplitude);
        end
    end
end