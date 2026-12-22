# Southern Ohio Waterfowl HQ

A static, browser-based Ohio waterfowl scouting and public-land reference website.

## Quick start

Open `index.html` in a modern browser, or serve this folder over HTTP. The map, ODNR layers, weather and external links require an internet connection.

## Deploy on GitHub Pages

1. Create a new GitHub repository, for example `southern-ohio-waterfowl-hq`.
2. Upload **all files and folders in this package** to the repository root. `index.html` must be at the root.
3. Open the repository's **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**.
5. Select branch **main** and folder **/(root)**, then save.
6. Wait for the deployment to finish. GitHub will show the public site URL in the Pages section.

This package includes `.nojekyll` and a GitHub Actions workflow at `.github/workflows/pages.yml`. If you prefer the workflow deployment method, choose **GitHub Actions** under Settings → Pages.

Official guide: https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site

**Privacy:** GitHub Pages websites are public. Do not put passwords, private API keys, personal data, or database service-role keys in this repository.

## Use with CloudShare

CloudShare is a virtual lab environment. This package can be uploaded to a CloudShare Windows or Linux VM and served by a web server.

### Option A — Host the website in a CloudShare VM

1. Create or open a CloudShare environment with a Windows or Linux VM.
2. In the CloudShare Viewer, use **File Upload** to upload this ZIP to the VM. CloudShare documents Windows uploads in `C:\Uploads`; Linux uploads go to the admin user's home folder.
3. Extract the ZIP into a folder on the VM.
4. Start a web server from that folder. On a VM with Python installed, run:

   **Windows PowerShell**
   ```powershell
   cd C:\path\to\southern-ohio-waterfowl-hq
   py -m http.server 8000 --bind 0.0.0.0
   ```

   **Linux**
   ```bash
   cd /path/to/southern-ohio-waterfowl-hq
   python3 -m http.server 8000 --bind 0.0.0.0
   ```

5. In CloudShare, enable **Web Access** for that VM and configure an HTTP port supported by your CloudShare region. Port 8000 is listed for US East in CloudShare's current help article; supported ports vary by region.
6. Open the VM's **Web Access** URL. If CloudShare does not expose port 8000 in your region, use a supported port or configure IIS/nginx/Apache on a supported port.

CloudShare help:
- File upload: https://support.accelerate.cloudshare.com/help/article/38172218029841-Navigation
- Web Access: https://support.cloudshare.com/help/article/200701625-Connect-to-Your-Application-via-Web-Access

The Python command above is a simple test server, not a hardened production web server. For a public production deployment, use a properly configured web server with HTTPS and access controls.

### Option B — Show your GitHub Pages site inside CloudShare

After GitHub Pages is published, add its public URL as an **External URL** in the CloudShare Experience Editor. If the page does not display inside the CloudShare frame, choose **Open in a new browser tab**; some sites or browser policies block iframe embedding.

CloudShare help: https://support.accelerate.cloudshare.com/help/article/32839583703185-External-URL

## Current prototype limitations

- The website is a static frontend. Hunter accounts and shared community reports are not live until a Supabase project is configured and the frontend is connected to it.
- `supabase-schema.sql` is a starting database schema, not a deployed database. Never commit Supabase service-role keys.
- ODNR GIS services, access classifications, weather APIs, and migration resources are external dependencies. Availability and coverage can change.
- A green/open GIS classification is not legal permission to hunt. Always verify current property rules, season regulations, posted signs, closures, and permit conditions with ODNR.

## Included files

- `index.html` — website
- `supabase-schema.sql` — starter database schema
- `.nojekyll` — disables Jekyll processing for static publishing
- `.github/workflows/pages.yml` — GitHub Pages deployment workflow
- `cloudshare/` — CloudShare setup notes and launch scripts
