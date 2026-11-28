# HD Patient Records — Functionality Guide

**System:** Dialysis Companion — Electronic HD Patient Medical Records
**Address:** https://dialysisform.com/records.html
**Audience:** Dialysis unit heads, nurses in charge, and unit administrators

---

## 1. What the system is

A secure, browser-based record book for **haemodialysis patients of one unit**.
Each dialysis unit has its own account and its own patient list. Data is stored on
the server, not in the browser, so every staff member sees the same records from
any device.

It is **not** a billing system, a PhilHealth claiming system, or a hospital-wide
EMR. It records clinical data only.

---

## 2. Accounts and sign-in

### Creating a unit
The first person from a unit registers it with:

| Field | Notes |
|---|---|
| Unit / centre name | Shown throughout the app |
| Unit login code | 3–50 letters, numbers or hyphens; used at every sign-in |
| Admin username | |
| Password | Minimum 12 characters |

The unit login code identifies the facility; the username and password identify
the person. A unit account is created once and can then add staff.

### Signing in
Three fields: **unit login code → username → password**.

**Passkeys (optional).** A device can be enrolled once with
*“Add this device as a passkey”*. After that, *“Sign in with fingerprint / Face ID”*
signs in with the device's biometrics — the password is not typed. Each device is
enrolled separately.

### Staff accounts
The unit administrator can create additional staff accounts from **Settings →
Staff accounts**:

- Username
- Temporary password (12+ characters, changed by the staff member)
- Role

Accounts can be deactivated. Every action is written to the audit history with the
username that performed it.

### Password
Any signed-in user can change their own password in **Settings → Change your
password** (current password required).

---

## 3. Patient registration

**Add patient** opens a full record with four groups of fields:

### Patient details
Full name, birthday, age, sex, patient type, unit/dialysis centre, nephrologist,
contact number, PhilHealth number, address.

### Status
Patient status (e.g. active, transferred, deceased), status date,
transferred-to, status notes.

### HD prescription
Modality, schedule, access type (with free-text specification), dialyzer type
(with specification), dry weight (kg), UF goal (L), currently used settings.

### Baseline data (all optional)
- **Measurements** — pre-HD weight, post-HD weight, blood pressure, heart rate
- **Laboratories** — haemoglobin, calcium, phosphorus, albumin, URR, pre-BUN,
  post-BUN, Kt/V, potassium, PTH
- **Orders** — epoetin dosage, IV iron, blood transfusion
- **Complications** — type, other detail, date, time, nurse in charge, management done
- **Notes** — comorbidities, allergies, free notes

Two helpers work inside the form:
- **Calculate URR** — computes URR from pre- and post-BUN
- **+ Add medicine** — adds as many current medicines as needed (drug, dose,
  frequency), plus a free-text medicine note
- **+ Add complication** — adds multiple complications per record

---

## 4. Monthly data

Each patient has a monthly entry (**Add monthly data**) with the same clinical
fields as the baseline:

- Month and date of data
- Measurements: pre-HD weight, post-HD weight, blood pressure, heart rate,
  dry weight, UF goal
- Laboratories: haemoglobin, calcium, phosphorus, albumin, URR, pre-/post-BUN,
  Kt/V, potassium, PTH
- Orders: epoetin, IV iron, blood transfusion
- Complications (multiple, each with date, time, nurse, management)
- Notes for the month

Months accumulate, so a patient's trend across months is visible in one place.

---

## 5. Working with the record book

- **Patient list** — the unit's patients with search
- **Print list** — prints the current list
- **Add patient** — new record; **Add first patient** on an empty unit
- **Add month** — new monthly entry for a patient
- **Edit** / **Delete** — per record, with a confirmation step
- **Print** — prints the selected record
- **Census** — patients counted by type (OPD / IP / Others) on the home page

---

## 6. Migrating old records

If the unit previously used the browser-only version, **Settings → Import older
browser records** moves those local records into the unit account.

The import must be run **on the device and browser that holds the old data** — that
data exists nowhere else.

---

## 7. Audit history

**Settings → Recent access history** lists actions with user and time
(record created, updated, deleted, sign-ins, staff changes).

---

## 8. Security and data handling

| Aspect | How it works |
|---|---|
| Storage | Server-side database, not the browser; survives closing the browser, switching devices, and redeploying |
| Encryption | Patient record contents are encrypted (AES-256-GCM) before being written to the database |
| Isolation | Each unit's records are scoped to that unit; a unit cannot read another unit's patients |
| Transport | HTTPS only — the API refuses write requests that do not arrive over a secure connection |
| Passwords | Stored as bcrypt hashes, never in plain text |
| Audit | Every change records who did it and when |
| Backups | Nightly encrypted backup file, most recent 30 kept |
| Session | Sign-in tokens expire; the **Lock** button locks the app immediately |

**Backup password note:** encrypted backups can only be restored with the
organisation's backup passphrase. It must be stored somewhere safe and separate
from the server.

---

## 9. Printing the wallet card

The **Aking dialysis card** page (Support → My dialysis card) produces a personal
emergency card:

- Filled from a short form (name, birthday, age, access, fluid limit, schedule,
  doctor, unit phone, emergency contact, allergy, medicines, notes)
- Previewed on screen before printing
- Printed at **85.6 × 54 mm** — the size of an ID or credit card, to fit a wallet

---

## 10. Limits of the system

So that expectations are clear:

- One unit per account; there is no cross-facility reporting
- No billing, PhilHealth claiming, or stock/inventory functions
- No laboratory machine or hospital system integration — values are entered manually
- No mobile app; it runs in a browser on phone, tablet or computer
- Two-step authentication is currently **disabled**; sign-in is password-only, so
  password strength and device security matter

---

## 11. Recent updates

- Sign-in with **passkeys** (fingerprint / Face ID) as an alternative to the password
- Patient card redesigned to true ID size, with in-page preview before printing
- Food guide: five nutrient cards, searchable food list, red/green flags
- Emergency page: red / amber / green triage levels
- Emergency contact and patient birthday/age on the card
- Print preview replaces the old direct print

---

**Questions for the unit before rollout**

1. Who will hold the unit administrator account?
2. Where will the backup passphrase be kept?
3. Is written authority needed from the facility before entering real patient data?
