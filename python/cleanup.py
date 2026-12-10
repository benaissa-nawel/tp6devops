import os
import boto3
from botocore.config import Config
from dotenv import load_dotenv

load_dotenv()

s3 = boto3.client(
    "s3",
    endpoint_url="http://localhost:9000",
    aws_access_key_id=os.getenv("MINIO_ROOT_USER"),
    aws_secret_access_key=os.getenv("MINIO_ROOT_PASSWORD"),
    region_name="us-east-1",
    config=Config(s3={"addressing_style": "path"}),
)

bucket = "university-documents"
response = s3.list_object_versions(Bucket=bucket)

objects = []
for version in response.get("Versions", []):
    objects.append({"Key": version["Key"], "VersionId": version["VersionId"]})

for marker in response.get("DeleteMarkers", []):
    objects.append({"Key": marker["Key"], "VersionId": marker["VersionId"]})

if objects:
    s3.delete_objects(Bucket=bucket, Delete={"Objects": objects})

print("Nettoyage du bucket termine.")