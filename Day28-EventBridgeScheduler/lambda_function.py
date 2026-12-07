import datetime
import os
import uuid
import boto3

endpoint_url = os.environ.get("AWS_ENDPOINT_URL", "http://127.0.0.1:4566")
dynamodb = boto3.resource("dynamodb", endpoint_url=endpoint_url, region_name="us-east-1")
table = dynamodb.Table(os.environ["AUDIT_TABLE"])

def lambda_handler(event, context):
    run_id  = str(uuid.uuid4())
    timestamp   = datetime.datetime.now(datetime.timezone.utc).isoformat()

    table.put_item(
        Item ={
            "RunId" : run_id,
            "ExecutedAt" : timestamp,
            "TaskType" : "ScheduledCleanup",
            "Status" : "COMPLETED"
        }
    )

    print(f"Scheduled Audit Task Completed! RunID: {run_id} as {timestamp}.")
    return {"statusCode": 200, "run_id":run_id, "timestamp":timestamp}