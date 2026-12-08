#!/usr/bin/env bash
# Lab 06 File Permissions ACL
# Commands are supplied for study; review safety notes before running.

# Q1: Create directory lab6 and file permissions.txt.
# Explanation: mkdir -p creates the directory if it does not already exist. touch creates the empty file; printf adds sample text.
mkdir -p ~/lab6 && cd ~/lab6
touch permissions.txt
printf 'Linux permissions practice\n' > permissions.txt

# Q2: Display permissions and identify owner, group and rwx bits.
# Explanation: In ls -l, the first 10 characters show file type and permissions; the next fields show link count, owner, group, size and time.
ls -l ~/lab6/permissions.txt
stat ~/lab6/permissions.txt

# Q3: Set owner=rwx, group=rw, others=none using symbolic mode.
# Explanation: Expected permission string: -rwxrw---- (mode 760).
chmod u=rwx,g=rw,o= ~/lab6/permissions.txt
ls -l ~/lab6/permissions.txt

# Q4: Set numeric mode 640 and verify.
# Explanation: 640 means owner read/write (6), group read (4), others none (0).
chmod 640 ~/lab6/permissions.txt
stat -c '%A %a %n' ~/lab6/permissions.txt

# Q5: Set numeric mode 755 and verify.
# Explanation: 755 means owner rwx, group r-x, others r-x.
chmod 755 ~/lab6/permissions.txt
stat -c '%A %a %n' ~/lab6/permissions.txt

# Q6: Remove execute permission from owner.
# Explanation: The owner execute bit is removed; other permission bits remain unchanged.
chmod u-x ~/lab6/permissions.txt
ls -l ~/lab6/permissions.txt

# Q7: Add read and execute for group only.
# Explanation: Adds group read and execute without changing owner permissions.
chmod g+rx ~/lab6/permissions.txt
ls -l ~/lab6/permissions.txt

# Q8: Remove all permissions from others.
# Explanation: The final permission triplet for others becomes ---.
chmod o= ~/lab6/permissions.txt
ls -l ~/lab6/permissions.txt

# Q9: Create securedata with mode 750.
# Explanation: 750 gives owner rwx, group r-x and others no access.
mkdir -p ~/securedata
chmod 750 ~/securedata
stat -c '%A %a %n' ~/securedata

# Q10: Demonstrate file vs directory permissions.
# Explanation: File read allows reading contents; file write allows modifying contents; file execute allows running executable files. Directory read lists names, write creates/deletes entries, and execute (search) permits traversing/accessing entries. Test with a non-root account for meaningful restrictions.
mkdir -p ~/lab6/access_demo
printf 'sample\n' > ~/lab6/access_demo/data.txt
chmod 640 ~/lab6/access_demo/data.txt
chmod 750 ~/lab6/access_demo
ls -ld ~/lab6/access_demo
ls -l ~/lab6/access_demo/data.txt

# Q11: Display current umask.
# Explanation: The first command displays the numeric mask; the second displays symbolic permissions.
umask
umask -S

# Q12: Set umask 027 and create file and directory.
# Explanation: Typical defaults are file 666 and directory 777. With 027, new file is 640 and directory is 750.
old_umask=$(umask)
umask 027
touch ~/lab6/umask_file
mkdir -p ~/lab6/umask_dir
stat -c '%A %a %n' ~/lab6/umask_file ~/lab6/umask_dir

# Q13: Restore previous umask.
# Explanation: Run in the same shell where old_umask was set. If the shell was closed, set your usual value manually (commonly umask 022); do not assume it is universal.
umask "$old_umask"
umask

# Q14: Create user/group for ACL practice and a file.
# Explanation: Use unique names; if they already exist, inspect them instead of creating duplicates. Group membership may require a new login.
sudo groupadd aclgroup
sudo useradd -m acluser
sudo usermod -aG aclgroup acluser
touch ~/lab6/aclfile.txt
printf 'ACL practice\n' > ~/lab6/aclfile.txt

# Q15: Display current ACL.
# Explanation: Shows owner, group, user::, group::, mask:: and other:: entries. If ACL utilities are missing, install the acl package using the distribution package manager.
getfacl ~/lab6/aclfile.txt

# Q16: Give a specified user read/write ACL.
# Explanation: The named-user ACL entry grants read/write, subject to the ACL mask. Ordinary owner/group mode bits are not directly rewritten, though the group-class mode display reflects the mask.
sudo setfacl -m u:acluser:rw ~/lab6/aclfile.txt
getfacl ~/lab6/aclfile.txt

# Q17: Give a specified group read ACL.
# Explanation: Adds a named-group read entry. The effective permission is limited by mask::.
sudo setfacl -m g:aclgroup:r ~/lab6/aclfile.txt
getfacl ~/lab6/aclfile.txt

# Q18: Modify and remove an ACL entry.
# Explanation: First changes the user's entry to read-only; -x removes that named entry. Use -b only if you intend to remove all extended ACL entries.
sudo setfacl -m u:acluser:r ~/lab6/aclfile.txt
getfacl ~/lab6/aclfile.txt
sudo setfacl -x u:acluser ~/lab6/aclfile.txt
getfacl ~/lab6/aclfile.txt

# Q19: Set default ACL and verify inheritance.
# Explanation: Default ACLs are inherited by newly created children; actual effective bits can be reduced by the creator's requested mode.
mkdir -p ~/lab6/acl_dir
sudo setfacl -m d:u:acluser:rwX,d:g:aclgroup:r-X ~/lab6/acl_dir
touch ~/lab6/acl_dir/inherited.txt
getfacl ~/lab6/acl_dir/inherited.txt

# Q20: Complete workflow and cleanup.
# Explanation: This demonstrates chmod, ACL modification and verification. Remove only lab-created test data/users/groups if no longer needed; never delete accounts or files used by others.
chmod 640 ~/lab6/permissions.txt
sudo setfacl -m u:acluser:rw ~/lab6/aclfile.txt
getfacl ~/lab6/aclfile.txt
stat -c '%A %a %n' ~/lab6/permissions.txt
# Optional cleanup after checking your work:
sudo setfacl -b ~/lab6/aclfile.txt
sudo setfacl -k ~/lab6/acl_dir
