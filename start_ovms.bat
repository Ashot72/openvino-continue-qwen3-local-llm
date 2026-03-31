@echo off
SETLOCAL EnableDelayedExpansion

SET "BASE_DIR=%~dp0"
SET "OVMS_ROOT=%BASE_DIR%ovms"

SET "HF_REPO_ID=OpenVINO/Qwen3-Coder-30B-A3B-Instruct-int4-ov"
SET "MODEL_FOLDER=Qwen3-Coder-30B-A3B-Instruct-int4-ov"
SET "MODEL_REPOSITORY=%BASE_DIR%model"
SET "MODEL_DIR=%MODEL_REPOSITORY%\%MODEL_FOLDER%"
SET "MODEL_NAME_OVMS=%MODEL_FOLDER%"
SET "REST_PORT=8000"
SET "TARGET_DEVICE=GPU"
SET "CACHE_DIR=%BASE_DIR%cache"
SET "CACHE_DIR_OVMS=%CACHE_DIR:\=/%"
SET "MOE_USE_MICRO_GEMM_PREFILL=0"
SET "TOOL_PARSER=qwen3coder"

cd /d "%BASE_DIR%"

if not exist "%OVMS_ROOT%" (
    echo ERROR: Missing folder: %OVMS_ROOT%
    echo Extract ovms_windows_python_on.zip so "ovms" sits next to this .bat under openvino\ovms\
    pause
    exit /b 1
)

if exist "%OVMS_ROOT%\setupvars.bat" (
    call "%OVMS_ROOT%\setupvars.bat"
)

SET "OVMS_EXE="
if exist "%OVMS_ROOT%\bin\ovms.exe" SET "OVMS_EXE=%OVMS_ROOT%\bin\ovms.exe"
if not defined OVMS_EXE if exist "%OVMS_ROOT%\ovms.exe" SET "OVMS_EXE=%OVMS_ROOT%\ovms.exe"
if not defined OVMS_EXE (
    echo ERROR: ovms.exe not found under %OVMS_ROOT%\bin or %OVMS_ROOT%
    pause
    exit /b 1
)

if not exist "%MODEL_REPOSITORY%" mkdir "%MODEL_REPOSITORY%"
if not exist "%MODEL_DIR%" mkdir "%MODEL_DIR%"

if not exist "%MODEL_DIR%\openvino_model.xml" (
    echo [Download] Model not found. Downloading from Hugging Face ^(large, may take a long time^)...
    echo   Into: %MODEL_DIR%
    echo.
    SET "PY_CMD="
    where python >nul 2>&1 && set "PY_CMD=python"
    if not defined PY_CMD (
        where py >nul 2>&1 || (
            echo ERROR: Install Python 3 and add it to PATH, then run this script again.
            pause
            exit /b 1
        )
        set "PY_CMD=py -3"
    )
    !PY_CMD! -m pip install --upgrade pip wheel setuptools
    if errorlevel 1 goto :dl_fail
    !PY_CMD! -m pip install "huggingface_hub[cli]>=0.23,<1.0"
    if errorlevel 1 goto :dl_fail
    !PY_CMD! -c "from huggingface_hub import snapshot_download; snapshot_download(repo_id='%HF_REPO_ID%', local_dir=r'%MODEL_DIR%', local_dir_use_symlinks=False)"
    if errorlevel 1 goto :dl_fail
    goto :dl_done
)
echo.
echo [OK] Model snapshot already present ^(openvino_model.xml^). Skipping download.
echo   %MODEL_DIR%
goto :after_dl

:dl_fail
echo ERROR: Download failed. If the repo needs auth: hf auth login
pause
exit /b 1

:dl_done
echo Download finished.
:after_dl

if not exist "%MODEL_DIR%\openvino_model.xml" (
    echo ERROR: openvino_model.xml still missing under:
    echo   %MODEL_DIR%
    pause
    exit /b 1
)

SET "HF_HUB_OFFLINE=1"
SET "TRANSFORMERS_OFFLINE=1"

if not exist "%CACHE_DIR%" mkdir "%CACHE_DIR%"

"%OVMS_EXE%" ^
  --source_model "%MODEL_FOLDER%" ^
  --model_name "%MODEL_NAME_OVMS%" ^
  --model_repository_path "%MODEL_REPOSITORY%" ^
  --rest_port %REST_PORT% ^
  --task text_generation ^
  --target_device %TARGET_DEVICE% ^
  --tool_parser %TOOL_PARSER% ^
  --cache_dir "%CACHE_DIR_OVMS%"

SET "ERR=!ERRORLEVEL!"
if !ERR! neq 0 (
    echo.
    echo ERROR: OVMS exited with code !ERR!.
    pause
    exit /b !ERR!
)

pause
