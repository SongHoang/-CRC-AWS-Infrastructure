# Cloud Resume Challenge

![alt text](./website-diagram.png "Diagram")

Services used:
- S3
- Route53
- DynamoDB
- AWS Lambda
- CloudFront
- API Gateway
- Terraform
- Gitlab CI/CD

This website uses multiple AWS services connected to display a static website. Main website files are hosted on S3, including images, files, and various code files. The Javascript within the website calls the API to update and grab the visitor counter. The API runs a Lambda function, which calls the DynamoDB database with a Python function. The function returns an incremented value, which then sends all the way back up to be displayed on the website.

The domain is hosted on Route53, with CloudFront managing the SSL encryption.

This uses IaaC methodology. Any updates, changes, deletions to infrastructure, are all recorded in GitLab. CI/CD done is with GitLab and Gitlab Runners.
 
When a new commit is pushed to the repo, a runner pushes out changes to AWS. Changes to the ront End such as website code (HTML, Javascript), will get uploaded to S3. Changes to the back end (Lambda), will upload the new python code to the Lambda function. 

To check out my journey throughout going through the different challenges I faced and how I overcame them, check out my writeup [here](./Cloud_Journey.md)


[Repo for front end](https://gitlab.com/crc2390650/crc-aws-frontend)

[Repo for back end](https://gitlab.com/crc2390650/crc-aws-backend)