# MuleSoft Oracle to Salesforce Integration - Project Plan

This document serves as the project plan and checklist for setting up the Oracle-MuleSoft-Salesforce integration in `D:\mule-soft`.

## Project Components & Files to Create
- [x] **Docker Oracle DB**:
  - [x] `D:\mule-soft\docker\docker-compose.yml`
  - [x] `D:\mule-soft\docker\init.sql`
- [x] **Salesforce JWT Certificate Setup**:
  - [x] `D:\mule-soft\salesforce\README.md`
  - [x] `D:\mule-soft\salesforce\generate_keys.ps1`
- [x] **MuleSoft 4 Application**:
  - [x] `D:\mule-soft\mulesoft\pom.xml`
  - [x] `D:\mule-soft\mulesoft\src\main\resources\mule-properties.yaml`
  - [x] `D:\mule-soft\mulesoft\src\main\mule\mule-config.xml`
- [x] **Master Documentation**:
  - [x] `D:\mule-soft\README.md`

---

## Status & Progress Checklist

### Phase 1: Directory & Plan Setup
- [x] Create `D:\mule-soft` directory structure
- [x] Create project tracking plan `D:\mule-soft\plan.md`

### Phase 2: Create Docker Infrastructure
- [x] Create `docker-compose.yml`
- [x] Create `init.sql` (schema setup & dummy data)
- [ ] Spin up container and verify database connectivity

### Phase 3: Create Salesforce Keys & Setup Guides
- [x] Create `generate_keys.ps1` script
- [x] Create Connected App setup `README.md`
- [ ] Execute `generate_keys.ps1` to produce certificates
- [ ] Configure Connected App & pre-authorize profile in Salesforce

### Phase 4: Create MuleSoft Code
- [x] Create Maven `pom.xml` configuration
- [x] Create `mule-properties.yaml` properties mapping
- [x] Create `mule-config.xml` integration flow
- [ ] Copy `salesforce.p12` keystore to Mule resources directory
- [ ] Build & run the Mule application

### Phase 5: IDE & Voice Coding Setup
- [ ] Install **Anypoint Studio 7.x** (Desktop IDE)
- [ ] Set up **VS Code with Anypoint Extension Pack** (Anypoint Code Builder)
- [ ] Install **VS Code Speech / Voice Coding extensions** (for voice-guided programming)

---

## Run Instructions Summary
Detailed running instructions are located in `D:\mule-soft\README.md`.
1. Run Oracle: `docker-compose -f D:/mule-soft/docker/docker-compose.yml up -d`
2. Generate Certs: Run `D:/mule-soft/salesforce/generate_keys.ps1`
3. Setup Salesforce according to the guide.
4. Run MuleSoft: Import `D:/mule-soft/mulesoft` into Anypoint Studio or run `mvn mule:run`.
5. Voice Coding: Setup VS Code Speech & Anypoint Extension Pack to dictate coding actions.
