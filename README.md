# langfuse-ai-observability-platform

AI Observability Platform built on Azure Kubernetes Service (AKS) using Langfuse, LiteLLM, Azure OpenAI and vLLM. The platform provides end-to-end visibility into LLM requests including prompts, responses, latency, token usage, cost, and traces.

## Architecture

```text
                    +-------------------+
                    |      Client       |
                    +---------+---------+
                              |
                              v
                    +-------------------+
                    |      LiteLLM      |
                    |    AI Gateway     |
                    +---------+---------+
                              |
                +-------------+-------------+
                |                           |
                v                           v
      +-------------------+     +-------------------+
      | Azure OpenAI      |     | vLLM              |
      | GPT-4.1-nano      |     | Qwen              |
      +-------------------+     +-------------------+
                |
                v
      +-------------------+
      |     Langfuse      |
      | AI Observability  |
      +---------+---------+
                |
     +----------+----------+
     |                     |
     v                     v
+------------+     +---------------+
| PostgreSQL |     |  ClickHouse   |
| Metadata   |     | Traces/Events |
+------------+     +---------------+
```

## Project Objective

Build an AI Observability Platform capable of:

- Tracking prompts and responses
- Monitoring request latency
- Tracking token consumption
- Tracking model usage
- Monitoring Azure OpenAI costs
- Comparing Azure OpenAI and Qwen responses
- Viewing end-to-end traces
- Understanding LLM application behavior

## Technology Stack

| Component | Purpose |
|------------|----------|
| AKS | Kubernetes Platform |
| LiteLLM | AI Gateway |
| Langfuse | AI Observability |
| PostgreSQL | Metadata Storage |
| ClickHouse | Trace and Analytics Storage |
| Azure OpenAI | Hosted LLM |
| vLLM | Self Hosted Inference Engine |
| Qwen | Open Source LLM |

## Request Flow

```text
Client
   |
   v
LiteLLM
   |
   +---- Azure OpenAI (GPT-4.1-nano)
   |
   +---- vLLM (Qwen)
   |
   v
Langfuse
   |
   +---- PostgreSQL
   |
   +---- ClickHouse
```

## What Langfuse Captures

### Prompt Tracking

```text
Prompt:
Explain Kubernetes in simple terms
```

### Response Tracking

```text
Response:
Kubernetes is a container orchestration platform...
```

### Latency Tracking

```text
Request Start Time
Request End Time
Total Latency
```

### Token Tracking

```text
Input Tokens
Output Tokens
Total Tokens
```

### Cost Tracking

```text
Azure OpenAI Cost
Per Request Cost
Total Usage Cost
```

### Model Tracking

```text
GPT-4.1-nano
Qwen
```

### Trace Tracking

```text
User Request
Gateway Processing
Model Execution
Response Generation
```

## Deployment Components

### Namespace

```text
langfuse
```

### Deployments

```text
langfuse
litellm
postgresql
clickhouse
```

### Services

```text
langfuse-service
litellm-service
postgres-service
clickhouse-service
```

## Validation Tests

### Azure OpenAI Request

```bash
curl http://<litellm-endpoint>/chat/completions
```

Verify:

- Request successful
- Trace visible in Langfuse
- Token usage recorded
- Cost recorded

### Qwen Request

```bash
curl http://<litellm-endpoint>/chat/completions
```

Verify:

- Request successful
- Trace visible in Langfuse
- Model captured as Qwen
- Latency visible

### Model Comparison

Verify:

- GPT traces visible
- Qwen traces visible
- Latency comparison available
- Token comparison available

## Langfuse UI Validation

Verify the following dashboards/pages:

- Traces
- Generations
- Sessions
- Prompt History
- Model Usage
- Token Usage
- Cost Analytics
- Request Details
- Latency Metrics

## Learning Outcomes

- AKS deployment of AI observability stack
- Langfuse architecture and components
- PostgreSQL and ClickHouse integration
- LiteLLM observability integration
- Azure OpenAI monitoring
- vLLM monitoring
- Token and cost analysis
- LLM trace investigation
- Multi-model observability

## Interview Talking Points

### AI Gateway

Implemented LiteLLM as a centralized AI Gateway for Azure OpenAI and self-hosted Qwen models.

### AI Observability

Implemented Langfuse to capture prompts, responses, latency, token usage, costs and traces for all LLM requests.

### Storage Layer

Used PostgreSQL for metadata storage and ClickHouse for high-volume trace and analytics storage.

### Multi-Model Visibility

Observed and compared Azure OpenAI and Qwen requests through a unified observability platform.

## Repository Structure

```text
langfuse-ai-observability-platform
│
├── terraform/
├── k8s/
│   ├── namespace.yaml
│   ├── langfuse/
│   ├── litellm/
│   ├── postgres/
│   └── clickhouse/
│
├── tests/
│   ├── azure-openai-test.sh
│   ├── qwen-test.sh
│   └── trace-validation.sh
│
└── README.md
```

## Conclusion

This project demonstrates how to build an enterprise-style AI Observability Platform on AKS using Langfuse, LiteLLM, Azure OpenAI and vLLM. The platform provides end-to-end visibility into LLM workloads through trace analysis, token monitoring, latency tracking, cost analysis and multi-model comparison.
