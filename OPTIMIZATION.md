# Lab 3 - optimized demo

## Run on Windows

1. Install Node.js 22 or later, open a terminal in this directory and run `npm ci`.
2. Run `run-optimized.cmd` (CPU, 4 inference threads), or `run-optimized.cmd dml` to try DirectML on Windows. In PowerShell use the commands below.
3. Open http://localhost:8080. Set the API URL to http://localhost:8080 if the browser remembers a Cloud URL. Click the connection check, open the camera and start continuous recognition.

```powershell
npm.cmd ci
.\run-optimized.cmd
# Stop with Ctrl+C before trying DirectML:
.\run-optimized.cmd dml
```

DirectML requires a compatible Windows GPU/driver and ONNX Runtime installation. The health endpoint reports `onnxruntime-directml-requested`, which is not proof every operator runs on GPU (CPU fallback is allowed). If startup fails, run the CPU command again. GPU inference was not tested on the user's machine.

## Changes

- Webcam requested at up to 640x480 and 30 FPS; capture also enforces the 640x480 bound while preserving aspect ratio.
- Recognition capped at 3 requests per second with one outstanding inference request. Slow inference may achieve fewer than 3 FPS.
- Reused capture canvas; JPEG starts at quality 0.75 and only retries if above the existing 300 KiB cap.
- Live camera is displayed separately from the last AI-annotated snapshot. Live video does not wait for inference. Snapshot bounding boxes remain aligned with the original captured frame.
- Automatic history/statistics polling limited to one refresh per 5 seconds, no overlapping refreshes. Manual refresh remains available. Every inference is still recorded by the original backend.
- CPU inference defaults to 4 threads; Docker and Render configuration request 4 as well. Render Free's actual CPU/RAM quota is unchanged; 4 threads may not improve Cloud latency.
- Both original ONNX models are included unchanged. Nano input shape [1,3,416,416]; Small [1,3,640,640]. Both have fixed batch 1, so batch 16 was deliberately not enabled. A new exported model and batch-aware pipeline would be required.
- No change to class labels, detection confidence, model weights, API response contract, CSV export or database schema.

## Render

Copy the changed files to your existing Git working tree (keep its .git folder and remote). Commit/push to the deployed branch. If Render dashboard has an explicit ORT_NUM_THREADS=1 override, change to 4 there. Keep ORT_PROVIDER=cpu on Render. No paid plan changes are required. Check /health and run a single-image test before continuous inference.

## Validation and limitations

Syntax checked with Node.js. Model input shape read from the original ONNX protobuf files. No runtime webcam, GPU, or latency benchmark performed in this environment. The original model selection tests expect API/UI model-selection wiring that was missing in the uploaded code; this optimization does not change that unrelated feature. Public API/database access security is unchanged. The package excludes node_modules, .git, .env and generated database/violation images; reinstall dependencies with npm ci and keep your own database backups.
