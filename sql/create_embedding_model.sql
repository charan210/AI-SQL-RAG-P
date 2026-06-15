-- Create Database Master Key

IF NOT EXISTS (
    SELECT *
    FROM sys.symmetric_keys
    WHERE name = '##MS_DatabaseMasterKey##'
)
CREATE MASTER KEY
ENCRYPTION BY PASSWORD = 'YourStrongPassword123!';
GO

-- Create Managed Identity Credential

CREATE DATABASE SCOPED CREDENTIAL
[https://YOUR-ENDPOINT.openai.azure.com]
WITH IDENTITY = 'Managed Identity',
SECRET = '{"resourceid":"https://cognitiveservices.azure.com"}';
GO

-- Create External Embedding Model

CREATE EXTERNAL MODEL my_embedding_model
WITH (
    LOCATION='https://YOUR-ENDPOINT.openai.azure.com/openai/deployments/text-embedding-3-small/embeddings?api-version=2024-10-21',
    API_FORMAT='Azure OpenAI',
    MODEL_TYPE=EMBEDDINGS,
    MODEL='text-embedding-3-small',
    CREDENTIAL=[https://YOUR-ENDPOINT.openai.azure.com]
);
GO