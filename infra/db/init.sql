-- Database initialization script for the Test Case Generator

-- This script creates the necessary schema and seed data for local development.
-- It is executed automatically by the init container defined in
-- `infra/docker-compose.yml`.

/*
CREATE TABLE IF NOT EXISTS Projects (
  Id SERIAL PRIMARY KEY,
  Name TEXT NOT NULL,
  CreatedAt TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS Documents (
  Id SERIAL PRIMARY KEY,
  ProjectId INT REFERENCES Projects(Id) ON DELETE CASCADE,
  FileName TEXT NOT NULL,
  ContentType TEXT NOT NULL,
  FilePath TEXT NOT NULL,
  Status TEXT NOT NULL DEFAULT 'uploaded',
  CreatedAt TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Add additional tables for generations and test cases as the schema evolves.
*/