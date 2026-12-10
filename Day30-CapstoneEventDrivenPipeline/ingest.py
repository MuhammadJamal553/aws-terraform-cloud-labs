import json
import os
import uuid
import boto3

endpoint_url = os.environ.get("AWS_ENDPOINT_URL", "http://127.0.0.1:4566")
events = boto3.client("events", endpoint_url=endpoint_url, region_name="us-east-1")

def lambda_handler(event, context):
    body = json.loads(event.get("body") or "{}")
    order_id = body.get("orderId", f"ORD-{str(uuid.uuid4())[:8].upper()}")
    amount = body.get("amount", 100)
    customer = body.get("customer", "Guest")

    order_payload = {
        "orderId": order_id,
        "customer": customer,
        "amount": amount,
        "status": "RECEIVED"
    }

    events.put_events(
        Entries=[
            {
                "Source": "capstone.orders",
                "DetailType": "OrderCreated",
                "Detail": json.dumps(order_payload),
                "EventBusName": os.environ["EVENT_BUS_NAME"]
            }
        ]
    )

    return {
        "statusCode": 202,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps({
            "message": "Order accepted into event pipeline",
            "order": order_payload
        })
    }
