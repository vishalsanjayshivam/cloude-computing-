# Cloud-Based Digital Document Download Centre

Mini project for **Cloud Computing (M23BCS505B)**, V Semester B.E. in CSE (AI), MIT Mysore (Academic Year 2026–27).
**Student:** Vishal Sanjay Shivam (4MH24CA060, Sl. No. 56)

Hosts fictional sample departmental forms and manuals in organized folders on an **Nginx** web server running on **Ubuntu Linux** (22.04 / 24.04 LTS), ready for local Ubuntu or OpenStack DevStack VM deployment.

## Project Structure

```text
document-centre/
├── index.html
├── css/
│   └── style.css
├── documents/
│   ├── forms/
│   │   ├── Bonafide_Certificate_Request_Form.pdf
│   │   ├── Leave_Application_Form.pdf
│   │   └── Library_Membership_Form.pdf
│   └── manuals/
│       ├── Cloud_Computing_Lab_Manual.pdf
│       ├── Student_Handbook_2026-27.pdf
│       └── Laboratory_Safety_Manual.pdf
├── nginx/
│   └── document-centre
├── tests/
│   └── verify_site.sh
├── deploy.sh
└── README.md
```

## Quick Start on Ubuntu (22.04 / 24.04 LTS)

1. Extract the archive and enter the project directory:
   ```bash
   unzip document-centre-ubuntu.zip
   cd document-centre
   ```
2. Make the scripts executable and run the automated deployment:
   ```bash
   chmod +x deploy.sh tests/verify_site.sh
   ./deploy.sh
   ```
3. Open the site in your browser:
   - On the same machine: `http://localhost/`
   - From another computer on the lab network: `http://<VM_IP>/`
   - Folder listing (Nginx autoindex): `http://<VM_IP>/documents/`

## Verification Commands

### 1. Run Functional Verification Script
```bash
./tests/verify_site.sh http://localhost
# Or from a remote lab client:
./tests/verify_site.sh http://<VM_IP>
```
Expected: HTTP `200` for `/`, `/css/style.css`, `/documents/`, all 6 PDFs, and HTTP `404` for `/documents/forms/Missing_Form.pdf`.

### 2. Verify File Integrity (SHA-256)
On the Ubuntu VM:
```bash
sha256sum /var/www/document-centre/documents/forms/Leave_Application_Form.pdf
```
On the client after downloading:
```bash
sha256sum ~/Downloads/Leave_Application_Form.pdf
```
Both hashes must match identically.

### 3. Verify Invalid Link Handling (404)
```bash
curl -I http://<VM_IP>/documents/forms/Missing_Form.pdf
```

### 4. Verify Nginx Logs
```bash
sudo tail -n 10 /var/log/nginx/access.log
```

### 5. Verify Persistence After VM Restart
```bash
sudo reboot
# After reconnecting via SSH:
systemctl is-enabled nginx && systemctl is-active nginx
ls -lh /var/www/document-centre/documents/forms/
curl -I http://localhost/ | head -n 1
```

## OpenStack DevStack Notes

- **Network:** Select your faculty-approved private Neutron network (e.g., `docs-net`) with DHCP enabled.
- **Security Group (`doc-centre-sg`):** Allow Ingress TCP `22` (SSH) and TCP `80` (HTTP) strictly from your approved laboratory CIDR.
- **VM Flavor:** `1 vCPU`, `2 GB RAM`, `10 GB Root Disk` (Ubuntu 22.04 / 24.04 LTS Glance image).
- **Copy to VM using SCP:**
  ```bash
  scp -i <key-path> document-centre-ubuntu.zip ubuntu@<VM_IP>:~/
  ```
