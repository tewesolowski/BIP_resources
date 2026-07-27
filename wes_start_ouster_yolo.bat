@echo off
setlocal

rem Example Windows launcher for the standalone Ouster YOLO script.
rem Adjust the PCAP path, model path, and options before using it.
rem WES  "192.168.4.110" ^ ->   ".\measurements\test.pcap" ^ OR "C:\proj\lidar\measurements\test.pcap" ^

cd /d "C:\proj\lidar"

python ouster_yolo.py ^
  "C:\proj\lidar\measurements\test.pcap" ^
  --model yolo11n.pt ^
  --conf 0.25 ^
  --input-mode nearir ^
  --vertical-repeat-factor 3 ^
  --angular-fov-deg 340 ^
  --fov-center-deg 0 ^
  --seam-width 64 ^
  --imgsz 1280 ^
  --nearir-studio-noise-suppression ^
  --nearir-studio-auto-levels ^
  --nearir-low-percentile 1.0 ^
  --nearir-high-percentile 99.0 ^
  --nearir-contrast-gain 1.0 ^
  --show

pause
