
# Rideau Canal Monitoring System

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

## Author

Bashiru Tajudeen Opeyemi

Algonquin College

Cloud Development and Operations

December 2026
