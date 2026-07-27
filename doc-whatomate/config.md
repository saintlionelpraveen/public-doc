# Whatomate: End-to-End Configuration

This guide details the complete configuration process required to connect the Meta WhatsApp Cloud API to your Whatomate instance.

## Phase 1: Meta WhatsApp App Configuration

### 1. Create the App
1. Navigate to [Meta for Developers](https://developers.facebook.com/) and log in.
2. Click **Create App** -> Select **Other** -> Select **Business**.
3. Provide a name (e.g., "Whatomate CRM") and create the app.
4. From the dashboard, add the **WhatsApp** product.

### 2. Retrieve Credentials
Once WhatsApp is configured, you will receive:
- **Test / Permanent Phone Number ID**
- **Temporary / Permanent Access Token**
- **WABA ID (WhatsApp Business Account ID)**

*Save these securely; they are essential for both the middleware and the CRM dashboard.*

### 3. Setup Webhook
To receive incoming user messages, Meta needs to send data to your server.
1. In the Meta Dashboard, go to **WhatsApp -> Configuration**.
2. Click **Edit Webhook**.
3. **Callback URL:** Enter your secure server URL (e.g., `https://yourdomain.com/webhook`).
4. **Verify Token:** Enter a custom string that matches the `WHATSAPP_VERIFY_TOKEN` in your `.env` file.
5. Click **Verify and Save**.
6. Under **Webhook fields**, click **Manage** and subscribe to the `messages` event.

---

## Phase 2: Whatomate Middleware Configuration (`.env`)

In your middleware project root, configure the `.env` file:

```env
PORT=3000

# Meta WhatsApp Configuration
WHATSAPP_TOKEN="your_meta_access_token"
WHATSAPP_PHONE_ID="your_meta_phone_id"
WHATSAPP_VERIFY_TOKEN="your_custom_verify_token"

# Whatomate CRM Configuration
WHATOMATE_API_URL="http://127.0.0.1:8080/api"
# Generate this in Whatomate UI -> Settings -> API Keys
WHATOMATE_API_KEY="whm_e14f8..."

# AI Configuration (Optional but recommended)
GOOGLE_API_KEY="your_gemini_key"
OPENAI_API_KEY="your_openai_key"

# CRM Database Connection (if needed for direct reading)
DB_HOST=127.0.0.1
DB_PORT=5433
POSTGRES_USER=whatomate
POSTGRES_PASSWORD=whatomate
POSTGRES_DB=whatomate
```

---

## Phase 3: Whatomate Dashboard Settings

For the middleware to successfully synchronize messages with the CRM dashboard, you must register your WhatsApp API credentials within the Whatomate UI.

1. Open the Whatomate Dashboard in your browser (`http://your-dashboard-url`).
2. Navigate to **Settings -> Accounts / Channels**.
3. Add a new WhatsApp channel and input:
   - Your Meta App **Phone Number ID**
   - Your **WABA ID**
   - Your **Meta API Token**
   
> **Warning:** If this step is skipped, Whatomate will reject incoming message sync requests with an error: *"Failed to resolve WhatsApp account"*.

### AI Chatbot Settings
1. Navigate to **Settings -> Chatbot Settings**.
2. **Select Provider:** Choose between `Google` (Gemini) or `OpenAI` (ChatGPT).
3. **System Prompt:** Define your bot's personality and instructions.
4. **AI Contexts:** Add knowledge base documents (e.g., "Product FAQ") that the AI can reference when answering unknown queries.

