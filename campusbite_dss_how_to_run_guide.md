# CampusBite DSS — How to Run Guide

This guide explains how to set up the Python environment, install dependencies, and launch the **CampusBite DSS** application (API + Streamlit UI) smoothly on Windows PowerShell.

---

## 1. Prerequisites

- **Python 3.10+** installed and added to your system `PATH`.
- **Windows PowerShell** (or VS Code integrated terminal).
- Open your terminal inside the project root folder:

```powershell
cd "D:\CampusBite DSS\Phase 5 Results\CampusBite_DSS"
```

---

## 2. First-Time Setup (Creating `.venv`)

If you see the error:
> `Missing .venv python at: ...\.venv\Scripts\python.exe`

Follow these steps once to create and prepare the virtual environment:

### Step 1: Create the virtual environment
```powershell
python -m venv .venv
```

### Step 2: Allow PowerShell script execution (if blocked)
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Step 3: Activate the virtual environment
```powershell
.\.venv\Scripts\Activate.ps1
```
You should see `(.venv)` appear at the beginning of your terminal prompt.

### Step 4: Install project dependencies
```powershell
pip install --upgrade pip
pip install -r requirements.txt
```

---

## 3. Running the Project

### Option A: Using the startup script (Recommended)
```powershell
.\start_campusbite.ps1
```

### Option B: Running manually (Two terminals)

1. **Start the FastAPI backend (Terminal 1):**
   ```powershell
   .\.venv\Scripts\Activate.ps1
   uvicorn src.api.main:app --reload --port 8000
   ```

2. **Start the Streamlit UI (Terminal 2):**
   ```powershell
   .\.venv\Scripts\Activate.ps1
   streamlit run src/ui/app.py
   ```

After launching, open the URL shown in the terminal (usually `http://localhost:8501`).

---

## 4. Quick Troubleshooting

| Issue | Solution |
| :--- | :--- |
| `Missing .venv python` | Run `python -m venv .venv` and install `requirements.txt` as shown in Section 2. |
| `running scripts is disabled on this system` | Run `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` in the same terminal. |
| `ModuleNotFoundError` | Make sure `(.venv)` is active, then run `pip install -r requirements.txt`. |
| UI changes/animations don't appear | Hard-refresh the browser (`Ctrl + Shift + R`) after saving CSS edits. |
| Port already in use | Close any previous terminal running Streamlit or Uvicorn and re-run. |

---

## 5. Stopping the Application

Press **`Ctrl + C`** in the terminal window(s) where the app is running.