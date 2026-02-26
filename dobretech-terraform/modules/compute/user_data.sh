#!/bin/bash
yum update -y
yum install -y httpd php php-cli php-mbstring unzip awscli

# Configure AWS CLI default region
aws configure set region us-east-1

systemctl start httpd
systemctl enable httpd

# --- Deploy index.php with cool styling (under 16KB) ---
cat << 'EOF' > /var/www/html/index.php
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DobreTech | Deployed with Terraform</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #00c6fb 0%, #00b4db 40%, #0083b0 70%, #5dc9e2 100%);
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 500px;
            width: 100%;
            background: rgba(255, 255, 255, 0.97);
            padding: 40px;
            border-radius: 30px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.5);
            animation: slideUp 0.8s ease-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .terraform-badge {
            text-align: center;
            margin-bottom: 25px;
            padding: 12px;
            background: linear-gradient(135deg, #4040B0, #7B42BC);
            border-radius: 40px;
            color: white;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            font-size: 14px;
            box-shadow: 0 5px 15px rgba(64, 64, 176, 0.3);
        }

        h2 {
            color: #1a1a2e;
            margin-bottom: 10px;
            font-size: 32px;
            text-align: center;
            background: linear-gradient(135deg, #4040B0, #7B42BC);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
            padding-bottom: 15px;
            border-bottom: 2px solid #00b4db;
        }

        .badge-container {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-bottom: 25px;
        }

        .badge {
            padding: 6px 15px;
            background: linear-gradient(135deg, #00b4db, #0083b0);
            color: white;
            border-radius: 25px;
            font-size: 12px;
            font-weight: 500;
            box-shadow: 0 2px 8px rgba(0, 180, 219, 0.3);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        input[type="text"],
        input[type="email"],
        input[type="file"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="file"]:focus {
            outline: none;
            border-color: #7B42BC;
            box-shadow: 0 0 0 3px rgba(123, 66, 188, 0.1);
        }

        input[type="file"] {
            background: #f8f9fa;
            cursor: pointer;
        }

        button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #4040B0, #7B42BC);
            color: white;
            border: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 10px;
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(64, 64, 176, 0.4);
        }

        .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 12px;
            color: #888;
        }

        .version {
            padding: 4px 10px;
            background: #f0f0f0;
            border-radius: 20px;
            display: inline-block;
            margin-bottom: 10px;
            font-size: 10px;
            color: #666;
        }

        .footer span {
            color: #7B42BC;
            font-weight: bold;
        }

        @media (max-width: 600px) {
            .container { padding: 25px; }
            h2 { font-size: 28px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="terraform-badge">
            ⚡ DEPLOYED WITH TERRAFORM ⚡
        </div>
        
        <h2>DobreTech</h2>
        <div class="subtitle">Infrastructure as Code on AWS</div>
        
        <div class="badge-container">
            <div class="badge">Auto Scaling Active</div>
            <div class="badge">Multi-AZ Deployment</div>
        </div>

        <form action="upload.php" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="John Doe" required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="john@example.com" required>
            </div>

            <div class="form-group">
                <label>Upload Photo</label>
                <input type="file" name="photo" accept="image/*" required>
            </div>

            <button type="submit">Submit Form</button>
        </form>

        <div class="footer">
            <div class="version">v2.0 • Terraform Managed</div>
            <p>Deployed with <span>❤️</span> using <span>Terraform</span> on <span>AWS</span></p>
            <p style="font-size: 10px; margin-top: 8px;">High Availability • Disaster Recovery • Auto Scaling</p>
        </div>
    </div>
</body>
</html>
EOF

# --- Deploy upload.php with Terraform variables ---
cat << 'EOF' > /var/www/html/upload.php
<?php
$s3Bucket = '${bucket_name}';
$snsTopicArn = '${sns_topic_arn}';

$name = $_POST['name'] ?? '';
$email = $_POST['email'] ?? '';

if (!isset($_FILES['photo']) || $_FILES['photo']['error'] != UPLOAD_ERR_OK) {
    die('Error: No photo uploaded or upload failed.');
}

$ext = pathinfo($_FILES['photo']['name'], PATHINFO_EXTENSION);
$filename = 'uploads/' . time() . '.' . $ext;
$tmpFile = sys_get_temp_dir() . DIRECTORY_SEPARATOR . bin2hex(random_bytes(6));

if (!move_uploaded_file($_FILES['photo']['tmp_name'], $tmpFile)) {
    die('Error: Failed to move uploaded file.');
}

// Upload to S3
$uploadCmd = "aws s3 cp " . escapeshellarg($tmpFile) . " s3://$s3Bucket/$filename --acl private";
exec($uploadCmd, $output, $returnVar);

if ($returnVar !== 0) {
    unlink($tmpFile);
    die('Error: Failed to upload to S3.');
}

// Send SNS Notification
$message = "New DobreTech Form Submission\nName: $name\nUser Email: $email\nPhoto URL: s3://$s3Bucket/$filename";
$subject = "DobreTech Form Submission";

$escapedMessage = escapeshellarg($message);
$escapedSubject = escapeshellarg($subject);

$snsCmd = "aws sns publish --topic-arn $snsTopicArn --message $escapedMessage --subject $escapedSubject";
exec($snsCmd, $snsOutput, $snsReturnVar);

unlink($tmpFile);

if ($snsReturnVar !== 0) {
    die('Error: Failed to send SNS notification.');
}

echo "<h3>Thank you, " . htmlspecialchars($name) . "! Your photo was uploaded and notifications sent.</h3>";
?>
EOF

# Set permissions and restart
chown apache:apache /var/www/html/*.php
chmod 644 /var/www/html/*.php
systemctl restart httpd