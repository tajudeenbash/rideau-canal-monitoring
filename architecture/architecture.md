# Rideau Canal Cloud Architecture

```mermaid
flowchart TD
    A[Python Sensor Simulator] --> B[Azure IoT Hub]
    subgraph Azure Cloud
        B --> C[Azure Stream Analytics]
        C --> D[Azure Blob Storage]
        C --> E[Azure Cosmos DB]
        E --> F[Azure App Service - Node.js Express]
    end
    F --> G[Web Dashboard]
```

## Data Flow

1. Python generates simulated environmental readings.
2. Azure IoT Hub receives sensor events.
3. Stream Analytics calculates five-minute aggregations.
4. Blob Storage archives processed data.
5. Cosmos DB stores aggregated sensor readings.
6. Azure App Service hosts the Node.js dashboard.
7. The dashboard refreshes every 30 seconds.

## Cost Optimization

The application uses the F1 Free App Service plan.
Stream Analytics is stopped when testing is not required.
