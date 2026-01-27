
# Week 2 - User Setup Script: Alice and Bob Shared Folder

This Bash script (`user_setup.sh`) was created as part of the Week 2 Linux assignment. It automates the creation of users and sets up a shared folder so both Alice and Bob can read and write files.

## What the script does

1. Creates two users: Alice and Bob.
2. Creates a shared folder `/home/shared`.
3. Sets permissions so both users can read and write to the folder.
4. Demonstrates user collaboration and Linux permissions.

## How to run the script

Make the script executable:

```bash
chmod +x user_setup.sh
````

Run the script:

```bash
./user_setup.sh
```

## Test procedure

1. Logged in as Alice and created a test file:

```bash
echo "Hello from Alice" > /home/shared/alice_file.txt
cat /home/shared/alice_file.txt
```

2. Logged in as Bob and verified he can read/write to the shared folder:

```bash
cat /home/shared/alice_file.txt
echo "Hello from Bob" > /home/shared/bob_file.txt
```

3. Verified folder contents and permissions:

```bash
ls -l /home/shared/
```

Expected output:

```
-rw-rw-r-- 1 alice shared 19 Jan 27 12:00 alice_file.txt
-rw-rw-r-- 1 bob   shared 17 Jan 27 12:05 bob_file.txt
```

## Notes

* Both Alice and Bob can read and write files in `/home/shared`.
* This demonstrates **basic user management** and **shared folder permissions** in Linux.
*





