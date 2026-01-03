# Jenkins UI Lab Guide (Exam-Oriented)

This guide explains **exactly what to click and what comes next** in the
:contentReference[oaicite:0]{index=0} web interface.

Use this during the lab to avoid confusion and save time.

---

## 1. Open Jenkins

Open a browser and go to:

http://localhost:8080

---

## 2. Unlock Jenkins (First Time Only)

You will see **Unlock Jenkins** screen.

In terminal, run:

sudo cat /var/lib/jenkins/secrets/initialAdminPassword

Copy the password, paste it in the browser, click **Continue**.

---

## 3. Plugin Installation

You will see two options:

- Install suggested plugins  ← **CLICK THIS**
- Select plugins to install  ← do NOT choose

Wait until installation finishes.

---

## 4. Create Admin User

Fill the form (any values are fine for exam):

- Username: admin
- Password: admin
- Confirm password
- Name / Email: optional

Click **Save and Continue**.

---

## 5. Instance Configuration

Leave Jenkins URL as-is.

Click **Save and Finish** → **Start using Jenkins**.

You are now on the **Jenkins Dashboard**.

---

## 6. Jenkins Dashboard Overview

Left sidebar contains:
- New Item
- Build History
- Manage Jenkins

This is where all exam work happens.

---

## 7. Create a Freestyle Job (MOST IMPORTANT)

Click **New Item** (left sidebar).

On the next screen:
- Enter item name: sample-build
- Select **Freestyle project**
- Click **OK**

---

## 8. Job Configuration Page

Scroll down slowly. Do NOT rush.

---

## 9. Source Code Management (ONLY IF ASKED)

If examiner asks for GitHub integration:

- Select **Git**
- Repository URL: https://github.com/<username>/<repo>.git
- Branch: */main

If NOT asked → skip this section.

---

## 10. Add Build Step (CORE MARKS AREA)

Scroll to **Build** section.

Click:
- Add build step
- Execute shell

A command box appears.

---

## 11. Enter Shell Commands

Paste something simple:

echo "Jenkins Build Started"
date
echo "Build Completed Successfully"

This is sufficient for the exam.

---

## 12. Save the Job

Scroll to bottom and click **Save**.

You are now on the **Job Page**.

---

## 13. Run the Job

Click **Build Now** (left sidebar).

A build number (e.g. #1) appears under **Build History**.

---

## 14. View Console Output (SHOW THIS)

Click build number (#1).

Click **Console Output**.

You should see:

Jenkins Build Started  
<date and time>  
Build Completed Successfully  
Finished: SUCCESS

This screen is what examiners usually check.

---

## 15. Common Mistakes to Avoid

- Do NOT create Pipeline job unless asked
- Do NOT forget to click Save
- Do NOT overcomplicate shell commands
- Do NOT skip Console Output

---

## 16. One-Line Exam Explanation

"Jenkins automates build and deployment using jobs configured through its web interface."

---

## End of Guide
