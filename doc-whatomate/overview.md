# Whatomate: System Overview

## What is Whatomate?
Whatomate is a comprehensive, production-ready WhatsApp Customer Relationship Management (CRM) and Bot Integration platform. It serves as a seamless bridge between the **Meta WhatsApp Cloud API** and a robust CRM dashboard. 

With Whatomate, businesses can manage customer interactions, deploy intelligent AI chatbots (via OpenAI/Google Gemini), set up structured automated flows, and run broadcast campaigns directly from a centralized dashboard.

## Why Whatomate?
In modern customer support and marketing, reaching users on their preferred platform is critical. Whatomate was built to address the following needs:
- **Centralized Communication:** Manage all WhatsApp conversations in a single CRM dashboard.
- **Automated Support:** Reduce manual workload by using keyword-driven menus and AI-powered fallbacks to handle customer inquiries 24/7.
- **Seamless Synchronization:** Real-time sync of contacts and chat histories ensures that no customer interaction is lost.
- **Proactive Marketing:** Send bulk, Meta-approved message templates to targeted customer segments.

## Where is it Used?
Whatomate is designed for:
- Customer Support Centers
- E-commerce Platforms
- Healthcare & Survey Bots (e.g., CARE WhatsApp Dashboard)
- Any business requiring structured, scalable WhatsApp interaction.

## How it Works (Architecture)

The Whatomate system relies on a decoupled, microservice-oriented architecture:

1. **Meta WhatsApp Cloud API:** The external entry point. Users send messages via WhatsApp, and Meta forwards these messages to our webhook.
2. **Node.js Middleware (Express):** Receives the webhook payloads, processes the logic (handling menus or delegating to AI), maintains local session state (SQLite), and communicates with the main CRM backend.
3. **Whatomate CRM Backend (Go):** The core system where business logic, contacts, and message records are permanently stored (PostgreSQL).
4. **Dashboard UI:** The frontend interface where administrators can view analytics, manage templates, and monitor active chats.

### Data Flow Diagram

```mermaid
sequenceDiagram
    participant User as WhatsApp User
    participant Meta as Meta Cloud API
    participant Node as Node.js Middleware
    participant GoCRM as Whatomate Backend (Go)
    
    User->>Meta: Sends Message
    Meta->>Node: Webhook Payload (POST /webhook)
    Node->>GoCRM: Sync Contact (POST /api/contacts)
    Node->>GoCRM: Sync Message (POST /api/contacts/{id}/messages)
    Node->>Node: Process Flow / AI Fallback
    Node->>Meta: Send Reply Message
    Meta->>User: Receives Reply
```

