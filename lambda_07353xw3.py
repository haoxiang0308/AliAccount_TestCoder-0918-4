import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): Event data passed to the Lambda function
    context (object): Runtime information of the Lambda function
    
    Returns:
    dict: Response object with success message
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! Lambda function executed successfully.",
            "status": "success"
        })
    }
    
    return response


# Example usage (optional, for local testing)
if __name__ == "__main__":
    # Simulate a Lambda event and context for local testing
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'function_version': '$LATEST',
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test_lambda',
        'memory_limit_in_mb': '128',
        'aws_request_id': 'c6af9ac6-7b61-11e6-9a4c-9801bba71624',
        'log_group_name': '/aws/lambda/test_lambda',
        'log_stream_name': '2016/11/14/[$LATEST]f2d4b2eb4a1548438e8bb2231b2e9d05'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))