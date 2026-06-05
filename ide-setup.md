# IDE & Voice Coding Configuration Guide

This guide details how to set up **Anypoint Studio**, **VS Code (Anypoint Code Builder)**, and **Voice Coding** extensions on Windows so you can build MuleSoft integrations using voice commands in the future.

---

## 1. Setting Up Anypoint Studio (MuleSoft Desktop IDE)
Anypoint Studio is the traditional, Eclipse-based graphic IDE for MuleSoft.
1. Download **Anypoint Studio 7.x** (specifically for Mule 4) from the [MuleSoft Downloads Page](https://www.mulesoft.com/platform/studio).
2. Extract the downloaded ZIP file to a short path at the root of your drive to avoid Windows long path limits (e.g., **`C:\AnypointStudio\`**).
3. Run `AnypointStudio.exe`.
4. Import our project:
   - **File** > **Import...**
   - Select **Anypoint Studio** > **Packaged mule application (.jar) or Maven project**.
   - Browse to `D:\mule-soft\mulesoft` and click **Finish**.

---

## 2. Setting Up Visual Studio Code (Anypoint Code Builder)
Anypoint Code Builder is MuleSoft's modern, lightweight IDE built on VS Code.
1. Install [Visual Studio Code](https://code.visualstudio.com/) if you haven't already.
2. Open VS Code.
3. Click on the **Extensions** icon (or press `Ctrl+Shift+X`).
4. Search for **Anypoint Extension Pack** (published by Salesforce/MuleSoft) and click **Install**.
   - This pack automatically installs extensions for designing APIs (RAML/OAS), developing Mule integration code, running localized tests, and using DataWeave 2.0.
5. In VS Code, open the folder `D:\mule-soft\mulesoft`.
6. Code Builder will recognize the project POM file and enable auto-complete, language support, and graphical flow visualization.

---

## 3. Configuring Voice Coding (Voice-Assisted Programming)
To code verbally using speech recognition and AI in VS Code, install the following extensions and configurations:

### Option A: VS Code Speech (Official & Native)
Microsoft provides a native speech-to-text extension for VS Code:
1. Search for **VS Code Speech** (by Microsoft) in the extensions panel and install it.
2. Search for **GitHub Copilot** and **GitHub Copilot Chat** and install them.
3. Once installed, you can trigger voice dictation in the editor or chat window:
   - Press `Ctrl+Alt+V` to start voice dictation directly into the active editor file.
   - Press `Ctrl+I` to open inline Copilot Chat, click the **Microphone** icon, and speak your prompt (e.g., *"Add a logger after the database select component"*).

### Option B: Cursorless & Talon Voice (Pro Hands-Free Coding)
If you want to write syntax and refactor code completely hands-free using voice command structures:
1. **Install Talon Voice**: Download and install the voice control system from [talonvoice.com](https://talonvoice.com/).
2. **Install Cursorless Extension**: In VS Code, search and install the **Cursorless** extension. This maps letters/symbols to words so you can tell the editor: *"Delete blue air"* (deletes a specific word) or *"Change line five to logger"* using voice dictation.

---

## How We Will Work Together on Voice Coding
When you dictate code or ask me questions using your voice extensions:
1. You can dictate a question or instruction to me in the chat.
2. Since I edit the raw XML and configurations directly, I can add components, modify DataWeave scripts, or fix configurations in your workspace `D:\mule-soft\`.
3. When I update the code, VS Code (running Anypoint Code Builder) will automatically update the graphical visual flow representations on your screen!
