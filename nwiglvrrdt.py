import json

def lambda_handler(event, context):
    "
    AWS Lambda function that returns a success message
    "
    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success!',
            'status': 'completed'
        }),
        'headers': {
            'Content-Type': 'application/json'
        }
    }
