classdef StereoAudio < AudioFile
    properties (SetAccess = private)
        LeftMax
        RightMax
        LeftMean
        RightMean
    end

    methods
        function obj = StereoAudio(filePath)
            obj@AudioFile(filePath);

            leftChannel = obj.AudioData(:, 1);
            rightChannel = obj.AudioData(:, 2);

            obj.LeftMax = max(abs(leftChannel));
            obj.RightMax = max(abs(rightChannel));
            obj.LeftMean = mean(abs(leftChannel));
            obj.RightMean = mean(abs(rightChannel));
        end

        function reportStr = getAnalysisReport(obj)
            baseInfo = obj.getBasicInfo();
            reportStr = sprintf(['%s\nType: Stereo (2 channels)\n', ...
                'Left Channel  -> Max: %.4f | Mean: %.4f\n', ...
                'Right Channel -> Max: %.4f | Mean: %.4f'], ...
                baseInfo, obj.LeftMax, obj.LeftMean, obj.RightMax, obj.RightMean);
        end
    end
end