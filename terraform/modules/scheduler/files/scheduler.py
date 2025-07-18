import boto3
import os
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

ec2 = boto3.client('ec2')

def lambda_handler(event, context):
    instance_ids = os.environ['INSTANCE_IDS'].split(',')
    action = event.get('action')

    try:
        if action == 'start':
            response = ec2.start_instances(InstanceIds=instance_ids)
            logger.info(f"Started instances: {instance_ids}")
        elif action == 'stop':
            response = ec2.stop_instances(InstanceIds=instance_ids)
            logger.info(f"Stopped instances: {instance_ids}")
        else:
            logger.error(f"Unknown action: {action}")
            return {
                'statusCode': 400,
                'body': f"Unknown action: {action}"
            }

        return {
            'statusCode': 200,
            'body': f"Instances {action}ed successfully"
        }
    except Exception as e:
        logger.error(f"Error occurred: {e}")
        return {
            'statusCode': 500,
            'body': f"Error: {e}"
        }