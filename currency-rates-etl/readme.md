# Currency Rates ETL Pipeline

## About the Project
The Currency Rates ETL Pipeline is a cloud-based project designed to collect currency exchange rates from a public API and process the data into Indian Rupees (INR).

## Project Objectives
- Fetch real-time currency exchange rates using a public API.
- Extract and transform currency data.
- Convert currency rates into INR.
- Store processed data in Amazon S3.
- Send email notifications using Amazon SNS.

## Technologies Used
- JavaScript (Node.js)
- AWS Lambda
- Amazon S3
- Amazon SNS
- Public Currency Exchange Rate API

## Project Workflow
1. **Extract:** Fetch currency exchange rate data from a public API.
2. **Transform:** Process the fetched data and convert rates into INR.
3. **Load:** Store the transformed data in an Amazon S3 bucket.
4. **Notification:** Use Amazon SNS for sending notifications.

## Project Structure
- `index.mjs` – JavaScript Lambda function code.
- `README.md` – Project documentation.
- `screenshots/` – Project screenshots and progress evidence.

## Current Status
Project is currently under development. Some components are being implemented and tested.

## Future Improvements
- Improve error handling.
- Test the complete ETL workflow.
- Improve notification functionality.
- Automate the complete pipeline.

## Author
Mohammed Shoeb Shaikh
