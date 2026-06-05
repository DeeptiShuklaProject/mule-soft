# PowerShell Script to Generate Salesforce Certificates and MuleSoft Keystores
$ErrorActionPreference = "Stop"

Write-Host "Checking for certificate generation tools..." -ForegroundColor Cyan

$hasKeytool = $false
$hasOpenssl = $false

# 1. Check for keytool (Java)
try {
    $null = Get-Command keytool
    $hasKeytool = $true
    Write-Host "Found Java keytool." -ForegroundColor Green
} catch {
    Write-Host "Java keytool not found in PATH." -ForegroundColor Yellow
}

# 2. Check for openssl
try {
    $null = Get-Command openssl
    $hasOpenssl = $true
    Write-Host "Found OpenSSL." -ForegroundColor Green
} catch {
    Write-Host "OpenSSL not found in PATH." -ForegroundColor Yellow
}

# Generate certificate and key
if ($hasKeytool) {
    Write-Host "Generating certificate and keystore using Java Keytool..." -ForegroundColor Cyan
    
    # Generate PKCS12 keystore (contains private key and self-signed cert)
    & keytool -genkeypair `
        -alias salesforce `
        -keyalg RSA `
        -keysize 2048 `
        -storetype PKCS12 `
        -keystore salesforce.p12 `
        -validity 3650 `
        -dname "CN=mulesoft-integration, O=MyCompany, C=US" `
        -storepass changeit `
        -keypass changeit
        
    # Export public certificate in RFC (PEM) format
    & keytool -exportcert `
        -alias salesforce `
        -keystore salesforce.p12 `
        -rfc `
        -file salesforce.crt `
        -storepass changeit

    Write-Host "Successfully generated:" -ForegroundColor Green
    Write-Host " - salesforce.p12 (Keystore file for MuleSoft)" -ForegroundColor Green
    Write-Host " - salesforce.crt (Public Certificate to upload to Salesforce)" -ForegroundColor Green

} elseif ($hasOpenssl) {
    Write-Host "Generating certificate and keystore using OpenSSL..." -ForegroundColor Cyan

    # Generate private key and public certificate
    & openssl req -x509 -sha256 -nodes -days 3650 `
        -newkey rsa:2048 `
        -keyout salesforce.key `
        -out salesforce.crt `
        -subj "/CN=mulesoft-integration/O=MyCompany/C=US"

    # Export to PKCS12 keystore for MuleSoft
    & openssl pkcs12 -export `
        -in salesforce.crt `
        -inkey salesforce.key `
        -out salesforce.p12 `
        -name salesforce `
        -passout pass:changeit

    # Clean up raw private key since it's inside the keystore now
    Remove-Item salesforce.key

    Write-Host "Successfully generated:" -ForegroundColor Green
    Write-Host " - salesforce.p12 (Keystore file for MuleSoft)" -ForegroundColor Green
    Write-Host " - salesforce.crt (Public Certificate to upload to Salesforce)" -ForegroundColor Green

} else {
    Write-Error "Neither Java 'keytool' nor 'openssl' was found. Please install Java JDK, Anypoint Studio, or Git (with Git Bash) to run this script, or add them to your PATH environment variable."
}
