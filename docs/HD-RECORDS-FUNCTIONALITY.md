# HD Patient Records — Functionality

**System:** Dialysis Companion — Electronic HD Patient Medical Records
**Address:** https://dialysisform.com/records.html
**Audience:** Dialysis unit heads, nurses in charge, unit administrators

This document covers the **HD medical record module only** — the record book itself.
The public education pages (dialysis guide, food, labs, emergency, PhilHealth) are
separate and not described here.

---

## 1. What it does

A secure record book for the haemodialysis patients of **one unit**. Each unit has
its own account and its own patient list. Records are stored on the server, not in
the browser, so every staff member sees the same data from any device.

It is not a billing system, a PhilHealth claiming system, or a hospital-wide EMR.

---

## 2. Accounts and sign-in

### Registering a unit
| Field | Notes |
|---|---|
| Unit / centre name | Shown throughout the app |
| Unit login code | 3–50 letters, numbers or hyphens; required at every sign-in |
| Admin username | |
| Password | Minimum 12 characters |

### Signing in
Three fields: **unit login code → username → password**.

**Passkey (optional).** A device can be enrolled once with *“Add this device as a
passkey”*. Afterwards *“Sign in with fingerprint / Face ID”* signs in with the
device's biometrics, without typing the password. Each device is enrolled
separately.

### Staff accounts
Created by the unit administrator in **Settings → Staff accounts**:
username, temporary password (12+ characters, changed at first use), and role.
Accounts can be deactivated.

### Password
Any signed-in user can change their own password in **Settings → Change your
password**, using the current password.

---

## 3. Patient registration — Add patient

### Patient details
Full name, birthday, age, sex, patient type, unit/dialysis centre, nephrologist,
contact number, PhilHealth number, address.

### Status
Patient status, status date, transferred-to, status notes.

### HD prescription
Modality, schedule, access type (with free-text specification), dialyzer type
(with specification), dry weight (kg), UF goal (L).

### Baseline data — all optional
- **Measurements** — pre-HD weight, post-HD weight, blood pressure, heart rate
- **Laboratories** — haemoglobin, calcium, phosphorus, albumin, URR, pre-BUN,
  post-BUN, Kt/V, potassium, PTH
- **Orders** — epoetin dosage, IV iron, blood transfusion
- **Complications** — type, other detail, date, time, nurse in charge, management
- **Notes** — comorbidities, allergies, free notes

Helpers inside the form:
- **Calculate URR** — derives URR from pre- and post-BUN
- **+ Add medicine** — any number of medicines (drug, dose, frequency) plus a
  free-text note
- **+ Add complication** — multiple complications per record

---

## 4. Monthly data — Add monthly data

One entry per month, same clinical fields as the baseline:

- Month and date of data
- Measurements: pre-HD weight, post-HD weight, blood pressure, heart rate,
  dry weight, UF goal
- Laboratories: haemoglobin, calcium, phosphorus, albumin, URR, pre-/post-BUN,
  Kt/V, potassium, PTH
- Orders: epoetin, IV iron, blood transfusion
- Complications (multiple, each with date, time, nurse, management)
- Notes for the month

Months accumulate, so a patient's trend over time is visible in one place.

---

## 5. Record book operations

- **Patient list** with search
- **Print list** — prints the current list
- **Add patient** / **Add first patient** when the unit is empty
- **Add month** — new monthly entry for a patient
- **Edit** and **Delete** — per record, with a confirmation step
- **Print** — prints the selected record
- **Census** — patient counts by type (OPD / IP / Others)

---

## 6. Importing older records

**Settings → Import older browser records** moves records from the previous
browser-only version into the unit account.

The import must run **on the device and browser that holds the old data** — that
data exists nowhere else.

---

## 7. Audit history

**Settings → Recent access history** shows actions with the user and time:
record created, updated, deleted, sign-ins, staff changes.

---

## 8. Security and data handling

| Aspect | How it works |
|---|---|
| Storage | Server database, not the browser; survives closing the browser, changing devices and redeploying |
| Encryption | Record contents encrypted (AES-256-GCM) before being written |
| Isolation | Records are scoped to the unit; one unit cannot read another's patients |
| Transport | HTTPS only; write requests over plain HTTP are refused |
| Passwords | bcrypt hashes, never plain text |
| Audit | Every change records who and when |
| Backups | Nightly encrypted backup, most recent 30 kept |
| Session | Tokens expire; **Lock** locks the app immediately |

**Backup passphrase:** encrypted backups can only be restored with the
organisation's backup passphrase. It must be stored separately from the server.

---

## 9. Limits

- One unit per account; no cross-facility reporting
- No billing, PhilHealth claiming, or inventory
- No laboratory or hospital system integration — values are entered manually
- Browser only; no mobile app
- Two-step authentication is currently **disabled**; sign-in is password-only

---

## 10. Questions before rollout

1. Who holds the unit administrator account?
2. Where is the backup passphrase kept?
3. Does the facility require written authority before real patient data is entered?
