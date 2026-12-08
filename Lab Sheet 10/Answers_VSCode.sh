#!/usr/bin/env bash
# Lab 10 File Systems
# Commands are supplied for study; review safety notes before running.

# Q1: Display block devices and identify a dedicated test partition.
# Explanation: Select only a disposable test partition/virtual disk. Never use the root/system partition.
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

# Q2: Display filesystem type, UUID and mount point.
# Explanation: Replace /dev/sdXN with the verified test partition.
sudo blkid /dev/sdXN
lsblk -f

# Q3: Create ext4 filesystem and verify.
# Explanation: mkfs.ext4 erases existing filesystem data on the target. Back up and verify device identity first.
# DESTRUCTIVE: only on a confirmed empty lab partition
sudo mkfs.ext4 /dev/sdXN
sudo blkid /dev/sdXN

# Q4: Display detailed filesystem information and UUID.
# Explanation: tune2fs -l displays ext filesystem metadata; blkid displays UUID and filesystem type.
sudo tune2fs -l /dev/sdXN | less
sudo blkid /dev/sdXN

# Q5: Create /mnt/labfs mount point.
# Explanation: Creates the directory used as the mount point.
sudo mkdir -p /mnt/labfs
ls -ld /mnt/labfs

# Q6: Mount the filesystem manually and verify.
# Explanation: Use the exact partition verified in the earlier steps.
sudo mount /dev/sdXN /mnt/labfs
findmnt /mnt/labfs

# Q7: Display total, used and available space.
# Explanation: Shows filesystem size, used space, available space and usage percentage.
df -h /mnt/labfs

# Q8: Create a test file and verify it is on the mounted filesystem.
# Explanation: findmnt -T identifies the filesystem containing the file.
echo 'File system lab' | sudo tee /mnt/labfs/test.txt
findmnt -T /mnt/labfs/test.txt
ls -l /mnt/labfs/test.txt

# Q9: Unmount and verify inactive mount point.
# Explanation: Close applications and shells using the mount before unmounting.
sudo umount /mnt/labfs
findmnt /mnt/labfs || echo 'Not mounted'

# Q10: Display /etc/fstab and identify fields.
# Explanation: Fields are: device/UUID, mount point, filesystem type, mount options, dump flag, fsck pass number.
cat /etc/fstab

# Q11: Add UUID entry to /etc/fstab.
# Explanation: Replace YOUR-UUID with the actual UUID from blkid. Add one line only; do not paste the placeholder. Backup first.
sudo blkid /dev/sdXN
sudo cp -a /etc/fstab /etc/fstab.lab-backup
sudo nano /etc/fstab
# Add: UUID=YOUR-UUID /mnt/labfs ext4 defaults,nofail 0 2

# Q12: Validate and test fstab without rebooting.
# Explanation: Fix any reported syntax/UUID errors before rebooting. mount -a tests entries not already mounted.
sudo findmnt --verify --verbose
sudo mount -a
findmnt /mnt/labfs

# Q13: Verify automatic mount after remount/reboot.
# Explanation: This safely tests the fstab entry without requiring a reboot. Reboot only if permitted.
sudo umount /mnt/labfs
sudo mount -a
findmnt /mnt/labfs

# Q14: Verify device, mount, type and usage.
# Explanation: The outputs should agree on source device, ext4 type and mount point.
findmnt -o SOURCE,TARGET,FSTYPE,OPTIONS /mnt/labfs
df -h /mnt/labfs
lsblk -f

# Q15: Compare displayed UUID with fstab UUID.
# Explanation: The UUID in the fstab line must match blkid exactly.
sudo blkid /dev/sdXN
grep -v '^#' /etc/fstab | grep '/mnt/labfs'

# Q16: Check filesystem safely after unmounting.
# Explanation: Run e2fsck only on an unmounted ext filesystem. Review prompts; do not run on a mounted filesystem.
sudo umount /mnt/labfs
sudo e2fsck -f /dev/sdXN

# Q17: Compare checking mounted vs unmounted filesystem safely.
# Explanation: A mounted filesystem is changing and must not be repaired with e2fsck. -n is a read-only/no-change check; use only after unmounting.
findmnt /mnt/labfs
# If mounted, do not run e2fsck; unmount first:
sudo umount /mnt/labfs
sudo e2fsck -fn /dev/sdXN

# Q18: Correct an intentionally incorrect fstab entry.
# Explanation: Correct the UUID, mount point, filesystem type and field count. Do not deliberately break the live system's fstab; practice on a VM snapshot or copied file.
sudo cp -a /etc/fstab /etc/fstab.before-lab-fix
sudo nano /etc/fstab
sudo findmnt --verify --verbose
sudo mount -a
findmnt /mnt/labfs

# Q19: Remove lab fstab entry and verify no automatic mount.
# Explanation: Keep the backup until cleanup is verified. Do not remove unrelated fstab entries.
sudo nano /etc/fstab
# Delete only the /mnt/labfs lab entry
sudo umount /mnt/labfs
sudo findmnt --verify --verbose
findmnt /mnt/labfs || echo 'Not mounted'

# Q20: Complete filesystem workflow and cleanup.
# Explanation: Use a dedicated test partition only. Do not format the system disk. Restore /etc/fstab if you made an unintended change.
lsblk -f
sudo mkdir -p /mnt/labfs
# After confirming the lab partition and UUID:
sudo mount /dev/sdXN /mnt/labfs
df -h /mnt/labfs
sudo umount /mnt/labfs
sudo e2fsck -fn /dev/sdXN
# Remove only the lab-created fstab line after testing
