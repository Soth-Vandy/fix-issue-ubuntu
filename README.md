# VMware Tools Installation Script for Ubuntu

## 📌 Description
This script installs **VMware Tools (open-vm-tools)** on Ubuntu to fix common issues such as:

- ❌ Copy & paste not working between Windows host and Ubuntu guest
- ❌ Drag & drop not working
- ❌ Poor screen resolution or integration in VMware Workstation

It is designed for **Ubuntu running inside VMware Workstation**.

---

## 👤 Author
**Soth Vandy**

---

## 🛠️ What This Script Does
The script will:

1. Update the package list
2. Install:
   - `open-vm-tools`
   - `open-vm-tools-desktop`
3. Start the VMware Tools service
4. Enable the service to start automatically on boot

---

## 📄 Script Content
```bash
#!/bin/bash

echo "Make by: Soth Vandy"
echo "Starting installation..."

sudo apt update
sudo apt install open-vm-tools open-vm-tools-desktop -y

sudo systemctl start vmtoolsd
sudo systemctl enable vmtoolsd

echo "Installed successfully"
echo "Fixed issue ubuntu"
```

---

## ▶️ How to Use

### 1️⃣ Clone or download the script
```bash
git clone <your-repository-url>
cd <repository-folder>
```
Or place `install.sh` in any directory.

### 2️⃣ Make the script executable
```bash
chmod +x install.sh
```

### 3️⃣ Run the script
```bash
sudo ./install.sh
```

---

## 🔄 Reboot (Recommended)
After installation, reboot your system:
```bash
sudo reboot
```

---

## ✅ Expected Result
After reboot:
- Copy & paste works between host ↔ guest
- Drag & drop works
- Better screen resolution and performance in VMware

---

## 🧪 Verify Installation
```bash
systemctl status vmtoolsd
```
You should see:
```
active (running)
```

---

## ⚠️ Notes
- This script is intended for **Ubuntu Desktop**
- For best results, use **Xorg** instead of Wayland
- VMware Guest Isolation (copy & paste) must be enabled in VM settings

---

## 📜 License
Free to use for educational and personal purposes.
