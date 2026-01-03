# AWS Lab – Execution Steps (Click-by-Click Only)

This file contains **ONLY execution steps**.
Follow them **exactly** in the AWS Console.
No explanations. No theory.

---

## PRE-REQUISITE

1. Login to AWS Console
2. From the top-right corner, select region: **ap-south-1 (Mumbai)**

---

## 1. IAM – Create Role for Lambda

1. Open **IAM**

2. Click **Roles**

3. Click **Create role**

4. Select **AWS service**

5. Select **Lambda**

6. Click **Next**

7. Attach policies:

   * `AWSLambdaBasicExecutionRole`
   * `AmazonS3FullAccess` (only if S3 is used)

8. Click **Next**

9. Role name: `lambda-role`

10. Click **Create role**

---

## 2. S3 – Create Bucket

1. Open **S3**
2. Click **Create bucket**
3. Bucket name: `lambda-exam-bucket-<unique-number>`
4. Region: **ap-south-1**
5. Keep **Block all public access** ENABLED
6. Click **Create bucket**

---

## 3. Lambda – Create Function

1. Open **Lambda**
2. Click **Create function**
3. Select **Author from scratch**
4. Function name: `exam-lambda`
5. Runtime: **Python 3.9**
6. Execution role:

   * Select **Use an existing role**
   * Choose: `lambda-role`
7. Click **Create function**

---

## 4. Lambda – Add Code (Hello World)

1. Scroll to **Code source**
2. Delete existing code
3. Paste:

```python
def lambda_handler(event, context):
    return "Hello from AWS Lambda"
```

4. Click **Deploy**

---

## 5. Lambda – Test Function

1. Click **Test**
2. Event name: `test-event`
3. Click **Save**
4. Click **Test**
5. Confirm success output is visible

---

## 6. Lambda – View Logs

**Method 1**

1. Scroll to **Execution results**
2. Click **View logs in CloudWatch**

**Method 2**

1. Open **CloudWatch**
2. Click **Log groups**
3. Open `/aws/lambda/exam-lambda`
4. Open the latest **log stream**

---

## 7. Lambda – Add S3 Trigger

1. Open the Lambda function
2. Click **Add trigger**
3. Select **S3**
4. Bucket: `lambda-exam-bucket-<unique-number>`
5. Event type: **All object create events**
6. Check **I acknowledge**
7. Click **Add**

---

## 8. Lambda – Update Code for S3 Trigger

1. In **Code source**, replace code with:

```python
import urllib.parse

def lambda_handler(event, context):
    bucket = event['Records'][0]['s3']['bucket']['name']
    key = urllib.parse.unquote_plus(
        event['Records'][0]['s3']['object']['key']
    )
    print("Bucket:", bucket)
    print("File:", key)
```

2. Click **Deploy**

---

## 9. S3 – Trigger Lambda Execution

1. Open **S3**
2. Open your bucket
3. Click **Upload**
4. Upload any file
5. Click **Upload**

---

## 10. Verify Lambda Trigger Execution

1. Open **CloudWatch**
2. Go to **Log groups**
3. Open `/aws/lambda/exam-lambda`
4. Open the latest **log stream**
5. Confirm bucket name and file name are printed

---

## 11. EC2 – Launch Instance

1. Open **EC2**

2. Click **Instances**

3. Click **Launch instance**

4. Name: `exam-ec2`

5. AMI:

   * **Amazon Linux**

6. Instance type:

   * `t3.micro`

7. Key pair:

   * Select existing OR
   * Create new key pair

8. Network settings:

   * Allow **SSH (22)**
   * Allow **HTTP (80)**

9. Click **Launch instance**

---

## 12. EC2 – Connect and Install Apache

1. Select EC2 instance

2. Click **Connect**

3. Choose **EC2 Instance Connect**

4. Click **Connect**

5. Run:

```bash
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
```

---

## 13. EC2 – Verify Web Server

1. Copy EC2 **Public IPv4 address**
2. Open browser
3. Paste IP in address bar
4. Confirm Apache test page loads

---

## END OF AWS EXECUTION STEPS

