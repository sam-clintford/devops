#!/bin/bash

set -e

############################################
# DOCKER HUB PRACTICAL SCRIPT
# Purpose: Tag, push, pull Docker images
############################################

echo "===== Docker Hub Practical Started ====="

############################################
# 1. Verify Docker
############################################

docker --version # verification

############################################
# 2. Build Sample Docker Image
############################################

WORKDIR=~/dockerhub_exam
mkdir -p "$WORKDIR"
cd "$WORKDIR"

cat <<EOF > Dockerfile
FROM nginx
COPY index.html /usr/share/nginx/html/
EOF

cat <<EOF > index.html
<html>
  <body>
    <h1>Docker Hub Exam Image</h1>
  </body>
</html>
EOF

docker build -t exam-nginx:v1 .

# verification
docker images | grep exam-nginx # verification

############################################
# 3. Login to Docker Hub
############################################

echo "Login to Docker Hub (manual input required)"
docker login

############################################
# 4. Tag Image for Docker Hub
# EDIT username if needed
############################################

DOCKERHUB_USERNAME=your_dockerhub_username  # EDIT THIS

docker tag exam-nginx:v1 $DOCKERHUB_USERNAME/exam-nginx:v1

# verification
docker images | grep $DOCKERHUB_USERNAME # verification

############################################
# 5. Push Image to Docker Hub
############################################

docker push $DOCKERHUB_USERNAME/exam-nginx:v1

############################################
# 6. Pull Image from Docker Hub
############################################

docker pull $DOCKERHUB_USERNAME/exam-nginx:v1

############################################
# 7. Run Image from Docker Hub
############################################

docker run -d -p 8085:80 $DOCKERHUB_USERNAME/exam-nginx:v1

# verification
docker ps | grep exam-nginx # verification

############################################
# END
############################################

echo "Docker Hub Practical Successfully Finished."
