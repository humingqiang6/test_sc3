def lambda_handler(event, context):
    # Return a success message
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!'
    }
