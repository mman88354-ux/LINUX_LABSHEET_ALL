#!/usr/bin/env bash
# Lab 11 Archive Compression
# Commands are supplied for study; review safety notes before running.

# Q1: Create archive_lab and three text files with sample content.
# Explanation: The directory now contains three text files.
mkdir -p ~/archive_lab
printf 'First sample file\n' > ~/archive_lab/file1.txt
printf 'Second sample file\n' > ~/archive_lab/file2.txt
printf 'Third sample file\n' > ~/archive_lab/file3.txt
ls -l ~/archive_lab

# Q2: Create files.tar and verify it exists.
# Explanation: -c creates, -v lists processed files, and -f names the archive.
tar -cvf ~/files.tar -C ~ archive_lab
ls -lh ~/files.tar

# Q3: List tar contents without extracting.
# Explanation: The t option lists archive entries; it does not extract them.
tar -tvf ~/files.tar

# Q4: Extract files.tar into extracted_tar.
# Explanation: The archive contains the archive_lab directory, so it appears under extracted_tar/archive_lab.
mkdir -p ~/extracted_tar
tar -xvf ~/files.tar -C ~/extracted_tar
find ~/extracted_tar -type f

# Q5: Create gzip-compressed file and observe filename.
# Explanation: -k keeps the original; file1.txt.gz is created. Without -k, gzip normally removes the original.
gzip -k ~/archive_lab/file1.txt
ls -l ~/archive_lab/file1.txt*

# Q6: Decompress using gunzip and verify original.
# Explanation: -k keeps the compressed file. The original text file is restored/retained and can be compared.
gunzip -k ~/archive_lab/file1.txt.gz
cmp ~/archive_lab/file1.txt <(gzip -cd ~/archive_lab/file1.txt.gz) && echo 'Content matches'

# Q7: Create archive.tar.gz containing complete directory.
# Explanation: -z applies gzip compression to the tar archive.
tar -czvf ~/archive.tar.gz -C ~ archive_lab
ls -lh ~/archive.tar.gz

# Q8: List archive.tar.gz without extracting.
# Explanation: The t option lists; z tells tar to decompress gzip while reading.
tar -tzvf ~/archive.tar.gz

# Q9: Extract archive.tar.gz separately and verify.
# Explanation: Files should appear under extracted_targz/archive_lab.
mkdir -p ~/extracted_targz
tar -xzvf ~/archive.tar.gz -C ~/extracted_targz
find ~/extracted_targz -type f

# Q10: Create files.zip containing three selected files.
# Explanation: zip creates a ZIP archive containing the selected files.
cd ~/archive_lab && zip ~/files.zip file1.txt file2.txt file3.txt
ls -lh ~/files.zip

# Q11: List ZIP contents without extracting.
# Explanation: Lists names, sizes and dates without extracting.
unzip -l ~/files.zip

# Q12: Extract ZIP into extracted_zip.
# Explanation: -d chooses the destination directory.
mkdir -p ~/extracted_zip
unzip ~/files.zip -d ~/extracted_zip
find ~/extracted_zip -type f

# Q13: Extract only one selected file from ZIP.
# Explanation: Only file2.txt is extracted.
mkdir -p ~/one_file_only
unzip ~/files.zip file2.txt -d ~/one_file_only
ls -l ~/one_file_only

# Q14: ZIP an entire directory and verify.
# Explanation: -r includes files and subdirectories recursively.
cd ~ && zip -r archive_lab.zip archive_lab
unzip -l ~/archive_lab.zip

# Q15: Create gzip-compressed tar and explain tar vs gzip.
# Explanation: tar combines files into one archive; gzip compresses that archive. tar alone does not normally compress.
tar -czvf ~/combined.tar.gz -C ~ archive_lab
file ~/combined.tar.gz

# Q16: Create tar archive, add another file, verify it.
# Explanation: tar -r appends a file to an uncompressed tar archive. Do not use -r on a compressed .tar.gz archive.
tar -cvf ~/append.tar -C ~/archive_lab file1.txt file2.txt
printf 'Fourth file\n' > ~/archive_lab/file4.txt
tar -rvf ~/append.tar -C ~/archive_lab file4.txt
tar -tvf ~/append.tar

# Q17: Compare tar and tar.gz contents and sizes.
# Explanation: Both contain the directory; tar.gz is often smaller, but the exact result depends on the data.
tar -cvf ~/compare.tar -C ~ archive_lab
tar -czvf ~/compare.tar.gz -C ~ archive_lab
ls -lh ~/compare.tar ~/compare.tar.gz
tar -tf ~/compare.tar
tar -tzf ~/compare.tar.gz

# Q18: Decompress/extract tar.gz and ZIP into separate directories.
# Explanation: tar -xzf extracts gzip-compressed tar; unzip extracts ZIP archives.
mkdir -p ~/restore_targz ~/restore_zip
tar -xzvf ~/archive.tar.gz -C ~/restore_targz
unzip ~/files.zip -d ~/restore_zip
find ~/restore_targz ~/restore_zip -type f

# Q19: Back up practice directory and restore elsewhere.
# Explanation: The restored copy is placed in practice_restore/archive_lab.
tar -czvf ~/practice_backup.tar.gz -C ~ archive_lab
mkdir -p ~/practice_restore
tar -xzvf ~/practice_backup.tar.gz -C ~/practice_restore
find ~/practice_restore -type f

# Q20: Complete archive/compression workflow with verification.
# Explanation: Verify each archive by listing it and checking extracted files. The workflow demonstrates tar, gzip, gunzip, zip and unzip.
tar -cvf ~/final.tar -C ~ archive_lab
tar -tvf ~/final.tar
gzip -k ~/archive_lab/file1.txt
gunzip -k ~/archive_lab/file1.txt.gz
tar -czvf ~/final.tar.gz -C ~ archive_lab
tar -tzvf ~/final.tar.gz
zip -r ~/final.zip ~/archive_lab
unzip -l ~/final.zip
mkdir -p ~/final_restore_tar ~/final_restore_zip
tar -xzvf ~/final.tar.gz -C ~/final_restore_tar
unzip ~/final.zip -d ~/final_restore_zip
