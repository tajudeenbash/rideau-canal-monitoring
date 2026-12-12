
# Rideau Canal Monitoring System
## Video Demonstration

The video demonstrates the end-to-end implementation of the Rideau Canal Monitoring System, including Python sensor simulation, Azure IoT Hub, Stream Analytics, Cosmos DB, Blob Storage, Azure App Service and the live monitoring dashboard.

[Watch the Project Video Demonstration](https://youtu.be/j1lSsjD655M)
## Project Overview

The Rideau Canal Monitoring System is a cloud-based IoT monitoring solution developed using Microsoft Azure. The system simulates environmental sensor readings, processes streaming data, stores aggregated results, and displays information through a web dashboard.

This project is an educational simulation and is not intended to provide actual skating safety advice.

## Project Objectives

- Simulate environmental sensor readings.
- Send sensor data to Azure IoT Hub.
- Process streaming data using Azure Stream Analytics.
- Calculate five-minute sensor aggregations.
- Store processed data in Azure Cosmos DB.
- Archive data using Azure Blob Storage.
- Display monitoring results through a cloud-hosted dashboard.

## Monitoring Locations

- Dow's Lake
- Fifth Avenue
- National Arts Centre (NAC)

## Sensor Measurements

- Ice thickness (cm)
- Surface temperature (°C)
- External temperature (°C)
- Snow accumulation (cm)

## System Architecture

```mermaid
flowchart TD
    A[Python Sensor Simulator] --> B[Azure IoT Hub]
    B --> C[Azure Stream Analytics]
    C --> D[Azure Blob Storage]
    C --> E[Azure Cosmos DB]
    E --> F[Node.js Express Dashboard]
    F --> G[Azure App Service]
    G --> H[Web Browser]
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Sensor data simulation |
| Azure IoT Hub | Sensor data ingestion |
| Azure Stream Analytics | Real-time data processing |
| Azure Blob Storage | Historical data storage |
| Azure Cosmos DB | Aggregated data storage |
| Node.js | Backend runtime |
| Express.js | Web server |
| HTML, CSS and JavaScript | Dashboard interface |
| Azure App Service | Cloud application hosting |
| GitHub | Source control and documentation |

## Azure Resources

- Resource group: rg-rideau-canal
- Stream Analytics job: rideau-stream-analytics
- Cosmos DB account: rideau-bashiru-cosmos
- Database: RideauCanalDB
- Container: SensorAggregations
- Web App: rideau-bashiru-dashboard-2026
- App Service plan: F1 Free
- Application runtime: Node.js 24 LTS

## Project Repositories

### Monitoring Documentation

https://github.com/tajudeenbash/rideau-canal-monitoring

### Sensor Simulation

https://github.com/tajudeenbash/rideau-canal-sensor-simulation

### Web Dashboard

https://github.com/tajudeenbash/rideau-canal-dashboard

## Azure Dashboard

https://rideau-bashiru-dashboard-2026.azurewebsites.net

## Data Processing

The sensor simulator generates environmental readings for three monitoring locations.

Azure Stream Analytics processes incoming sensor events using five-minute aggregation windows.

The aggregated results are stored in Azure Cosmos DB and retrieved by the Node.js dashboard.

The dashboard automatically refreshes every 30 seconds and identifies data as stale when the aggregation window ended more than 10 minutes ago.

## Security

- Azure credentials are stored in environment variables.
- Local .env files are excluded from Git.
- The dashboard uses a read-only Cosmos DB key.
- Cloud application settings are configured through Azure App Service.
- Credentials must not be published in public repositories.

## Cost Optimization

The project uses an Azure for Students subscription.

The dashboard is hosted using the F1 Free App Service plan. Stream Analytics and the sensor simulator are stopped when active testing is not required to reduce unnecessary resource consumption.

## Testing and Results

The dashboard successfully retrieved historical sensor data from Azure Cosmos DB.

| Location | Ice Thickness | Surface Temperature |
|---|---:|---:|
| Dow's Lake | 28.91 cm | -3.30°C |
| Fifth Avenue | 31.61 cm | -3.95°C |
| NAC | 29.40 cm | -3.01°C |

These values represent simulated historical readings.

Final live-streaming validation and hosted dashboard verification are pending.

## Project Evidence

Project screenshots will be stored in the screenshots directory.

Architecture documentation will be stored in the architecture directory.

The Stream Analytics SQL query will be stored in the queries directory.

## Conclusion

The Rideau Canal Monitoring System demonstrates how Azure cloud services can be integrated to support IoT data ingestion, stream processing, cloud storage and web-based monitoring.

The project provides practical experience in cloud development, data streaming, application deployment, security and cost optimization.
## Results and Analysis

The Rideau Canal Monitoring System successfully processed simulated environmental readings from three monitoring locations using Microsoft Azure.

### Sample Results

| Location | Average Ice Thickness | Average Surface Temperature | Readings | Simulated Status |
|---|---:|---:|---:|---|
| Dow's Lake | 30.27 cm | -4.03°C | 30 | Safe |
| Fifth Avenue | 31.38 cm | -3.44°C | 30 | Safe |
| NAC | 30.22 cm | -2.88°C | 30 | Safe |

### Data Analysis

- The simulator generates readings every 10 seconds.
- Each location produces 30 readings per complete five-minute window.
- The three locations produce approximately 90 readings every five minutes.
- The average ice thickness across the three locations was 30.62 cm.
- Fifth Avenue recorded the highest average ice thickness.
- Azure Stream Analytics successfully calculated five-minute aggregations.
- The dashboard refreshes automatically every 30 seconds.
- Historical charts allow users to compare environmental conditions across locations.

These results are based on simulated data and are not intended to provide actual skating safety advice.

## Challenges and Solutions

### IoT Connectivity

Unexpected device disconnections occurred during testing. After troubleshooting, the simulator resumed sending readings successfully from all three locations.

### Data Processing

Five-minute aggregation windows were used to summarize incoming sensor readings and reduce the volume of records stored in the database.

### Cloud Hosting

The dashboard was deployed using the Azure App Service Free F1 plan to minimize hosting costs.

### Data Freshness

Stale data detection was implemented to identify readings that are more than ten minutes old.

## Reflection and Lessons Learned

This project improved my understanding of cloud-based IoT systems and real-time data processing.

I learned how to:

- Connect simulated IoT devices to Azure IoT Hub.
- Process streaming data using Azure Stream Analytics.
- Store structured JSON records in Azure Cosmos DB.
- Archive historical data using Azure Blob Storage.
- Deploy a Node.js dashboard using Azure App Service.
- Monitor cloud resources and troubleshoot connectivity issues.
- Manage source code and documentation using GitHub.

## Future Improvements

- Implement automated email alerts.
- Add more monitoring locations.
- Improve dashboard accessibility.
- Implement managed identities for secure service authentication.
- Add predictive analytics using machine learning.

## Project Links

- Main repository: https://github.com/tajudeenbash/rideau-canal-monitoring
- Sensor simulation: https://github.com/tajudeenbash/rideau-canal-sensor-simulation
- Dashboard source code: https://github.com/tajudeenbash/rideau-canal-dashboard
- Live dashboard: https://rideau-bashiru-dashboard-2026.azurewebsites.net

## Video Demonstration

Video link: [Insert demonstration video link here]

## Conclusion

The Rideau Canal Monitoring System demonstrates an end-to-end cloud-based IoT solution using Microsoft Azure. The system successfully integrates sensor simulation, data ingestion, stream processing, database storage, historical archiving and cloud-hosted visualization.
## Author

Bashiru Tajudeen Opeyemi

Algonquin College

Cloud Development and Operations

December 2026
