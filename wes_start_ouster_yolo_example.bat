@echo off
setlocal

rem Example Windows launcher for the standalone Ouster YOLO script.
rem Adjust the PCAP path, model path, and options before using it.
rem   "C:\Users\Famnit\ws_python\ouster_yolo-detector\measurements\20260429_1538_OS-1-64-U02_122612000705.pcap" ^


rem cd /d "C:\Users\Famnit\ws_python\ouster_yolo-detector"
cd /d "C:\proj\lidar"

python ouster_yolo.py ^
  "C:\proj\lidar\measurements\test.pcap" ^
  --model yolo11n.pt ^
  --conf 0.25 ^
  --input-mode nearir ^
  --vertical-repeat-factor 2 ^
  --imgsz 1280 ^
  --nearir-studio-noise-suppression ^
  --nearir-studio-auto-levels ^
  --nearir-contrast-gain 1.0 ^
  --show

pause