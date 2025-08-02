# Test Case Generator – Local‑only Edition

This project generates documentation‑grounded manual test cases entirely on
your machine.  There are **no external API calls** and **no paid models**;
everything runs locally using free, open‑source components.

## Goal

Provide a beginner‑friendly implementation that takes a user story plus
scenarios, retrieves relevant context from uploaded documents, and produces
structured test cases (Title, Action Steps, Expected Results, Citations).
Approved cases can be exported to Excel or CSV.

## Stack

- **LLM runtime:** Ollama
- **Generation model:** `llama3.1:8b-instruct-q4_K_M` (fallback `qwen2.5:7b-instruct-q4_K_M`)
- **Embedding model:** `nomic-embed-text` (fallback `bge-m3`)
- **Vector store:** Qdrant (Docker)
- **Database:** Postgres (Docker)
- **Backend:** .NET 8 Web API + Worker (Quartz)
- **Frontend:** React + Vite + TypeScript

## Local Quickstart

Follow these steps to run the entire system locally:

1. **Start infrastructure**

   ```bash
   cd infra
   docker compose up -d
   # On first run the init container will automatically pull the required models
   ```

2. **Start the backend API**

   ```bash
   cd ../backend/src/Api
   dotnet run
   ```

3. **Start the worker (indexer)**

   ```bash
   cd ../Worker
   dotnet run
   ```

4. **Start the frontend**

   ```bash
   cd ../../frontend/web
   npm install
   npm run dev
   ```

5. **Open the application**

   Visit [http://localhost:5173](http://localhost:5173) in your browser.
   Create a project, upload documents, generate test cases, review/approve
   them and export as XLSX/CSV.

## Configuration

All configuration is stored in `backend/appsettings.Development.json`.  You can
adjust the models used (`Models.llm` and `Models.embed`), vector store URL,
database connection string, and generation parameters (max cases and
temperature) without writing code.

## Privacy

Everything happens locally.  All documents, embeddings, vectors and LLM
generations are stored on your machine.  No data is sent to third‑party
services unless you explicitly change the configuration.

## Repository Structure

```
/
├─ backend/               # .NET Web API + Worker + Shared + tests
│  ├─ Tcg.sln             # solution file
│  ├─ appsettings.Development.json
│  ├─ data/uploads/       # uploaded documents (runtime)
│  ├─ src/Api             # API project
│  ├─ src/Worker          # background worker
│  └─ src/Shared          # shared DTOs and schema
├─ frontend/
│  └─ web/                # Vite React + TypeScript app
├─ infra/
│  ├─ docker-compose.yml  # postgres + qdrant + ollama + init
│  ├─ db/init.sql         # database seed script
│  └─ ollama/Modelfile    # optional custom model definition
├─ docs/
│  ├─ prd.md              # product requirements (fill in)
│  ├─ architecture.md     # high‑level design (fill in)
│  ├─ api-contracts/      # OpenAPI spec
│  └─ samples/            # sample inputs for testing
├─ scripts/               # helper scripts for development
└─ .github/
   ├─ workflows/ci.yml    # CI pipeline definition
   └─ ISSUE_TEMPLATE/     # issue templates, including initial issues list
```

## Roadmap

Refer to `.github/ISSUE_TEMPLATE/initial_issues.md` for the list of
high‑level tasks planned for the MVP.  A GitHub Project board titled
"MVP Local‑only" can be used to track progress once this repository
is pushed to GitHub.

## Next Steps

- Flesh out documentation by completing the initial PRD and architecture
  outlines in `docs/prd.md` and `docs/architecture.md`.
- Implement the core backend API and worker logic outlined in the solution
  file to enable document ingestion and test case generation.
- Scaffold the React frontend so users can create projects, upload documents
  and review generated cases.
- Add automated tests and continuous integration to ensure reliability as the
  codebase grows.

## Contributing

Contributions are welcome!  This repository is intentionally minimal; feel
free to open issues or pull requests as you build out the functionality.