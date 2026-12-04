classdef AudioAnalyzer
    methods
        function audioObj = loadAudioFile(~, filePath)
            if exist(filePath, 'file') ~= 2
                error('File does not exist.');
            end

            [y, ~] = audioread(filePath);
            numChannels = size(y, 2);

            if numChannels == 1
                audioObj = MonoAudio(filePath);
            elseif numChannels == 2
                audioObj = StereoAudio(filePath);
            else
                error('Unsupported number of channels.');
            end
        end

        function outFilePath = exportReport(~, audioObj, outputDir)
            if exist(outputDir, 'dir') ~= 7
                mkdir(outputDir);
            end

            [~, baseName, ~] = fileparts(audioObj.FileName);
            outFileName = [baseName, '_report.txt'];
            outFilePath = fullfile(outputDir, outFileName);

            counter = 1;
            while exist(outFilePath, 'file') == 2
                outFileName = sprintf('%s_report_%d.txt', baseName, counter);
                outFilePath = fullfile(outputDir, outFileName);
                counter = counter + 1;
            end

            fid = fopen(outFilePath, 'w');
            if fid == -1
                error('Cannot create report file.');
            end

            fprintf(fid, '%s\n', audioObj.getAnalysisReport());
            fclose(fid);
        end

        function aboveCount = countPeaksAbove(~, audioObj, threshold)
            data = abs(audioObj.AudioData(:));
            aboveCount = 0;
            for i = 1:length(data)
                if data(i) > threshold
                    aboveCount = aboveCount + 1;
                end
            end
        end
    end
end