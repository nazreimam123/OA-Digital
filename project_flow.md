\# PROJECT\_WORKFLOW.md



\# Flutter Shopping Application Development Workflow



\## Project Overview



This project consists of two independent Flutter applications that will use the same Supabase backend.



\### Projects



```

MobileApp/

```



\* Flutter Mobile Application

\* Android \& iOS



```

WebAdmin/

```



\* Flutter Web Admin Dashboard



\## Backend



\* Supabase

\* PostgreSQL

\* Authentication

\* Storage

\* Row Level Security (RLS)

\* Realtime (if required)

\* Edge Functions (only if required)



\---



\# Objective



Your responsibility is to understand the existing projects first, create a complete implementation plan, wait for my approval, and then implement the project phase by phase.



Do \*\*NOT\*\* immediately start modifying code.



\---



\# Working Rules



You must always follow this workflow:



```

Analyze

&#x20;     ↓

Plan

&#x20;     ↓

Review

&#x20;     ↓

Approval

&#x20;     ↓

Implementation

&#x20;     ↓

Testing

&#x20;     ↓

Deployment

&#x20;     ↓

Production

```



Never skip any phase.



\---



\# Phase 1 — Repository Analysis (READ ONLY)



\## Goal



Understand the complete project before making any changes.



\## Analyze



Analyze BOTH project folders.



\### Mobile Application



Analyze:



\* Folder structure

\* Architecture

\* State management

\* Routing

\* Dependencies

\* Models

\* Services

\* Repositories

\* UI

\* Current features

\* Mock data

\* Build status



\### Web Admin



Analyze:



\* Folder structure

\* Architecture

\* State management

\* Routing

\* Dependencies

\* Dashboard

\* CRUD implementation

\* Current features

\* Mock data

\* Build status



\---



\## During Analysis



DO NOT



\* Modify files

\* Delete files

\* Rename files

\* Install packages

\* Run formatting

\* Run migrations

\* Push code

\* Commit code



Analysis must be completely read-only.



\---



\# Phase 2 — Generate Analysis Report



Create a markdown document containing:



\## Current Architecture



\## Folder Structure



\## Existing Features



\## Missing Features



\## Current State Management



\## Current Routing



\## Current Models



\## Current Repositories



\## Current Services



\## Existing Dependencies



\## Technical Debt



\## Potential Improvements



\## Build Issues



\## Risks



\---



\# Phase 3 — Create Implementation Plan



Generate a detailed implementation plan.



The plan must include:



\## Supabase Architecture



\* Authentication

\* Database

\* Storage

\* RLS

\* Realtime

\* Edge Functions (only if required)



\---



\## Database Design



Design all required tables.



Possible tables include:



\* profiles

\* categories

\* products

\* cart\_items

\* wishlist

\* orders

\* order\_items

\* addresses

\* payments



Include



\* Foreign Keys

\* Indexes

\* Constraints

\* Relationships



\---



\## Authentication



Plan:



\* Login

\* Registration

\* Logout

\* Password Reset

\* Session Restore



Optional:



\* Google Login

\* Apple Login



\---



\## Storage



Create buckets for:



\* avatars

\* product\_images

\* banners



Explain bucket permissions.



\---



\## Security



Plan all Row Level Security (RLS) policies.



Users should only access their own data.



Admins should have elevated permissions.



\---



\## Flutter Mobile Integration



Explain:



\* Repository layer

\* Authentication

\* CRUD

\* Pagination

\* Search

\* Error handling

\* Loading states

\* Image uploads



Keep existing UI unchanged.



\---



\## Flutter Web Admin Integration



Plan:



\* Dashboard

\* Product CRUD

\* Category CRUD

\* Order Management

\* User Management

\* Image Upload

\* Search

\* Pagination

\* Filters



Keep existing UI unchanged.



\---



\## Environment Variables



Use environment variables.



Never hardcode credentials.



Use Dart Defines where appropriate.



\---



\## Deployment Strategy



Explain deployment for:



\### Flutter Mobile



\* Android

\* iOS



\### Flutter Web Admin



Recommend the best hosting platform.



Explain:



\* Build command

\* Deployment

\* SPA Routing

\* HTTPS

\* Environment Variables

\* Custom Domain



\---



\## Testing Strategy



Plan:



\* flutter analyze

\* flutter test



Fix issues before proceeding.



\---



\## Production Checklist



Create a complete production checklist.



\---



\# Phase 4 — Wait For Approval



After generating the implementation plan:



STOP.



Wait for my approval.



Do NOT modify any files.



Do NOT install packages.



Do NOT create migrations.



Do NOT connect Supabase.



Do NOT edit Flutter code.



Wait for my confirmation.



\---



\# Phase 5 — Implementation



After approval,



Implement ONE phase at a time.



For every phase:



1\. Explain the objective.

2\. Explain the changes.

3\. Modify only the necessary files.

4\. Show a summary of changes.

5\. Run validation.

6\. Fix issues.

7\. Wait for approval before the next phase.



\---



\# Supabase Workflow



I will create the Supabase account and project.



I will provide:



\* Project URL

\* Anon Key



Do NOT ask for my Service Role Key unless it is absolutely required.



Prefer using:



\* Supabase CLI

\* SQL Migrations

\* Local migration files



Never expose secrets in source code.



\---



\# Deployment Workflow



For Web Admin:



\* Build Flutter Web

\* Configure SPA routing

\* Configure environment variables

\* Deploy to the selected hosting platform

\* Verify deployment

\* Configure a custom domain if requested



For Mobile:



Prepare production-ready Android and iOS builds.



\---



\# Coding Standards



Use:



\* Clean Architecture

\* SOLID Principles

\* Repository Pattern

\* Proper Error Handling

\* Responsive UI

\* Null Safety

\* Maintainable Code

\* Production-ready structure



Do not rewrite working code unnecessarily.



Reuse existing architecture whenever possible.



\---



\# Communication Rules



Always explain:



\* What you are doing

\* Why you are doing it

\* Which files will be modified

\* Any risks

\* Expected outcome



Never perform destructive operations without asking.



If anything is unclear, ask questions before making assumptions.



\---



\# Final Deliverables



The completed project should include:



\* Flutter Mobile Application

\* Flutter Web Admin Dashboard

\* Supabase Integration

\* Authentication

\* Database Schema

\* SQL Migrations

\* Storage Configuration

\* Row Level Security Policies

\* Environment Configuration

\* Production Deployment Configuration

\* Technical Documentation

\* Deployment Guide

\* Production-ready code



\---



\# Important



Follow the workflow exactly.



\*\*Analyze → Plan → Review → Approval → Implementation → Testing → Deployment → Production\*\*



Do not skip any phase.



