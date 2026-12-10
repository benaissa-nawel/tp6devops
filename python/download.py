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

s3.download_file(
    "university-documents",
    "rapports/rapport.pdf",
    "python/rapport_recupere.pdf",
)
print("Document telecharge avec succes.")