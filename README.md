# 🔐 Secure File Sharing System

A Java Swing desktop application for securely uploading, storing, and sharing files with AES encryption, MySQL database, and role-based access control.

---

## 📋 Prerequisites

1. **Java JDK 8+** — [Download](https://www.oracle.com/java/technologies/downloads/)
2. **MySQL Server 5.7+** — [Download](https://dev.mysql.com/downloads/mysql/)
3. **MySQL JDBC Driver** — `mysql-connector-j-8.x.jar` in the `lib/` folder

---

## 🚀 Setup Instructions

### Step 1: Database Setup

1. Open MySQL Command Line or MySQL Workbench
2. Run the schema file:

```sql
source C:/Jayesh/Pradip/SecureFileSharing/setup.sql;
```

This creates:
- `secure_file_sharing` database
- `users`, `files`, `shared_files`, `activity_log` tables
- Default admin account: **admin / admin123**

### Step 2: Configure Database Connection

Edit `src/util/DBConnection.java` if your MySQL settings differ:

```java
private static final String HOST = "localhost";
private static final String PORT = "3306";
private static final String DATABASE = "secure_file_sharing";
private static final String USER = "root";
private static final String PASSWORD = "";  // your MySQL password
```

### Step 3: Add JDBC Driver

Download `mysql-connector-j-8.x.jar` from [MySQL Connector/J Downloads](https://dev.mysql.com/downloads/connector/j/) and place it in the `lib/` folder.

### Step 4: Compile

```bash
cd C:\Jayesh\Pradip\SecureFileSharing
javac -cp "lib/*" -d out -sourcepath src src/model/*.java src/util/*.java src/dao/*.java src/manager/*.java src/ui/*.java Main.java
```

### Step 5: Run

```bash
java -cp "out;lib/*" Main
```

---

## 👤 Default Accounts

| Username | Password  | Role  |
|----------|-----------|-------|
| admin    | admin123  | Admin |

Register new user accounts through the Sign Up screen.

---

## 🔧 Features

### User Module
- ✅ Register & Login with SHA-256 password hashing
- ✅ Upload files (encrypted with AES-128 before storage)
- ✅ Download files (decrypted on download)
- ✅ Share files with other users
- ✅ View files shared with you
- ✅ Delete files
- ✅ Drag & drop upload

### Admin Module
- ✅ View all registered users
- ✅ Delete users
- ✅ View/delete all files
- ✅ Monitor activity log

### Security
- ✅ AES-128 file encryption/decryption
- ✅ SHA-256 password hashing
- ✅ Role-based access control (user/admin)
- ✅ Session management
- ✅ Authorization checks on file operations

---

## 📁 Project Structure

```
SecureFileSharing/
├── lib/                          # JDBC driver jar
├── storage/                      # Encrypted files (auto-created)
├── out/                          # Compiled classes
├── src/
│   ├── model/
│   │   ├── User.java             # User data model
│   │   ├── FileRecord.java       # File metadata model
│   │   └── SharedFile.java       # Shared file model
│   ├── dao/
│   │   ├── UserDAO.java          # User database operations
│   │   ├── FileDAO.java          # File database operations
│   │   └── ShareDAO.java         # Share database operations
│   ├── util/
│   │   ├── DBConnection.java     # MySQL connection (singleton)
│   │   ├── EncryptionUtil.java   # AES encryption & SHA-256 hashing
│   │   └── SessionManager.java   # Session management
│   ├── manager/
│   │   ├── FileManager.java      # File upload/download/delete logic
│   │   └── ShareManager.java     # File sharing logic
│   └── ui/
│       ├── LoginFrame.java       # Login screen
│       ├── SignupFrame.java      # Registration screen
│       ├── Dashboard.java        # User dashboard
│       ├── AdminDashboard.java   # Admin panel
│       └── ShareDialog.java      # File sharing dialog
├── Main.java                     # Application entry point
├── setup.sql                     # Database schema
└── README.md
```

---

## 🔄 Workflow

1. User registers → credentials stored with hashed password
2. User logs in → session created
3. Upload file → file encrypted (AES) → saved to `storage/` → metadata in DB
4. Share file → select user → sharing record created
5. Recipient logs in → sees shared file → downloads (auto-decrypted)
6. Admin monitors → users, files, activity logs
7. Logout → session cleared
