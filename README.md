# Oracle to Salesforce Data Synchronization Flow

This project provides a robust, enterprise-grade template to synchronize contact/lead data from an Oracle Database to a Salesforce CRM using MuleSoft 4, secured via OAuth 2.0 JWT Bearer Flow, with guidance on integrating Microsoft Entra ID.

## Architecture Diagram

```mermaid
graph TD
    db[(Oracle XE Database)] -->|1. Polling Scheduler| mule[MuleSoft Integration App]
    mule -->|2. Maps to Salesforce Lead| sfdc[Salesforce CRM]
    mule -->|3. Updates Status to PROCESSED/ERROR| db
```

---

## Project Structure

- **`docker/`**: Contains the Docker Compose and SQL initialization scripts to spin up Oracle.
- **`salesforce/`**: Holds instructions and a script for generating keys/certificates to support JWT Bearer authorization.
- **`mulesoft/`**: A standard Maven-structured Mule 4 application with Database and Salesforce configurations.
- **`ide-setup.md`**: Setup guide for Anypoint Studio, VS Code (Anypoint Code Builder), and Voice Coding tools.
- **`plan.md`**: Project plan and checklist tracker.

---

## Prerequisites

Ensure you have the following installed on your machine:
- **Docker & Docker Compose** (to run Oracle)
- **Java JDK 8 or 11** (required for MuleSoft runtime and keytool)
- **Apache Maven 3.8+** (to build the MuleSoft project)
- **Anypoint Studio 7+** (optional, recommended IDE for MuleSoft)
- **PowerShell 5.1+** (default on Windows)

---

## Step-by-Step Execution Guide

### Step 1: Spin Up the Oracle Database
1. Open a terminal (PowerShell or Command Prompt).
2. Navigate to the `docker` directory:
   ```cmd
   cd D:\mule-soft\docker
   ```
3. Start the container:
   ```cmd
   docker-compose up -d
   ```
4. Verify the container is running:
   ```cmd
   docker ps
   ```
   *Note: On first run, it takes about 1-2 minutes for the database instance to initialize and run the `init.sql` script.*

---

### Step 2: Generate Keys and Certificates
1. Navigate to the `salesforce` directory:
   ```cmd
   cd D:\mule-soft\salesforce
   ```
2. Execute the PowerShell script:
   ```powershell
   .\generate_keys.ps1
   ```
3. Copy the generated **`salesforce.p12`** keystore file into the MuleSoft classpath resources directory:
   - Source: `D:\mule-soft\salesforce\salesforce.p12`
   - Destination: `D:\mule-soft\mulesoft\src\main\resources\salesforce.p12`

---

### Step 3: Configure Salesforce Developer Edition
1. Follow the step-by-step instructions in the [Salesforce Setup Guide](salesforce/README.md) to:
   - Create your Developer account.
   - Set up the Connected App.
   - Upload the generated `salesforce.crt` file.
   - Set the permissions policies to **Admin approved users are pre-authorized** and assign your profile (e.g., *System Administrator*).
2. Copy the **Consumer Key** from the Connected App.

---

### Step 4: Configure MuleSoft Properties
1. Open the file `D:\mule-soft\mulesoft\src\main\resources\mule-properties.yaml`.
2. Edit the following Salesforce configurations:
   - **`sf.username`**: Enter your Salesforce Developer account email/username.
   - **`sf.consumerKey`**: Paste the Connected App **Consumer Key** copied in Step 3.
   - **`sf.tokenUrl`**: Keep as `https://login.salesforce.com/services/oauth2/token` for developer accounts.

---

### Step 5: Run the MuleSoft Application
You can run this project in two ways:

#### Option A: Running from Anypoint Studio (Recommended)
1. Launch **Anypoint Studio**.
2. Select **File** > **Import...**
3. Select **Anypoint Studio** > **Packaged mule application (.jar) or Maven project** and select the `mulesoft` directory:
   `D:\mule-soft\mulesoft`
4. Right-click the project root in Package Explorer, select **Run As** > **Mule Application**.

#### Option B: Running from Command Line (Maven)
1. Open a terminal in the `mulesoft` directory:
   ```cmd
   cd D:\mule-soft\mulesoft
   ```
2. Package and run the application:
   ```cmd
   mvn clean package mule:run
   ```

---

## Verifying the Data Sync

1. Once the MuleSoft app starts, it will poll the Oracle DB every 10 seconds.
2. In the console, you will see logs indicating it found **3 new leads** and successfully pushed them to Salesforce.
3. Log in to Salesforce, open the **Sales** application, click the **Leads** tab, select the **All Open Leads** list view, and verify that the 3 leads are visible (Source will show `Oracle DB`).
4. Connect to your Oracle Database (Host: `localhost`, Port: `1521`, Service Name: `FREEPDB1`, Username: `mule_user`, Password: `MuleUserPassword123!`) and query the leads:
   ```sql
   SELECT * FROM MULE_USER.SALES_LEADS;
   ```
   You will observe that their status has updated from `NEW` to `PROCESSED`!
