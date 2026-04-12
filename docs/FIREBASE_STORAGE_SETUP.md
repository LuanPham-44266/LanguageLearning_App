# Firebase: fix profile photo upload (404 / object-not-found)

## 1. You put Storage rules in the wrong place

Your screenshot shows **Cloud Firestore → Rules**, but the editor contains:

```text
service firebase.storage { ... }
```

That is **Firebase Storage** syntax. Firestore ignores it, and **Storage never gets those rules**.

**Do this:**

- **Firestore → Rules** must use `service cloud.firestore`, for example:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

(Adjust to your security needs; `request.auth != null` is a common starting point for logged-in users.)

- **Build → Storage → Rules** is where Storage rules go, for example:

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

For quick testing only (not for production):

```javascript
allow read, write: if true;
```

---

## 2. Enable Storage and create the default bucket

404 on upload often means **Storage was never turned on** for the project.

1. Firebase Console → **Build → Storage**
2. Click **Get started** and finish the wizard (choose a location, use default bucket).
3. Open **Files** and confirm you see the empty bucket (no error).

---

## 3. Confirm the bucket matches the app

Your app uses (from `firebase_options.dart` / `google-services.json`):

`language-learning-app-8bb0a.firebasestorage.app`

In **Storage → Files**, the bucket name at the top should match this (or the equivalent `*.appspot.com` if you use the legacy name).

If you changed the project or bucket, run again:

```bash
flutterfire configure
```

and replace `google-services.json` / `firebase_options.dart`.

---

## 4. `DEVELOPER_ERROR` (Google Play services)

Often **SHA-1 / OAuth** for Android:

1. Firebase Console → **Project settings** → Your Android app
2. Add **SHA-1** (and SHA-256) from your debug keystore:

```bash
cd android && ./gradlew signingReport
```

3. Download a fresh **`google-services.json`** after adding SHA-1 and put it in `android/app/`.

---

## 5. App Check (optional)

Logs like `No AppCheckProvider installed` are warnings unless you **enforced** App Check on Storage.  
If Storage is locked by App Check, either:

- Register the debug provider in the app, or  
- Turn off enforcement for Storage in Firebase Console until you configure App Check.

---

## 6. Path used in the app

Uploads go to:

`user_avatars/{uid}/avatar.jpg`

Firestore still stores `avtar_url` on the user document keyed by **email** (unchanged).
