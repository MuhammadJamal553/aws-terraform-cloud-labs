import base64
import json

def lambda_handler(event, context):
    print(f"Intercepted Batch of {len(event['Records'])}Kineses Data Stream Records.")

    for record in event['Records'] :
        encoded_data = record["kinesis"]["data"]
        decoded_payload = base64.b64decode(encoded_data).decode("utf-8")
        partition_key = record["kinesis"]["partitionKey"]

        print(f"Partition Key:{partition_key} | Decoded Payload: {decoded_payload}")

    return {"statusCode": 200, "body": "Kinesis Stream Batch processed Successfully"}