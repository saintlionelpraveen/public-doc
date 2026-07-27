# Whatomate: System Features & Capabilities

The Whatomate system offers a robust set of features out-of-the-box. This document lists everything you can do within the current ecosystem, what it is, and how to create or configure it.

## 1. Automated Chatbot Flows (Hardcoded Menus)
**What it is:** Structured, keyword-triggered responses that allow users to navigate standard menus without invoking AI processing. Useful for predefined paths like viewing pricing, contact info, or main menus.
**How to create:**
1. Open the middleware file `src/services/flowService.js`.
2. Locate the `handleIncomingMessage` function.
3. Define exact or partial keyword matches:
   ```javascript
   if (lowerText === 'pricing') {
       const reply = "💰 *Our Pricing Packages*:\n1. Basic: $10\n2. Pro: $25";
       await whatomateService.sendOutgoingMessage(whatomateContactId, reply);
       return;
   }
   ```

## 2. Interactive Buttons & Messages
**What it is:** Instead of plain text, you can send interactive WhatsApp UI elements like buttons or list messages, providing a better user experience.
**How to create:**
Utilize the `whatsappService.sendInteractiveButtons` wrapper in your flows.
```javascript
await whatsappService.sendInteractiveButtons(
    userPhone,
    "Choose an option below:",
    [
        { type: "reply", reply: { id: "opt_1", title: "View Products" } },
        { type: "reply", reply: { id: "opt_2", title: "Speak to Agent" } }
    ]
);
```

## 3. Intelligent AI Fallbacks (OpenAI / Gemini)
**What it is:** If a user sends a message that doesn't match a hardcoded flow, the system intercepts the free text and routes it to an AI engine, ensuring the user always receives a context-aware answer.
**How to configure:**
1. Supply `OPENAI_API_KEY` or `GOOGLE_API_KEY` in your `.env`.
2. In the Whatomate Dashboard, go to **Settings -> Chatbot Settings**.
3. Select your preferred provider, set the system prompt, and upload context documents.
*Note: The middleware supports auto-fallback—if Google Gemini rate limits or fails, it will seamlessly fall back to OpenAI.*

## 4. Real-time CRM Synchronization
**What it is:** The middleware acts as a bridge, ensuring every user and every message is automatically recorded in the main Go CRM database.
**How it works seamlessly:**
- **Contact Sync:** On the first message, `POST /api/contacts` creates the user. If they exist, it fetches their UUID via a fallback `GET` request.
- **Message Sync:** Every inbound payload and outbound bot response triggers `POST /api/contacts/{id}/messages` to populate the Whatomate UI chat view.

## 5. WhatsApp Templates & Proactive Campaigns
**What it is:** Sending broadcast or proactive messages to users outside of the Meta 24-hour service window requires pre-approved template messages.
**How to create and run:**
1. **Create Template:** Go to Meta WhatsApp Manager -> Account Tools -> Message Templates. Create and submit a template for approval.
2. **Sync to Whatomate:** In the Whatomate Dashboard, navigate to the **Templates** tab and synchronize.
3. **Run Campaign:** 
   - Go to the **Campaigns** tab.
   - Select a target audience segment.
   - Choose the approved template and map any dynamic variables (e.g., `{{1}}` to First Name).
   - Click **Send Campaign** for bulk dispatch.

## 6. Local State Tracing (SQLite)
**What it is:** For resilience and quick AI context retrieval, the Node.js middleware maintains a localized SQLite database (`crm.db`). This ensures conversational history is preserved for the AI even if the primary CRM undergoes maintenance.

