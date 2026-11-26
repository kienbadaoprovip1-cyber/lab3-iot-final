@echo off
cd /d "%~dp0"
set "ORT_NUM_THREADS=4"
set "ORT_PROVIDER=cpu"
if /i "%~1"=="dml" set "ORT_PROVIDER=dml"
set "MODEL_BACKEND=yolo"
set "MODEL_FOLDER=model_yolo_nano"
set "EXECUTION_LOCATION=local"
set "PORT=8080"
call npm.cmd start
