import datetime
import json
import os
import boto3

endpoint_url = os.environ.get("AWS_ENDPOINT_URL", "http://127.0.0.1:4566")
dynamodb = boto3.resource("dynamodb", endpoint_url=endpoint_url, region_name="us-east-1")
s3 = boto3.client("s3", endpoint_url=endpoint_url, region_name="us-east-1")

table = dynamodb.Table(os.environ["ORDERS_TABLE"])
bucket_name = os.environ["RECEIPTS_BUCKET"]

def lambda_handler(event, context):
    # EventBridge passes the order object inside the "detail" key
    detail = event.get("detail", event)
    order_id = detail["orderId"]
    timestamp = datetime.datetime.now(datetime.timezone.utc).isoformat()

    record = {
        "OrderId": order_id,
        "Customer": detail.get("customer", "Guest"),
        "Amount": str(detail.get("amount", 0)),
        "Status": "FULFILLED",
        "ProcessedAt": timestamp
    }

    # 1. Persist state in DynamoDB
    table.put_item(Item=record)

    # 2. Archive receipt object in S3
    s3_key = f"receipts/{order_id}.json"
    s3.put_object(
        Bucket=bucket_name,
        Key=s3_key,
        Body=json.dumps(record, indent=2),
        ContentType="application/json"
    )

    return {
        "status": "FULFILLED",
        "orderId": order_id,
        "s3Receipt": f"s3://{bucket_name}/{s3_key}"
    }
