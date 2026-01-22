% 1. 파라미터 로드
load('mppt_params.mat'); 

% 2. ONNX 모델을 MATLAB 네트워크 객체로 변환
% (OutputLayerType은 회귀(regression) 문제이므로 regression 선택)
net = importONNXNetwork('mppt_model.onnx', ...
    'OutputLayerType', 'regression', ...
    'InputDataFormats', 'BC');