# CloudShare deployment files

Upload the parent ZIP to a CloudShare VM using the CloudShare Viewer File Upload feature, extract it, then serve the extracted folder.

## Windows PowerShell

Run `serve-windows.ps1` from the extracted `cloudshare` folder (or copy it to the website root). It starts Python's simple HTTP server on port 8000.

## Linux

Run:
```bash
python3 -m http.server 8000 --bind 0.0.0.0
```
from the website root.

Then enable CloudShare Web Access for the VM and expose a supported HTTP port. Check your region's supported port list in CloudShare documentation. The temporary Python server is for testing, not production hosting.
