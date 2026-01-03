#!/bin/bash

set -e

############################################
# GIT PRACTICAL SCRIPT
# Purpose: Execute all essential Git tasks
# Suitable for lab / exam usage
############################################

echo "===== Git Practical Started ====="

############################################
# 1. Verify Git Installation
############################################

git --version # verification

############################################
# 2. Configure Git User (Local Scope)
# (Safe for exams – does not affect global config)
############################################

git config --global user.name "exam-user"
git config --global user.email "exam-user@example.com"

# verification
git config --global --list # verification

############################################
# 3. Create a New Git Repository
############################################

WORKDIR=$(pwd)/git_exam_repo
mkdir -p $WORKDIR
cd $WORKDIR

git init

# verification
ls -a | grep .git # verification

############################################
# 4. Create Files and Check Status
############################################

echo "Hello Git Exam" > file1.txt
echo "Git Practical Content" > file2.txt

git status

############################################
# 5. Stage Files
############################################

git add file1.txt
git status

git add .
git status

############################################
# 6. Commit Changes
############################################

git commit -m "Initial commit for git practical"

# verification
git log --oneline # verification

############################################
# 7. Modify File and Track Changes
############################################

echo "Updated content" >> file1.txt

git status
git diff

############################################
# 8. Commit Updated Changes
############################################

git add file1.txt
git commit -m "Updated file1.txt"

# verification
git log --oneline # verification

############################################
# 9. Create and Switch Branch
############################################

git branch test-branch
git checkout test-branch

# verification
git branch # verification

############################################
# 10. Make Changes in Branch
############################################

echo "Branch specific change" > branch.txt
git add branch.txt
git commit -m "Added branch specific file"

# verification
git log --oneline --decorate # verification

############################################
# 11. Merge Branch into Main
############################################

git checkout master
git merge test-branch

# verification
git log --oneline --decorate # verification

############################################
# 12. (Optional) Add Remote Repository
# Uncomment only if internet & GitHub are available
############################################

# git remote add origin https://github.com/<username>/<repo>.git
# git push -u origin master

############################################
# END
############################################

echo "Git Practical Successfully Finished."
