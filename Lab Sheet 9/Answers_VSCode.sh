#!/usr/bin/env bash
# Lab 09 Disk Storage Management
# Commands are supplied for study; review safety notes before running.

# Q1: Display mounted file systems and disk usage.
# Explanation: Lists filesystem, 1K-block totals, used, available, use percentage and mount point.
df

# Q2: Display usage in human-readable format.
# Explanation: Read the Size, Used, Avail, Use% and Mounted on columns.
df -h

# Q3: Display current directory size.
# Explanation: du reports disk space used by files/directories under the current directory.
du .

# Q4: Show directory sizes human-readably.
# Explanation: Sort largest first if desired: du -h --max-depth=1 . | sort -h.
du -h --max-depth=1 .

# Q5: Show selected directory including subdirectories.
# Explanation: -s gives a total; -h makes the size human-readable. Replace path as needed.
du -sh ~/Documents

# Q6: List block devices, disks and partitions.
# Explanation: Shows device tree, size, type and mount points.
lsblk

# Q7: Identify disk names, partitions, sizes, types and mount points.
# Explanation: Device names vary by system; identify a dedicated test device.
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

# Q8: Display additional filesystem information.
# Explanation: Shows filesystem type, label, UUID and mount points.
lsblk -f

# Q9: Identify mounted filesystems and mount points.
# Explanation: findmnt presents the mount tree and source/target information.
findmnt
# or:
mount | column -t

# Q10: Create mount point /mnt/labdisk.
# Explanation: This creates a mount-point directory; it does not create or attach a filesystem.
sudo mkdir -p /mnt/labdisk
ls -ld /mnt/labdisk

# Q11: Mount a suitable test partition.
# Explanation: Never guess the device name. Do not mount or format your system/root partition.
lsblk -f
# Replace /dev/sdXN with a verified dedicated test partition:
sudo mount /dev/sdXN /mnt/labdisk
findmnt /mnt/labdisk

# Q12: Display mounted disk usage.
# Explanation: Shows capacity and usage for the filesystem mounted at that path.
df -h /mnt/labdisk

# Q13: Create and verify a test file.
# Explanation: The file is stored on the mounted filesystem if the mount succeeded.
sudo sh -c 'echo Lab test > /mnt/labdisk/test.txt'
ls -l /mnt/labdisk/test.txt
df -h /mnt/labdisk

# Q14: Unmount and verify.
# Explanation: Unmounting detaches the filesystem; files remain on the device.
sudo umount /mnt/labdisk
findmnt /mnt/labdisk || echo 'Not mounted'

# Q15: Find why unmounting fails and safely release process.
# Explanation: A process may have its working directory or open files there. Close it normally; do not use forced/lazy unmount as the first fix.
sudo fuser -vm /mnt/labdisk
# Close shells/apps using the mount, then:
sudo umount /mnt/labdisk

# Q16: Display partition table.
# Explanation: Replace /dev/sdX with the verified test disk (not a partition). Review partition sizes and types.
sudo fdisk -l /dev/sdX

# Q17: Create a practice partition on a dedicated virtual/test disk.
# Explanation: Destructive if the wrong disk is selected. Use a disposable virtual disk only; never modify the system disk. For a guided alternative use a VM snapshot.
sudo fdisk /dev/sdX
# In fdisk: n (new), accept suitable defaults, w (write)
sudo partprobe /dev/sdX
lsblk /dev/sdX

# Q18: Create filesystem and verify it on the practice partition.
# Explanation: mkfs destroys existing data on the target partition. Confirm the device and backup before running.
# ONLY on a verified empty lab partition:
sudo mkfs.ext4 /dev/sdXN
sudo mount /dev/sdXN /mnt/labdisk
df -h /mnt/labdisk
lsblk -f
findmnt /mnt/labdisk

# Q19: Unmount and inspect after unmounting.
# Explanation: The partition remains visible in lsblk, but the mount point should be blank.
sudo umount /mnt/labdisk
findmnt /mnt/labdisk || echo 'Not mounted'
lsblk -f

# Q20: Complete storage workflow.
# Explanation: Replace the example device only after verifying it is a dedicated test partition. Do not format or partition a production/system disk.
lsblk -f
df -h
sudo mkdir -p /mnt/labdisk
# Mount only a verified lab partition:
sudo mount /dev/sdXN /mnt/labdisk
echo test | sudo tee /mnt/labdisk/test.txt
df -h /mnt/labdisk
sudo umount /mnt/labdisk
findmnt /mnt/labdisk || echo 'Unmounted'
