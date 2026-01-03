#!/bin/bash

set -e

############################################
# DOCKER PRACTICAL SCRIPT
# Purpose: Execute all essential Docker tasks
# Suitable for lab / exam usage
############################################

echo "===== Docker Practical Started ====="

############################################
# 1. Verify Docker Installation
############################################

docker --version # verification
sudo docker info > /dev/null # verification

############################################
# 2. List Images and Containers
############################################

docker images
docker ps
docker ps -a

############################################
# 3. Run NGINX Container
############################################

echo "Running NGINX container on port 8081"
sudo docker pull nginx
sudo docker run -d -p 8081:80 --name nginx_test nginx

# verification
docker ps | grep nginx_test # verification

############################################
# 4. Run Apache (httpd) Container
############################################

echo "Running Apache container on port 8082"
sudo docker pull httpd
sudo docker run -d -p 8082:80 --name apache_test httpd

# verification
docker ps | grep apache_test # verification

############################################
# 5. Create Custom Apache Docker Image
############################################

echo "Creating custom Apache Docker image"

WORKDIR=$(pwd)/docker_apache_exam
mkdir -p $WORKDIR
cd $WORKDIR

cat <<EOF > index.html
<html>
  <body>
    <h1>Docker Apache Exam Page</h1>
  </body>
</html>
EOF

cat <<EOF > Dockerfile
FROM httpd
COPY index.html /usr/local/apache2/htdocs/
EOF

sudo docker build -t myapache:v1 .

# verification
docker images | grep myapache # verification

############################################
# 6. Run Custom Apache Image
############################################

sudo docker run -d -p 8090:80 --name myapache_container myapache:v1

# verification
docker ps | grep myapache_container # verification

############################################
# 7. Modify index.html and Copy into Container
############################################

echo "Updating index.html inside running container"

cat <<EOF > index.html
<html>
  <body>
    <h1>Updated Docker Apache Page</h1>
  </body>
</html>
EOF

sudo docker cp index.html myapache_container:/usr/local/apache2/htdocs/

# verification
sudo docker exec myapache_container ls /usr/local/apache2/htdocs/ # verification

############################################
# 8. Save and Load Docker Image
############################################

echo "Exporting Docker image"
sudo docker save myapache:v1 > myapache_v1.tar

# verification
ls myapache_v1.tar # verification

echo "Importing Docker image back"
sudo docker load < myapache_v1.tar

############################################
# 9. Docker Logs and Exec
############################################

sudo docker logs myapache_container
sudo docker exec myapache_container echo "Container exec successful" # verification

############################################
# 10. Cleanup (Optional – comment out if needed)
############################################

echo "Cleaning up containers"
sudo docker stop nginx_test apache_test myapache_container
sudo docker rm nginx_test apache_test myapache_container

############################################
# END
############################################

echo "Docker Practical Successfully Finished."
