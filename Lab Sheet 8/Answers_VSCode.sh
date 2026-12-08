#!/usr/bin/env bash
# Lab 08 Package Management
# Commands are supplied for study; review safety notes before running.

# Q1: Display RPM version and verify availability.
# Explanation: This lab targets Red Hat Enterprise Linux, Rocky Linux or AlmaLinux. Kali/Ubuntu normally use APT/dpkg instead of DNF/RPM.
rpm --version
command -v rpm

# Q2: Display DNF version.
# Explanation: If dnf is absent, use a supported RHEL-family environment; do not substitute apt if the task specifically requires dnf.
dnf --version
command -v dnf

# Q3: Check whether a package is installed.
# Explanation: Replace bash with the selected package. Output reports the installed version or says it is not installed.
rpm -q bash

# Q4: Display detailed package information.
# Explanation: Shows package name, version, release, architecture, install date, vendor and description.
rpm -qi bash

# Q5: List files installed by an RPM package.
# Explanation: Lists paths recorded in the RPM database.
rpm -ql bash

# Q6: Identify which package owns a file.
# Explanation: Returns the package that owns the specified installed file.
rpm -qf /bin/bash

# Q7: Display installation date and package information.
# Explanation: Use a package known to be installed.
rpm -qi bash | grep -E 'Name|Version|Release|Install Date|Architecture'

# Q8: List configured DNF repositories.
# Explanation: Shows repository IDs and enabled/disabled status.
dnf repolist --all

# Q9: Display details of a repository.
# Explanation: Replace baseos with an ID shown by dnf repolist --all.
dnf repoinfo baseos

# Q10: Search repositories for a package.
# Explanation: Searches enabled repositories by name/keyword.
dnf search tree

# Q11: Install a suitable package and verify.
# Explanation: Review the transaction prompt before confirming installation.
sudo dnf install tree
rpm -q tree

# Q12: Verify installed version with RPM and DNF.
# Explanation: Both commands show installed package details/version.
rpm -q tree
dnf info installed tree

# Q13: Display available updates without applying them.
# Explanation: Exit status 100 can mean updates are available; this is not necessarily an error.
dnf check-update

# Q14: Update one selected package.
# Explanation: Review the proposed transaction before confirming.
sudo dnf upgrade tree
rpm -q tree

# Q15: Update all packages with available updates.
# Explanation: Run only on a lab/test system or with permission; review changes and ensure backups are available.
sudo dnf upgrade
dnf check-update

# Q16: Remove a selected test package.
# Explanation: Check the dependency-removal list before confirming. A 'not installed' response verifies removal.
sudo dnf remove tree
rpm -q tree

# Q17: Identify repository providing a package.
# Explanation: If repoquery is unavailable, install/enable the DNF plugins package appropriate to the OS or use dnf list --showduplicates tree.
dnf repoquery --info tree

# Q18: Display DNF transaction history.
# Explanation: Shows transaction IDs and details of the latest transaction.
dnf history
dnf history info last

# Q19: Complete RPM/DNF workflow.
# Explanation: Use a nonessential test package. Inspect each transaction and verify package state after every step.
rpm -q tree || true
sudo dnf install tree
rpm -qi tree
dnf info installed tree
sudo dnf upgrade tree
sudo dnf remove tree

# Q20: Clean up lab package/repository changes.
# Explanation: Do not remove system packages or alter repository files unless the lab created them. Restore only lab-specific repository changes from a backup.
rpm -q tree || true
dnf repolist --all
# If tree was installed only for this lab:
sudo dnf remove tree
