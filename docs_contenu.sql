-- Généré par publier.py - ne pas modifier à la main

-- index.html
BEGIN
  MERGE INTO api_docs d
  USING (SELECT 'index.html' AS nom FROM dual) s ON (d.nom = s.nom)
  WHEN MATCHED THEN UPDATE SET d.mime = 'text/html', d.texte = EMPTY_CLOB(), d.date_maj = SYSDATE
  WHEN NOT MATCHED THEN INSERT (nom, mime, texte) VALUES (s.nom, 'text/html', EMPTY_CLOB());
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'index.html' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Koust API documentation</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/swagger-ui/5.17.14/swagger-ui.min.css">
  <style>
    :root {
      --koust-ink: #1d2a26;
      --koust-muted: #5b6b66;
      --koust-line: #dfe6e3;
      --koust-bg: #ffffff;
      --koust-accent: #1f6f5c;
    }
    body { margin: 0; background: var(--koust-bg); color: var(--koust-ink);
           font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; }
    .intro { max-width: 1460px; margin: 0 auto; padding: 28px 20px 8px; }
    .intro h1 { margin: 0 0 6px; font-size: 1.6rem; font-weight: 600; }
    .intro p { margin: 0; max-width: 72ch; color: var(--koust-muted); line-height: 1.55; }
    .choix { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
             gap: 12px; margin-top: 18px; }
    .choix div { border: 1px solid var(--koust-line); border-radius: 6px; padding: 12px 14px; }
    .choix strong { display: block; margin-bottom: 4px; }
    .choix span { color: var(--koust-muted); font-size: .92rem; line-height: 1.45; }
    .swagger-ui .topbar { background: var(--koust-ink); }
    .swagger-ui .topbar .download-url-wrapper .select-label { color: #fff; }
  </style>
</head>
<body>
  <header class="intro">
    <h1>Koust API</h1>
    <p>Choose the API that matches who is calling, in the list at the top of the reference.</p>
    <div class="choix">
      <div>
        <strong>v1 · Integration</strong>
        <span>For a POS, a partner software or an in-house tool. One client per establishment.</span>
      </div>
      <div>
        <strong>v2 · Personal access</strong>
        <span>For a person and their AI assistant. One client per user, scoped to their establishments or their whole group.</span>
      </div>
    </div>
  </header>

  <div id="swagger-ui"></div>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/swagger-ui/5.17.14/swagger-ui-bundle.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/swagger-ui/5.17.14/swagger-ui-standalone-preset.min.js"></script>
  <script>
    window.ui = SwaggerUIBundle({
      dom_id: '#swagger-ui',
      urls: [
        { url: './koust_api_v2.openapi.yaml', name: 'API v2 - Personal access' },
        { url: './koust_api_v1.openapi.yaml', name: 'API v1 - Integration' }
      ],
      'urls.primaryName': 'API v2 - Personal access',
      presets: [SwaggerUIBundle.presets.apis, SwaggerUIStandalonePreset],
      layout: 'StandaloneLayout',
      deepLinking: true,
      docExpansion: 'none',
      defaultModelsExpandDepth: -1,
      persistAuthorization: false
    });
  </script>
</body>
</html>
~'), q'~<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Koust API documentation</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/swagger-ui/5.17.14/swagger-ui.min.css">
  <style>
    :root {
      --koust-ink: #1d2a26;
      --koust-muted: #5b6b66;
      --koust-line: #dfe6e3;
      --koust-bg: #ffffff;
      --koust-accent: #1f6f5c;
    }
    body { margin: 0; background: var(--koust-bg); color: var(--koust-ink);
           font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; }
    .intro { max-width: 1460px; margin: 0 auto; padding: 28px 20px 8px; }
    .intro h1 { margin: 0 0 6px; font-size: 1.6rem; font-weight: 600; }
    .intro p { margin: 0; max-width: 72ch; color: var(--koust-muted); line-height: 1.55; }
    .choix { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
             gap: 12px; margin-top: 18px; }
    .choix div { border: 1px solid var(--koust-line); border-radius: 6px; padding: 12px 14px; }
    .choix strong { display: block; margin-bottom: 4px; }
    .choix span { color: var(--koust-muted); font-size: .92rem; line-height: 1.45; }
    .swagger-ui .topbar { background: var(--koust-ink); }
    .swagger-ui .topbar .download-url-wrapper .select-label { color: #fff; }
  </style>
</head>
<body>
  <header class="intro">
    <h1>Koust API</h1>
    <p>Choose the API that matches who is calling, in the list at the top of the reference.</p>
    <div class="choix">
      <div>
        <strong>v1 · Integration</strong>
        <span>For a POS, a partner software or an in-house tool. One client per establishment.</span>
      </div>
      <div>
        <strong>v2 · Personal access</strong>
        <span>For a person and their AI assistant. One client per user, scoped to their establishments or their whole group.</span>
      </div>
    </div>
  </header>

  <div id="swagger-ui"></div>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/swagger-ui/5.17.14/swagger-ui-bundle.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/swagger-ui/5.17.14/swagger-ui-standalone-preset.min.js"></script>
  <script>
    window.ui = SwaggerUIBundle({
      dom_id: '#swagger-ui',
      urls: [
        { url: './koust_api_v2.openapi.yaml', name: 'API v2 - Personal access' },
        { url: './koust_api_v1.openapi.yaml', name: 'API v1 - Integration' }
      ],
      'urls.primaryName': 'API v2 - Personal access',
      presets: [SwaggerUIBundle.presets.apis, SwaggerUIStandalonePreset],
      layout: 'StandaloneLayout',
      deepLinking: true,
      docExpansion: 'none',
      defaultModelsExpandDepth: -1,
      persistAuthorization: false
    });
  </script>
</body>
</html>
~');
  COMMIT;
END;
/

-- koust_api_v1.openapi.yaml
BEGIN
  MERGE INTO api_docs d
  USING (SELECT 'koust_api_v1.openapi.yaml' AS nom FROM dual) s ON (d.nom = s.nom)
  WHEN MATCHED THEN UPDATE SET d.mime = 'application/yaml', d.texte = EMPTY_CLOB(), d.date_maj = SYSDATE
  WHEN NOT MATCHED THEN INSERT (nom, mime, texte) VALUES (s.nom, 'application/yaml', EMPTY_CLOB());
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~openapi: 3.0.3
info:
  title: Koust API v1 (integration)
  version: '1.2'
  description: 'Koust API v1 (integration): for a POS, a partner software or an in-house tool.


    **Two ways to access Koust APIs**


    | | API v1 · Integration (this API) | API v2 · Personal access |

    |---|---|---|

    | For | A POS, a partner software, an in-house tool | A person and their AI assistant |

    | Client | One per establishment (`/generate_client`) | One per user (`/generate_user_client`) |

    | Scope | The establishment | The user''s establishments, or their whole group |


    Your v1 client also gives access to API v2 for its establishment, with the same token.


    **Getting started**


    1. `POST /generate_client` with your Koust username and password: one `client_id` and `client_secret` per establishment.

    2. `POST /oauth/token` (HTTP Basic, `grant_type=client_credentials`): an access token valid 1 hour. Reuse it
    until it expires.

    3. Call the endpoints with `Authorization: Bearer <access_token>`.


    **Conventions**


    - Dates and times returned for synchronisation (`updated_at`, `server_time`) and the `modified_since` parameter
    are in **UTC**.

    - Amounts are in the establishment''s currency.


    If you have questions: [contact@koust.fr](mailto:contact@koust.fr).'
  contact:
    name: Koust Support
    email: contact@koust.fr
    url: https://koust.net/contact/
  termsOfService: https://koust.net/conditions-generales-de-vente/
servers:
- url: https://koustapp.com/ords/rest/public_api
  description: API v1
tags:
- name: Authentication
- name: Bills
- name: Closures
- name: Destinations
- name: History cost
- name: Ingredients
- name: Inventories
- name: Loss
- name: Lots
- name: Production
- name: Recipe_type
- name: Recipes
- name: POS
paths:
  /oauth/token:
    servers:
    - url: https://koustapp.com/ords/rest
    post:
      summary: Get an access token (recommended)
      operationId: post-oauth-token
      tags:
      - Authentication
      security: []
      description: "Standard OAuth 2.0 client credentials flow, **recommended** way to obtain an access token.\n\
        \nSend your `client_id` and `client_secret` with HTTP Basic authentication, and `grant_type=client_credentials`\
        \ in the form-encoded body. Tokens expire after 1 hour: reuse the same token until it expires, then request\
        \ a new one.\n\n```bash\ncurl -u \"CLIENT_ID:CLIENT_SECRET\" -d grant_type=client_credentials \\\n  https://koustapp.com/ords/rest/oauth/token\n\
        ```\n\nThe same token gives access to API v1 and to API v2 (Koust API v2, personal access), within the scope\
        \ of your client."
      requestBody:
        required: true
        content:
          application/x-www-form-urlencoded:
            schema:
              type: object
              required:
              - grant_type
              properties:
                grant_type:
                  type: string
                  enum:
                  - client_credentials
      responses:
        '200':
          description: Access token
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Token-Response'
              example:
                access_token: 2ys6njd9OCmfsAv-fRKsdw
                token_type: bearer
                expires_in: 3600
        '401':
          description: Invalid client_id or client_secret
  /generate_client:
    parameters: []
    post:
      summary: Generate Client Token
      operationId: postgenerate_client
      responses:
        '200':
          description: OK
          headers: {}
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Client-Response'
              examples:
                Example:
                  value:
                  - client_id: EXAMPLEclientIdEstablishment1..
                    client_secret: EXAMPLEclientSecretEstablishment1..
~'), q'~openapi: 3.0.3
info:
  title: Koust API v1 (integration)
  version: '1.2'
  description: 'Koust API v1 (integration): for a POS, a partner software or an in-house tool.


    **Two ways to access Koust APIs**


    | | API v1 · Integration (this API) | API v2 · Personal access |

    |---|---|---|

    | For | A POS, a partner software, an in-house tool | A person and their AI assistant |

    | Client | One per establishment (`/generate_client`) | One per user (`/generate_user_client`) |

    | Scope | The establishment | The user''s establishments, or their whole group |


    Your v1 client also gives access to API v2 for its establishment, with the same token.


    **Getting started**


    1. `POST /generate_client` with your Koust username and password: one `client_id` and `client_secret` per establishment.

    2. `POST /oauth/token` (HTTP Basic, `grant_type=client_credentials`): an access token valid 1 hour. Reuse it
    until it expires.

    3. Call the endpoints with `Authorization: Bearer <access_token>`.


    **Conventions**


    - Dates and times returned for synchronisation (`updated_at`, `server_time`) and the `modified_since` parameter
    are in **UTC**.

    - Amounts are in the establishment''s currency.


    If you have questions: [contact@koust.fr](mailto:contact@koust.fr).'
  contact:
    name: Koust Support
    email: contact@koust.fr
    url: https://koust.net/contact/
  termsOfService: https://koust.net/conditions-generales-de-vente/
servers:
- url: https://koustapp.com/ords/rest/public_api
  description: API v1
tags:
- name: Authentication
- name: Bills
- name: Closures
- name: Destinations
- name: History cost
- name: Ingredients
- name: Inventories
- name: Loss
- name: Lots
- name: Production
- name: Recipe_type
- name: Recipes
- name: POS
paths:
  /oauth/token:
    servers:
    - url: https://koustapp.com/ords/rest
    post:
      summary: Get an access token (recommended)
      operationId: post-oauth-token
      tags:
      - Authentication
      security: []
      description: "Standard OAuth 2.0 client credentials flow, **recommended** way to obtain an access token.\n\
        \nSend your `client_id` and `client_secret` with HTTP Basic authentication, and `grant_type=client_credentials`\
        \ in the form-encoded body. Tokens expire after 1 hour: reuse the same token until it expires, then request\
        \ a new one.\n\n```bash\ncurl -u \"CLIENT_ID:CLIENT_SECRET\" -d grant_type=client_credentials \\\n  https://koustapp.com/ords/rest/oauth/token\n\
        ```\n\nThe same token gives access to API v1 and to API v2 (Koust API v2, personal access), within the scope\
        \ of your client."
      requestBody:
        required: true
        content:
          application/x-www-form-urlencoded:
            schema:
              type: object
              required:
              - grant_type
              properties:
                grant_type:
                  type: string
                  enum:
                  - client_credentials
      responses:
        '200':
          description: Access token
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Token-Response'
              example:
                access_token: 2ys6njd9OCmfsAv-fRKsdw
                token_type: bearer
                expires_in: 3600
        '401':
          description: Invalid client_id or client_secret
  /generate_client:
    parameters: []
    post:
      summary: Generate Client Token
      operationId: postgenerate_client
      responses:
        '200':
          description: OK
          headers: {}
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Client-Response'
              examples:
                Example:
                  value:
                  - client_id: EXAMPLEclientIdEstablishment1..
                    client_secret: EXAMPLEclientSecretEstablishment1..
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                    establishment_name: My restaurant
                  - client_id: EXAMPLEclientIdEstablishment2..
                    client_secret: EXAMPLEclientSecretEstablishment2..
                    establishment_name: Delivery POS
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Trial period expired:
                  value:
                    message: Your trial period has expired, please contact administrator.
                Subscription expired:
                  value:
                    message: Your subscription has expired, please contact administrator.
                Invalid password:
                  value:
                    message: Please provide a valid password.
                Invalid username:
                  value:
                    message: Please provide a valid username.
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Authentication failed:
                  value:
                    message: Authentication failed, please verify credentials.
      description: 'Retrieve the `client_id` and `client_secret` of each establishment you can access, with your
        Koust username and password. One client per establishment, for integrations (POS, partner software, in-house
        tools). Always the same client for an establishment: keep the secret private.'
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                username:
                  type: string
                password:
                  type: string
              required:
              - username
              - password
        description: The username and password used to connect on Koust
      tags:
      - Authentication
    servers:
    - url: https://koustapp.com/ords/rest/public_authentication
  /get_access_token:
    get:
      summary: Get Access Token (previous method)
      operationId: get-get_access_token
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Token-Response'
              examples:
                Example:
                  value:
                    access_token: 2ys6njd9OCmfsAv-fRKsdw
                    token_type: bearer
                    expires_in: 3600
        '400':
          description: Invalid client_id/client_secret
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Invalid client_id:
                  value:
                    message: Please provide a valid client_id parameter.
                Invalid client_secret:
                  value:
                    message: Please provide a valid client_secret parameter.
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Authentication failed:
                  value:
                    message: Authentication failed, please retry or verify credentials.
      description: 'Previous method to obtain an access token, kept for existing integrations.


~'), q'~                    establishment_name: My restaurant
                  - client_id: EXAMPLEclientIdEstablishment2..
                    client_secret: EXAMPLEclientSecretEstablishment2..
                    establishment_name: Delivery POS
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Trial period expired:
                  value:
                    message: Your trial period has expired, please contact administrator.
                Subscription expired:
                  value:
                    message: Your subscription has expired, please contact administrator.
                Invalid password:
                  value:
                    message: Please provide a valid password.
                Invalid username:
                  value:
                    message: Please provide a valid username.
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Authentication failed:
                  value:
                    message: Authentication failed, please verify credentials.
      description: 'Retrieve the `client_id` and `client_secret` of each establishment you can access, with your
        Koust username and password. One client per establishment, for integrations (POS, partner software, in-house
        tools). Always the same client for an establishment: keep the secret private.'
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                username:
                  type: string
                password:
                  type: string
              required:
              - username
              - password
        description: The username and password used to connect on Koust
      tags:
      - Authentication
    servers:
    - url: https://koustapp.com/ords/rest/public_authentication
  /get_access_token:
    get:
      summary: Get Access Token (previous method)
      operationId: get-get_access_token
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Token-Response'
              examples:
                Example:
                  value:
                    access_token: 2ys6njd9OCmfsAv-fRKsdw
                    token_type: bearer
                    expires_in: 3600
        '400':
          description: Invalid client_id/client_secret
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Invalid client_id:
                  value:
                    message: Please provide a valid client_id parameter.
                Invalid client_secret:
                  value:
                    message: Please provide a valid client_secret parameter.
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Authentication failed:
                  value:
                    message: Authentication failed, please retry or verify credentials.
      description: 'Previous method to obtain an access token, kept for existing integrations.


~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        **Use `POST /oauth/token` for new integrations**: this endpoint passes your client secret in the URL, where
        it can be recorded in server and proxy logs.


        Access tokens expire after 1 hour.'
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      - schema:
          type: string
        in: query
        name: client_id
        required: true
      - schema:
          type: string
        in: query
        name: client_secret
        required: true
      tags:
      - Authentication
      deprecated: true
    servers:
    - url: https://koustapp.com/ords/rest/public_authentication
  /refresh_token:
    post:
      summary: Refresh Access Token (previous method)
      operationId: post-refresh_token
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Token-Response'
              examples:
                Example:
                  value:
                    access_token: 2ys6njd9OCmfsAv-fRKsdw
                    token_type: bearer
                    expires_in: 3600
            application/xml:
              schema:
                type: object
                properties: {}
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Invalid client_id:
                  value:
                    message: Please provide a valid client_id in body.
                Invalid client_secret:
                  value:
                    message: Please provide a valid client_secret in body.
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Bearer:
                  value:
                    message: Please provide a valid bearer token.
                Invalid access token:
                  value:
                    message: This access token is not linked to this user, please retry.
                Authentication failed:
                  value:
                    message: Authentication failed, please retry or verify credentials.
      parameters:
      - schema:
          type: string
          default: Bearer <token>
        in: header
        name: Authorization
        required: true
        description: Bearer token
      - $ref: '#/components/parameters/Content-Type'
      description: 'Previous method to renew a token, kept for existing integrations. With the client credentials
        flow, renewing a token simply means requesting a new one: use `POST /oauth/token`.'
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                client_id:
                  type: string
                client_secret:
                  type: string
            examples:
              Example:
                value:
                  client_id: EXAMPLEclientIdEstablishment1..
                  client_secret: EXAMPLEclientSecretEstablishment1..
        description: The client_id and client_secret of the user
      tags:
      - Authentication
      deprecated: true
    servers:
    - url: https://koustapp.com/ords/rest/public_authentication
  /bills:
    post:
      summary: Bills Webhook
      operationId: post-bills
      responses:
        '201':
          description: Created
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Success_Bills_Model'
              examples:
                Success:
                  value:
                    status: success
~'), q'~        **Use `POST /oauth/token` for new integrations**: this endpoint passes your client secret in the URL, where
        it can be recorded in server and proxy logs.


        Access tokens expire after 1 hour.'
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      - schema:
          type: string
        in: query
        name: client_id
        required: true
      - schema:
          type: string
        in: query
        name: client_secret
        required: true
      tags:
      - Authentication
      deprecated: true
    servers:
    - url: https://koustapp.com/ords/rest/public_authentication
  /refresh_token:
    post:
      summary: Refresh Access Token (previous method)
      operationId: post-refresh_token
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Token-Response'
              examples:
                Example:
                  value:
                    access_token: 2ys6njd9OCmfsAv-fRKsdw
                    token_type: bearer
                    expires_in: 3600
            application/xml:
              schema:
                type: object
                properties: {}
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Invalid client_id:
                  value:
                    message: Please provide a valid client_id in body.
                Invalid client_secret:
                  value:
                    message: Please provide a valid client_secret in body.
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
              examples:
                Bearer:
                  value:
                    message: Please provide a valid bearer token.
                Invalid access token:
                  value:
                    message: This access token is not linked to this user, please retry.
                Authentication failed:
                  value:
                    message: Authentication failed, please retry or verify credentials.
      parameters:
      - schema:
          type: string
          default: Bearer <token>
        in: header
        name: Authorization
        required: true
        description: Bearer token
      - $ref: '#/components/parameters/Content-Type'
      description: 'Previous method to renew a token, kept for existing integrations. With the client credentials
        flow, renewing a token simply means requesting a new one: use `POST /oauth/token`.'
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                client_id:
                  type: string
                client_secret:
                  type: string
            examples:
              Example:
                value:
                  client_id: EXAMPLEclientIdEstablishment1..
                  client_secret: EXAMPLEclientSecretEstablishment1..
        description: The client_id and client_secret of the user
      tags:
      - Authentication
      deprecated: true
    servers:
    - url: https://koustapp.com/ords/rest/public_authentication
  /bills:
    post:
      summary: Bills Webhook
      operationId: post-bills
      responses:
        '201':
          description: Created
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Success_Bills_Model'
              examples:
                Success:
                  value:
                    status: success
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                    message: Demande d'extraction prise en compte, vos données vont être envoyées à l'url mentionnée.
                    content:
                      bills_returned: '2'
                      establishment_name: Restau du coin
        '400':
          description: An error occured
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error_Bills_Model'
              examples:
                Error url:
                  value:
                    status: Failed
                    message: Un url de retour doit être mentionnée.
                Error date null:
                  value:
                    status: Failed
                    message: La date de début doit être mentionnée.
                Error format date:
                  value:
                    status: Failed
                    message: La date de fin ne respecte pas le bon format.
                Error start date is more recent:
                  value:
                    status: Failed
                    message: La date de fin doit être supérieur à la date de fin.
                Error content:
                  value:
                    status: Failed
                    message: Veuillez vérifier le contenu de votre requête.
        '401':
          description: Cannot authenticate user
      description: "**Webhook who sends your bills for the chosen dates at the requested url**\n* The Webhook returns\
        \ the body containing the bills in json format to the URL you requested. You will find the Webhook answer\
        \ model at the following link : \n  [Weebhook-Model](KoustPublic.v1.yaml/components/schemas/Webhook_Model)"
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      security:
      - oauth2: []
      - bearerToken: []
      requestBody:
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/Bills-Model'
            examples:
              Example:
                value:
                  url_callback: string
                  date_interval:
                    start_from: YYYY-MM-DD
                    end_at: YYYY-MM-DD
        description: ''
      x-internal: true
      tags:
      - Bills
    get:
      summary: List bills
      operationId: get-bills
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    bills:
                    - id: 252374
                      supplier:
                        id: 90384
                        name: A2S
                      invoice_date: '2022-01-11T13:20:49Z'
                      delivery_date: '2022-01-11T00:00:00Z'
                      deadline_date: '2022-02-05T00:00:00Z'
                      invoice_total: 464.504
                      items:
                      - id: 261618
                        name: 1KG CHOCOLAT POUDRE VAN HOUTEN SPE BAR
                        unit: Kg
                        quantity: 1.9
                        price: 7
                        contenance_supplier: 10
                        supplier_retained: Y
                    page_number: 0
                    number_of_elements: 1
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        supplier:
                          type: object
                          properties:
                            id:
                              type: integer
                            name:
                              type: string
                        invoice_date:
                          type: string
                        delivery_date:
~'), q'~                    message: Demande d'extraction prise en compte, vos données vont être envoyées à l'url mentionnée.
                    content:
                      bills_returned: '2'
                      establishment_name: Restau du coin
        '400':
          description: An error occured
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error_Bills_Model'
              examples:
                Error url:
                  value:
                    status: Failed
                    message: Un url de retour doit être mentionnée.
                Error date null:
                  value:
                    status: Failed
                    message: La date de début doit être mentionnée.
                Error format date:
                  value:
                    status: Failed
                    message: La date de fin ne respecte pas le bon format.
                Error start date is more recent:
                  value:
                    status: Failed
                    message: La date de fin doit être supérieur à la date de fin.
                Error content:
                  value:
                    status: Failed
                    message: Veuillez vérifier le contenu de votre requête.
        '401':
          description: Cannot authenticate user
      description: "**Webhook who sends your bills for the chosen dates at the requested url**\n* The Webhook returns\
        \ the body containing the bills in json format to the URL you requested. You will find the Webhook answer\
        \ model at the following link : \n  [Weebhook-Model](KoustPublic.v1.yaml/components/schemas/Webhook_Model)"
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      security:
      - oauth2: []
      - bearerToken: []
      requestBody:
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/Bills-Model'
            examples:
              Example:
                value:
                  url_callback: string
                  date_interval:
                    start_from: YYYY-MM-DD
                    end_at: YYYY-MM-DD
        description: ''
      x-internal: true
      tags:
      - Bills
    get:
      summary: List bills
      operationId: get-bills
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    bills:
                    - id: 252374
                      supplier:
                        id: 90384
                        name: A2S
                      invoice_date: '2022-01-11T13:20:49Z'
                      delivery_date: '2022-01-11T00:00:00Z'
                      deadline_date: '2022-02-05T00:00:00Z'
                      invoice_total: 464.504
                      items:
                      - id: 261618
                        name: 1KG CHOCOLAT POUDRE VAN HOUTEN SPE BAR
                        unit: Kg
                        quantity: 1.9
                        price: 7
                        contenance_supplier: 10
                        supplier_retained: Y
                    page_number: 0
                    number_of_elements: 1
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        supplier:
                          type: object
                          properties:
                            id:
                              type: integer
                            name:
                              type: string
                        invoice_date:
                          type: string
                        delivery_date:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                          type: string
                        deadline_date:
                          type: string
                        invoice_total:
                          type: number
                        items:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: integer
                              name:
                                type: string
                              unit:
                                type: string
                              quantity:
                                type: number
                              price:
                                type: integer
                              contenance_supplier:
                                type: integer
                              supplier_retained:
                                type: string
                              invoiced_quantity:
                                type: number
                              delivered_quantity:
                                type: number
                              unit_price_excl_tax:
                                type: number
                              amount_excl_tax:
                                type: number
                              vat_rate:
                                type: number
                                description: Absent or null when unknown.
                              vat_amount:
                                type: number
                              amount_incl_tax:
                                type: number
                        number:
                          type: string
                          description: Supplier invoice number.
                        document_type:
                          type: string
                          enum:
                          - invoice
                          - delivery_note
                        status:
                          type: string
                          enum:
                          - pending
                          - approved
                          - paid
                          - closed
                          - reconciled
                          description: 'As shown in Koust. reconciled: other documents were reconciled into this
                            one.'
                        entry_date:
                          type: string
                          description: Date the document was entered in Koust, UTC.
                        delivery_note_number:
                          type: string
                        order_id:
                          type: number
                          description: Koust supplier order at the origin of this document.
                        parent_id:
                          type: number
                          description: Document this one is attached to.
                        merged_into_id:
                          type: number
                          description: Document this one was reconciled into.
                        has_credit_note:
                          type: boolean
                        total_excl_tax:
                          type: number
                        total_vat:
                          type: number
                        total_incl_tax:
                          type: number
                        vat_breakdown:
                          type: array
                          items:
                            type: object
                            properties:
                              vat_rate:
                                type: number
                                description: 0.055 = 5.5 %
                              base_excl_tax:
                                type: number
                              vat_amount:
                                type: number
~'), q'~                          type: string
                        deadline_date:
                          type: string
                        invoice_total:
                          type: number
                        items:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: integer
                              name:
                                type: string
                              unit:
                                type: string
                              quantity:
                                type: number
                              price:
                                type: integer
                              contenance_supplier:
                                type: integer
                              supplier_retained:
                                type: string
                              invoiced_quantity:
                                type: number
                              delivered_quantity:
                                type: number
                              unit_price_excl_tax:
                                type: number
                              amount_excl_tax:
                                type: number
                              vat_rate:
                                type: number
                                description: Absent or null when unknown.
                              vat_amount:
                                type: number
                              amount_incl_tax:
                                type: number
                        number:
                          type: string
                          description: Supplier invoice number.
                        document_type:
                          type: string
                          enum:
                          - invoice
                          - delivery_note
                        status:
                          type: string
                          enum:
                          - pending
                          - approved
                          - paid
                          - closed
                          - reconciled
                          description: 'As shown in Koust. reconciled: other documents were reconciled into this
                            one.'
                        entry_date:
                          type: string
                          description: Date the document was entered in Koust, UTC.
                        delivery_note_number:
                          type: string
                        order_id:
                          type: number
                          description: Koust supplier order at the origin of this document.
                        parent_id:
                          type: number
                          description: Document this one is attached to.
                        merged_into_id:
                          type: number
                          description: Document this one was reconciled into.
                        has_credit_note:
                          type: boolean
                        total_excl_tax:
                          type: number
                        total_vat:
                          type: number
                        total_incl_tax:
                          type: number
                        vat_breakdown:
                          type: array
                          items:
                            type: object
                            properties:
                              vat_rate:
                                type: number
                                description: 0.055 = 5.5 %
                              base_excl_tax:
                                type: number
                              vat_amount:
                                type: number
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        fees:
                          type: array
                          items:
                            type: object
                            properties:
                              amount_excl_tax:
                                type: number
                              vat_rate:
                                type: number
                              vat_amount:
                                type: number
                              accounting_code:
                                type: string
                  page:
                    type: integer
                  elements:
                    type: integer
              examples:
                Bill:
                  value:
                    content:
                    - id: 252374
                      supplier:
                        id: 90384
                        name: A2S
                      invoice_date: '2022-01-11T13:20:49Z'
                      delivery_date: '2022-01-11T00:00:00Z'
                      deadline_date: '2022-02-05T00:00:00Z'
                      invoice_total: 14.5
                      items:
                      - id: 261618
                        name: 1KG CHOCOLAT POUDRE VAN HOUTEN SPE BAR
                        unit: Kg
                        quantity: 2
                        price: 7.25
                        contenance_supplier: 1
                        supplier_retained: Y
                    page: 0
                    elements: 1
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      description: 'Use this endpoint to retrieve the list of bills between two dates



        **Documents returned**: invoices and delivery notes (`document_type`). By default

        (`exclude_attached=true`), documents attached to another one (`parent_id`) or reconciled

        into another one (`merged_into_id`) are excluded, exactly like the receptions list in

        Koust: each purchase is counted once. Use `exclude_attached=false` to get every document.


        **Totals** follow the Koust invoice page: lines = unit price excl. tax × invoiced quantity,

        plus document fees (`fees`). An unknown VAT rate is counted as 0, as in Koust.

        `invoice_total` (lines only, without fees, not rounded) is kept for compatibility: use

        `total_excl_tax`, `total_vat` and `total_incl_tax`.


        **Absent field = unknown value** (for example `entry_date`, empty for documents entered

        before 30 November 2026).


        **Change on 30 November 2026**: documents attached or reconciled into another one are no

        longer returned by default (they were counted twice). New fields: `number`, `document_type`,

        `status`, `entry_date`, `delivery_note_number`, `order_id`, `parent_id`, `merged_into_id`,

        `has_credit_note`, `total_excl_tax`, `total_vat`, `total_incl_tax`, `vat_breakdown`, `fees`,

        and on each item `invoiced_quantity`, `delivered_quantity`, `unit_price_excl_tax`,

        `amount_excl_tax`, `vat_rate`, `vat_amount`, `amount_incl_tax`. Documents are now sorted by id,

        so that pagination is stable.'
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
        description: 'Starting date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: string
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      - name: type
        in: query
        required: false
        schema:
          type: string
          enum:
          - invoice
~'), q'~                        fees:
                          type: array
                          items:
                            type: object
                            properties:
                              amount_excl_tax:
                                type: number
                              vat_rate:
                                type: number
                              vat_amount:
                                type: number
                              accounting_code:
                                type: string
                  page:
                    type: integer
                  elements:
                    type: integer
              examples:
                Bill:
                  value:
                    content:
                    - id: 252374
                      supplier:
                        id: 90384
                        name: A2S
                      invoice_date: '2022-01-11T13:20:49Z'
                      delivery_date: '2022-01-11T00:00:00Z'
                      deadline_date: '2022-02-05T00:00:00Z'
                      invoice_total: 14.5
                      items:
                      - id: 261618
                        name: 1KG CHOCOLAT POUDRE VAN HOUTEN SPE BAR
                        unit: Kg
                        quantity: 2
                        price: 7.25
                        contenance_supplier: 1
                        supplier_retained: Y
                    page: 0
                    elements: 1
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      description: 'Use this endpoint to retrieve the list of bills between two dates



        **Documents returned**: invoices and delivery notes (`document_type`). By default

        (`exclude_attached=true`), documents attached to another one (`parent_id`) or reconciled

        into another one (`merged_into_id`) are excluded, exactly like the receptions list in

        Koust: each purchase is counted once. Use `exclude_attached=false` to get every document.


        **Totals** follow the Koust invoice page: lines = unit price excl. tax × invoiced quantity,

        plus document fees (`fees`). An unknown VAT rate is counted as 0, as in Koust.

        `invoice_total` (lines only, without fees, not rounded) is kept for compatibility: use

        `total_excl_tax`, `total_vat` and `total_incl_tax`.


        **Absent field = unknown value** (for example `entry_date`, empty for documents entered

        before 30 November 2026).


        **Change on 30 November 2026**: documents attached or reconciled into another one are no

        longer returned by default (they were counted twice). New fields: `number`, `document_type`,

        `status`, `entry_date`, `delivery_note_number`, `order_id`, `parent_id`, `merged_into_id`,

        `has_credit_note`, `total_excl_tax`, `total_vat`, `total_incl_tax`, `vat_breakdown`, `fees`,

        and on each item `invoiced_quantity`, `delivered_quantity`, `unit_price_excl_tax`,

        `amount_excl_tax`, `vat_rate`, `vat_amount`, `amount_incl_tax`. Documents are now sorted by id,

        so that pagination is stable.'
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
        description: 'Starting date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: string
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      - name: type
        in: query
        required: false
        schema:
          type: string
          enum:
          - invoice
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~          - delivery_note
          - all
          default: all
        description: 'Kind of document: invoices, delivery notes, or both.'
      - name: exclude_attached
        in: query
        required: false
        schema:
          type: boolean
          default: true
        description: 'true (default): only main documents, as in the Koust receptions list. false: also documents
          attached or reconciled into another one.'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Bills
  /closures:
    get:
      summary: List closures
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        name:
                          type: string
                        date:
                          type: string
                        tickets:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: integer
                              name:
                                type: string
                  page:
                    type: integer
                  elements:
                    type: integer
                x-examples:
                  example-1:
                    content:
                    - id: 95581
                      name: CASHPAD898
                      date: '2022-09-25T00:00:00Z'
                      tickets:
                      - id: 4509705
                        name: Ticket N° ac73466f-0175-4b5b-9c58-1d952c04a9cd
                      - id: 4509706
                        name: Ticket N° 5c523d54-282e-4466-8490-4456e69da43f
                      - id: 4509707
                        name: Ticket N° ff2b65ce-d7bc-4f54-beb3-0c6cefab67ad
                      - id: 4509708
                        name: Ticket N° fefccf2a-f81a-4431-80dc-5136e41922f8
                      - id: 4509709
                        name: Ticket N° 97b7b7b7-87ce-4aea-beb9-2096d5585922
                      - id: 4509710
                        name: Ticket N° c4dfe962-8c3e-42ea-abef-dcd2eda35a57
                      - id: 4509711
                        name: Ticket N° a221eb8c-9500-4abd-a647-31f03a58b40a
                      - id: 4509712
                        name: Ticket N° b05aa8e9-9c37-466b-a1d2-7a4d085e3686
                      - id: 4509713
                        name: Ticket N° bf3bfed1-ab41-40d6-b600-cd916394559f
                      - id: 4509714
                        name: Ticket N° 78f97da5-8076-4ad6-a265-3d94173a379d
                      - id: 4509715
                        name: Ticket N° 8899eacc-277a-4272-89b2-cdc9f7b29954
                      - id: 4509716
                        name: Ticket N° 98f34f8a-4648-4695-8978-f91e09f0776d
                      - id: 4509717
                        name: Ticket N° 4c643589-c671-409d-b4d4-2bd11aa70361
                      - id: 4509718
                        name: Ticket N° f36005fa-28aa-4283-a050-05bd72ecfe57
                      - id: 4509719
                        name: Ticket N° ef42eb6d-2bc0-4da1-ba27-565c4a0f6868
                      - id: 4509720
                        name: Ticket N° 918cfe95-d141-4481-95fd-6e875b58a2a1
                      - id: 4509721
                        name: Ticket N° 2833a8d6-19ec-4ce7-9324-053bddbe7695
                      - id: 4509722
                        name: Ticket N° d30fa2bb-0a83-487d-aed8-3fdca2a1b825
                      - id: 4509723
                        name: Ticket N° bfc01a20-9127-4bbf-b49d-744e181136a7
~'), q'~          - delivery_note
          - all
          default: all
        description: 'Kind of document: invoices, delivery notes, or both.'
      - name: exclude_attached
        in: query
        required: false
        schema:
          type: boolean
          default: true
        description: 'true (default): only main documents, as in the Koust receptions list. false: also documents
          attached or reconciled into another one.'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Bills
  /closures:
    get:
      summary: List closures
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        name:
                          type: string
                        date:
                          type: string
                        tickets:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: integer
                              name:
                                type: string
                  page:
                    type: integer
                  elements:
                    type: integer
                x-examples:
                  example-1:
                    content:
                    - id: 95581
                      name: CASHPAD898
                      date: '2022-09-25T00:00:00Z'
                      tickets:
                      - id: 4509705
                        name: Ticket N° ac73466f-0175-4b5b-9c58-1d952c04a9cd
                      - id: 4509706
                        name: Ticket N° 5c523d54-282e-4466-8490-4456e69da43f
                      - id: 4509707
                        name: Ticket N° ff2b65ce-d7bc-4f54-beb3-0c6cefab67ad
                      - id: 4509708
                        name: Ticket N° fefccf2a-f81a-4431-80dc-5136e41922f8
                      - id: 4509709
                        name: Ticket N° 97b7b7b7-87ce-4aea-beb9-2096d5585922
                      - id: 4509710
                        name: Ticket N° c4dfe962-8c3e-42ea-abef-dcd2eda35a57
                      - id: 4509711
                        name: Ticket N° a221eb8c-9500-4abd-a647-31f03a58b40a
                      - id: 4509712
                        name: Ticket N° b05aa8e9-9c37-466b-a1d2-7a4d085e3686
                      - id: 4509713
                        name: Ticket N° bf3bfed1-ab41-40d6-b600-cd916394559f
                      - id: 4509714
                        name: Ticket N° 78f97da5-8076-4ad6-a265-3d94173a379d
                      - id: 4509715
                        name: Ticket N° 8899eacc-277a-4272-89b2-cdc9f7b29954
                      - id: 4509716
                        name: Ticket N° 98f34f8a-4648-4695-8978-f91e09f0776d
                      - id: 4509717
                        name: Ticket N° 4c643589-c671-409d-b4d4-2bd11aa70361
                      - id: 4509718
                        name: Ticket N° f36005fa-28aa-4283-a050-05bd72ecfe57
                      - id: 4509719
                        name: Ticket N° ef42eb6d-2bc0-4da1-ba27-565c4a0f6868
                      - id: 4509720
                        name: Ticket N° 918cfe95-d141-4481-95fd-6e875b58a2a1
                      - id: 4509721
                        name: Ticket N° 2833a8d6-19ec-4ce7-9324-053bddbe7695
                      - id: 4509722
                        name: Ticket N° d30fa2bb-0a83-487d-aed8-3fdca2a1b825
                      - id: 4509723
                        name: Ticket N° bfc01a20-9127-4bbf-b49d-744e181136a7
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4509724
                        name: Ticket N° faa8e01e-a8ab-4948-906d-4fb57935cdbf
                      - id: 4509725
                        name: Ticket N° 4c6cb285-1f7f-4cd4-91c5-eb0c6fb34afa
                      - id: 4509726
                        name: Ticket N° 904038a0-dff5-4bfb-88b3-923cd471e904
                      - id: 4509727
                        name: Ticket N° 90dcd045-adfd-4084-90ae-87ade507a382
                      - id: 4509728
                        name: Ticket N° 1b6549b7-ec6b-4356-9558-c2f2b2f19687
                      - id: 4509729
                        name: Ticket N° 4289b897-693d-4ef1-9989-3baa04653961
                      - id: 4509730
                        name: Ticket N° 0448e16f-e8c3-4fad-b7cc-9b03cb6d8d6c
                      - id: 4509731
                        name: Ticket N° 53839a79-e8fa-437f-a0d5-bff050198527
                      - id: 4509732
                        name: Ticket N° 9675fb0f-b3c0-4d8d-8ae0-2c3b4bdf7b22
                      - id: 4509733
                        name: Ticket N° a4383b74-7a19-4bd0-8d49-26cffd6c42d2
                      - id: 4509734
                        name: Ticket N° 87a1d755-4c21-4066-96a5-95bc5d1b367d
                      - id: 4509735
                        name: Ticket N° a687170a-ef7b-4517-acd0-2c4fb3b76aaf
                      - id: 4509736
                        name: Ticket N° 7e52c663-c43d-453b-844d-f18d8ada58be
                      - id: 4509737
                        name: Ticket N° aee2c5f0-4bc1-4bd3-9b6b-1f2735a1300f
                      - id: 4509738
                        name: Ticket N° eac6ea9e-75be-40ab-8f89-eb6c9fc04591
                      - id: 4509739
                        name: Ticket N° 63be8df0-694f-41a0-80d5-70cb22266b0b
                      - id: 4509740
                        name: Ticket N° 8ccd2eec-4b43-49cb-8ac5-f7d3a9c32b11
                      - id: 4509741
                        name: Ticket N° 70c3bbf1-e4b3-4faf-84e6-30e52b213f2c
                      - id: 4509742
                        name: Ticket N° 6fd54bb9-2308-4e34-9c9d-af79fc35f798
                      - id: 4509743
                        name: Ticket N° 7fe47a90-b4b7-4ce3-b133-68e9c6f8e920
                      - id: 4509744
                        name: Ticket N° 32843482-d033-497d-b190-2e4f9b0524c6
                      - id: 4509745
                        name: Ticket N° d62fe51c-4048-40ad-bb61-a84990240b33
                      - id: 4509746
                        name: Ticket N° e0d948f9-842f-4caa-9984-eac911930dea
                      - id: 4509747
                        name: Ticket N° 937ab070-a2e2-4931-9dca-8d73132039be
                      - id: 4509748
                        name: Ticket N° 92b4dce8-458f-4d51-b320-f9bec4ac0e50
                    - id: 95456
                      name: CASHPAD897
                      date: '2022-09-24T00:00:00Z'
                      tickets:
                      - id: 4500594
                        name: Ticket N° 015c45e9-5335-4870-8e50-3d453824fc45
                      - id: 4500595
                        name: Ticket N° 18cd99c3-269d-470f-a495-8b39bd0ca44a
                      - id: 4500596
                        name: Ticket N° cff575a9-bb3b-48e0-8718-80a3cb853f29
                      - id: 4500597
                        name: Ticket N° f23d2d11-3754-4c2c-93f4-c45f12cbc619
                      - id: 4500598
                        name: Ticket N° dd479616-5593-4318-8eb2-5d5247a74a4d
                      - id: 4500599
                        name: Ticket N° 5fd8f31f-1195-4b1c-bc2f-61d1b4e44234
                      - id: 4500600
                        name: Ticket N° c135b19c-6fe6-484f-a0cf-98964c7ac0f9
                      - id: 4500601
                        name: Ticket N° 99ed5350-5d9b-49f1-8414-c4c437de7b24
                      - id: 4500602
                        name: Ticket N° e82c5226-09f9-4f05-847e-0ce83e7e903f
~'), q'~                      - id: 4509724
                        name: Ticket N° faa8e01e-a8ab-4948-906d-4fb57935cdbf
                      - id: 4509725
                        name: Ticket N° 4c6cb285-1f7f-4cd4-91c5-eb0c6fb34afa
                      - id: 4509726
                        name: Ticket N° 904038a0-dff5-4bfb-88b3-923cd471e904
                      - id: 4509727
                        name: Ticket N° 90dcd045-adfd-4084-90ae-87ade507a382
                      - id: 4509728
                        name: Ticket N° 1b6549b7-ec6b-4356-9558-c2f2b2f19687
                      - id: 4509729
                        name: Ticket N° 4289b897-693d-4ef1-9989-3baa04653961
                      - id: 4509730
                        name: Ticket N° 0448e16f-e8c3-4fad-b7cc-9b03cb6d8d6c
                      - id: 4509731
                        name: Ticket N° 53839a79-e8fa-437f-a0d5-bff050198527
                      - id: 4509732
                        name: Ticket N° 9675fb0f-b3c0-4d8d-8ae0-2c3b4bdf7b22
                      - id: 4509733
                        name: Ticket N° a4383b74-7a19-4bd0-8d49-26cffd6c42d2
                      - id: 4509734
                        name: Ticket N° 87a1d755-4c21-4066-96a5-95bc5d1b367d
                      - id: 4509735
                        name: Ticket N° a687170a-ef7b-4517-acd0-2c4fb3b76aaf
                      - id: 4509736
                        name: Ticket N° 7e52c663-c43d-453b-844d-f18d8ada58be
                      - id: 4509737
                        name: Ticket N° aee2c5f0-4bc1-4bd3-9b6b-1f2735a1300f
                      - id: 4509738
                        name: Ticket N° eac6ea9e-75be-40ab-8f89-eb6c9fc04591
                      - id: 4509739
                        name: Ticket N° 63be8df0-694f-41a0-80d5-70cb22266b0b
                      - id: 4509740
                        name: Ticket N° 8ccd2eec-4b43-49cb-8ac5-f7d3a9c32b11
                      - id: 4509741
                        name: Ticket N° 70c3bbf1-e4b3-4faf-84e6-30e52b213f2c
                      - id: 4509742
                        name: Ticket N° 6fd54bb9-2308-4e34-9c9d-af79fc35f798
                      - id: 4509743
                        name: Ticket N° 7fe47a90-b4b7-4ce3-b133-68e9c6f8e920
                      - id: 4509744
                        name: Ticket N° 32843482-d033-497d-b190-2e4f9b0524c6
                      - id: 4509745
                        name: Ticket N° d62fe51c-4048-40ad-bb61-a84990240b33
                      - id: 4509746
                        name: Ticket N° e0d948f9-842f-4caa-9984-eac911930dea
                      - id: 4509747
                        name: Ticket N° 937ab070-a2e2-4931-9dca-8d73132039be
                      - id: 4509748
                        name: Ticket N° 92b4dce8-458f-4d51-b320-f9bec4ac0e50
                    - id: 95456
                      name: CASHPAD897
                      date: '2022-09-24T00:00:00Z'
                      tickets:
                      - id: 4500594
                        name: Ticket N° 015c45e9-5335-4870-8e50-3d453824fc45
                      - id: 4500595
                        name: Ticket N° 18cd99c3-269d-470f-a495-8b39bd0ca44a
                      - id: 4500596
                        name: Ticket N° cff575a9-bb3b-48e0-8718-80a3cb853f29
                      - id: 4500597
                        name: Ticket N° f23d2d11-3754-4c2c-93f4-c45f12cbc619
                      - id: 4500598
                        name: Ticket N° dd479616-5593-4318-8eb2-5d5247a74a4d
                      - id: 4500599
                        name: Ticket N° 5fd8f31f-1195-4b1c-bc2f-61d1b4e44234
                      - id: 4500600
                        name: Ticket N° c135b19c-6fe6-484f-a0cf-98964c7ac0f9
                      - id: 4500601
                        name: Ticket N° 99ed5350-5d9b-49f1-8414-c4c437de7b24
                      - id: 4500602
                        name: Ticket N° e82c5226-09f9-4f05-847e-0ce83e7e903f
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4500603
                        name: Ticket N° 4649a997-61c8-4d75-98cb-9faf52f0be3f
                      - id: 4500604
                        name: Ticket N° 19f8b194-3750-40f2-a55f-8ff1935513de
                      - id: 4500605
                        name: Ticket N° b3cc3283-6b99-4300-aad9-1ba1135f6ded
                      - id: 4500606
                        name: Ticket N° ee457582-a5c9-4016-9816-5fa1edc54c9e
                      - id: 4500607
                        name: Ticket N° 6dc6c7af-96ef-4051-bd6c-a2c689e5960a
                      - id: 4500608
                        name: Ticket N° 68265cce-3bb4-4448-b100-f9deb74c9371
                      - id: 4500609
                        name: Ticket N° 609be277-77c8-47cf-a7fa-971e866cb401
                      - id: 4500610
                        name: Ticket N° 47edd6b3-5afb-4095-939b-54b5a757a71c
                      - id: 4500611
                        name: Ticket N° c8744e3d-bff1-44a9-bb75-0c1b614a16a3
                      - id: 4500612
                        name: Ticket N° b5222fb1-4865-4b0e-bc41-511bf8901483
                      - id: 4500613
                        name: Ticket N° aa9059ed-c0e6-4fb2-ba1a-8a6aa9e2c929
                      - id: 4500614
                        name: Ticket N° 7df2f6b4-c09b-448b-aa24-5a9d02f0751c
                      - id: 4500615
                        name: Ticket N° e9e9a509-1a09-400a-b7d1-447523aca9ca
                      - id: 4500616
                        name: Ticket N° ba42d190-d7f5-4471-95cb-46dcd7fa350b
                      - id: 4500617
                        name: Ticket N° 6d7e7ab4-2c7a-4bc9-88a8-ef714662e6b8
                      - id: 4500618
                        name: Ticket N° 3ef74766-05f2-42d5-a44b-268d62fba1a7
                      - id: 4500619
                        name: Ticket N° d388e74f-f07d-4ed4-81c9-25276915a880
                      - id: 4500620
                        name: Ticket N° a76fb0e0-281b-4749-aada-851f99c50ffc
                      - id: 4500621
                        name: Ticket N° c68a281a-de6c-4112-81f2-73c4aab72806
                      - id: 4500622
                        name: Ticket N° 27d55610-91aa-499b-bdd9-81944cfa7933
                      - id: 4500623
                        name: Ticket N° 53e014ee-939b-413f-a3a1-4fad034f72a8
                      - id: 4500624
                        name: Ticket N° ea077892-0c17-46d2-b013-99194ec757f7
                      - id: 4500625
                        name: Ticket N° 2cd5bf5e-e120-4cd2-b6a6-114399630591
                      - id: 4500626
                        name: Ticket N° 9314b9c2-5a29-4b18-8a04-1544da23bc97
                      - id: 4500627
                        name: Ticket N° 3fff4544-66d1-409e-9999-ecc8fd6d9b64
                      - id: 4500628
                        name: Ticket N° 9ba2d14c-d8c5-491e-bed2-9b1e7f647a91
                      - id: 4500629
                        name: Ticket N° 46a82716-800e-47ee-a5b7-5fe19d0deaff
                      - id: 4500630
                        name: Ticket N° 9227120f-14d5-4db0-bc80-de9766492c44
                      - id: 4500631
                        name: Ticket N° 4bbd2901-8b58-4d81-812f-b6be6d9c5259
                      - id: 4500632
                        name: Ticket N° ff52e074-a029-438b-ba44-ee3ae15be773
                      - id: 4500633
                        name: Ticket N° 04869833-94e7-4de5-a8ed-2e2bf03e3538
                      - id: 4500634
                        name: Ticket N° 616ccd89-1a59-4015-8486-e8bc76f68da6
                      - id: 4500635
                        name: Ticket N° 813c2d8e-ef86-4280-8dea-fbf6550e7684
                      - id: 4500636
                        name: Ticket N° 2060e74d-4536-4b65-8e3e-f1280b0285c1
                      - id: 4500637
                        name: Ticket N° db205041-3ba6-40e0-baf1-d725e4d8e6b9
                      - id: 4500638
~'), q'~                      - id: 4500603
                        name: Ticket N° 4649a997-61c8-4d75-98cb-9faf52f0be3f
                      - id: 4500604
                        name: Ticket N° 19f8b194-3750-40f2-a55f-8ff1935513de
                      - id: 4500605
                        name: Ticket N° b3cc3283-6b99-4300-aad9-1ba1135f6ded
                      - id: 4500606
                        name: Ticket N° ee457582-a5c9-4016-9816-5fa1edc54c9e
                      - id: 4500607
                        name: Ticket N° 6dc6c7af-96ef-4051-bd6c-a2c689e5960a
                      - id: 4500608
                        name: Ticket N° 68265cce-3bb4-4448-b100-f9deb74c9371
                      - id: 4500609
                        name: Ticket N° 609be277-77c8-47cf-a7fa-971e866cb401
                      - id: 4500610
                        name: Ticket N° 47edd6b3-5afb-4095-939b-54b5a757a71c
                      - id: 4500611
                        name: Ticket N° c8744e3d-bff1-44a9-bb75-0c1b614a16a3
                      - id: 4500612
                        name: Ticket N° b5222fb1-4865-4b0e-bc41-511bf8901483
                      - id: 4500613
                        name: Ticket N° aa9059ed-c0e6-4fb2-ba1a-8a6aa9e2c929
                      - id: 4500614
                        name: Ticket N° 7df2f6b4-c09b-448b-aa24-5a9d02f0751c
                      - id: 4500615
                        name: Ticket N° e9e9a509-1a09-400a-b7d1-447523aca9ca
                      - id: 4500616
                        name: Ticket N° ba42d190-d7f5-4471-95cb-46dcd7fa350b
                      - id: 4500617
                        name: Ticket N° 6d7e7ab4-2c7a-4bc9-88a8-ef714662e6b8
                      - id: 4500618
                        name: Ticket N° 3ef74766-05f2-42d5-a44b-268d62fba1a7
                      - id: 4500619
                        name: Ticket N° d388e74f-f07d-4ed4-81c9-25276915a880
                      - id: 4500620
                        name: Ticket N° a76fb0e0-281b-4749-aada-851f99c50ffc
                      - id: 4500621
                        name: Ticket N° c68a281a-de6c-4112-81f2-73c4aab72806
                      - id: 4500622
                        name: Ticket N° 27d55610-91aa-499b-bdd9-81944cfa7933
                      - id: 4500623
                        name: Ticket N° 53e014ee-939b-413f-a3a1-4fad034f72a8
                      - id: 4500624
                        name: Ticket N° ea077892-0c17-46d2-b013-99194ec757f7
                      - id: 4500625
                        name: Ticket N° 2cd5bf5e-e120-4cd2-b6a6-114399630591
                      - id: 4500626
                        name: Ticket N° 9314b9c2-5a29-4b18-8a04-1544da23bc97
                      - id: 4500627
                        name: Ticket N° 3fff4544-66d1-409e-9999-ecc8fd6d9b64
                      - id: 4500628
                        name: Ticket N° 9ba2d14c-d8c5-491e-bed2-9b1e7f647a91
                      - id: 4500629
                        name: Ticket N° 46a82716-800e-47ee-a5b7-5fe19d0deaff
                      - id: 4500630
                        name: Ticket N° 9227120f-14d5-4db0-bc80-de9766492c44
                      - id: 4500631
                        name: Ticket N° 4bbd2901-8b58-4d81-812f-b6be6d9c5259
                      - id: 4500632
                        name: Ticket N° ff52e074-a029-438b-ba44-ee3ae15be773
                      - id: 4500633
                        name: Ticket N° 04869833-94e7-4de5-a8ed-2e2bf03e3538
                      - id: 4500634
                        name: Ticket N° 616ccd89-1a59-4015-8486-e8bc76f68da6
                      - id: 4500635
                        name: Ticket N° 813c2d8e-ef86-4280-8dea-fbf6550e7684
                      - id: 4500636
                        name: Ticket N° 2060e74d-4536-4b65-8e3e-f1280b0285c1
                      - id: 4500637
                        name: Ticket N° db205041-3ba6-40e0-baf1-d725e4d8e6b9
                      - id: 4500638
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        name: Ticket N° 5a60dd19-0358-4974-b5cb-3691fc544059
                      - id: 4500639
                        name: Ticket N° fbbb34dd-1211-4260-9799-41cb0c2e278e
                      - id: 4500640
                        name: Ticket N° 5fef34bb-d7df-40c3-be19-8271bbbf1306
                      - id: 4500641
                        name: Ticket N° fb93b049-7156-4411-aa62-dbf8c3844485
                      - id: 4500642
                        name: Ticket N° 883e9f13-fb0f-4982-a54e-89ff1188276a
                      - id: 4500643
                        name: Ticket N° fbcee9b4-6e84-4cee-b57b-00b1d6939b84
                      - id: 4500644
                        name: Ticket N° 4d7455b0-0085-4e67-bcfa-293b4d27c3f2
                    - id: 95332
                      name: CASHPAD896
                      date: '2022-09-23T00:00:00Z'
                      tickets:
                      - id: 4491271
                        name: Ticket N° 0a2eac90-ebcb-49b9-b45b-b59dcaa9e652
                      - id: 4491272
                        name: Ticket N° 5b20f1b4-8a5f-4f56-ae03-d361939709a4
                      - id: 4491273
                        name: Ticket N° 63d4d89d-e8cc-4c9a-b7a1-d6f4ac391030
                      - id: 4491274
                        name: Ticket N° e6e29aec-c0a8-4150-b00e-e5f439769711
                      - id: 4491275
                        name: Ticket N° 08838ab9-3cb1-431a-95fe-f7f1263367fb
                      - id: 4491276
                        name: Ticket N° 54fafd31-6e3a-40df-b6c1-7de134d08128
                      - id: 4491277
                        name: Ticket N° d8a551e4-c05c-42a0-851c-c732e25eff74
                      - id: 4491278
                        name: Ticket N° 8df0e375-3b27-43cb-a2d3-988e30c69ccf
                      - id: 4491279
                        name: Ticket N° e20f3809-d9e9-4a9b-b8a9-a46a166e1236
                      - id: 4491280
                        name: Ticket N° e1b29f26-6375-4cda-a5ba-49629e96f7bb
                      - id: 4491281
                        name: Ticket N° 96f10aee-1aeb-4e2f-b238-7674f799e0f9
                      - id: 4491282
                        name: Ticket N° 4087accf-865e-4274-9fda-8d6dc1b8b119
                      - id: 4491283
                        name: Ticket N° 864579ac-5ff6-47ba-8d5e-5d32f91a22f1
                      - id: 4491284
                        name: Ticket N° dafeee21-7e37-4cbc-96b8-e854db922a3f
                      - id: 4491285
                        name: Ticket N° 72373a2f-9ae2-4bc6-aac4-2c015aafe1bf
                      - id: 4491286
                        name: Ticket N° 2a3ed909-3db1-47b3-84a9-aec6892149fb
                      - id: 4491287
                        name: Ticket N° 6151b1bf-c495-4a18-8e66-1b68c57ed260
                      - id: 4491288
                        name: Ticket N° 77e5489a-6ab6-4309-bf9e-90916c00b11c
                      - id: 4491289
                        name: Ticket N° 636ab635-6907-4fb4-a495-02dc413ae9a6
                      - id: 4491290
                        name: Ticket N° 94337ba3-9a65-4bcb-bb98-9f933e78a160
                      - id: 4491291
                        name: Ticket N° a567991c-296e-494e-bf5c-d1165213fe3c
                      - id: 4491292
                        name: Ticket N° 4439c7f2-d27a-4db8-9021-64bd9c7cf3cf
                      - id: 4491293
                        name: Ticket N° f9fccc32-562a-486e-84a3-7dfb59e4369f
                      - id: 4491294
                        name: Ticket N° 9148e990-e40b-46f8-b4a3-3a6ab162b130
                      - id: 4491295
                        name: Ticket N° ddad33b9-7983-41e7-b34c-80410b1bd017
                      - id: 4491296
                        name: Ticket N° 470e9bd3-023f-43e1-9dbd-f62198ba18ca
                      - id: 4491297
                        name: Ticket N° 287f04ea-7102-4d87-9b0c-034206299171
                      - id: 4491298
~'), q'~                        name: Ticket N° 5a60dd19-0358-4974-b5cb-3691fc544059
                      - id: 4500639
                        name: Ticket N° fbbb34dd-1211-4260-9799-41cb0c2e278e
                      - id: 4500640
                        name: Ticket N° 5fef34bb-d7df-40c3-be19-8271bbbf1306
                      - id: 4500641
                        name: Ticket N° fb93b049-7156-4411-aa62-dbf8c3844485
                      - id: 4500642
                        name: Ticket N° 883e9f13-fb0f-4982-a54e-89ff1188276a
                      - id: 4500643
                        name: Ticket N° fbcee9b4-6e84-4cee-b57b-00b1d6939b84
                      - id: 4500644
                        name: Ticket N° 4d7455b0-0085-4e67-bcfa-293b4d27c3f2
                    - id: 95332
                      name: CASHPAD896
                      date: '2022-09-23T00:00:00Z'
                      tickets:
                      - id: 4491271
                        name: Ticket N° 0a2eac90-ebcb-49b9-b45b-b59dcaa9e652
                      - id: 4491272
                        name: Ticket N° 5b20f1b4-8a5f-4f56-ae03-d361939709a4
                      - id: 4491273
                        name: Ticket N° 63d4d89d-e8cc-4c9a-b7a1-d6f4ac391030
                      - id: 4491274
                        name: Ticket N° e6e29aec-c0a8-4150-b00e-e5f439769711
                      - id: 4491275
                        name: Ticket N° 08838ab9-3cb1-431a-95fe-f7f1263367fb
                      - id: 4491276
                        name: Ticket N° 54fafd31-6e3a-40df-b6c1-7de134d08128
                      - id: 4491277
                        name: Ticket N° d8a551e4-c05c-42a0-851c-c732e25eff74
                      - id: 4491278
                        name: Ticket N° 8df0e375-3b27-43cb-a2d3-988e30c69ccf
                      - id: 4491279
                        name: Ticket N° e20f3809-d9e9-4a9b-b8a9-a46a166e1236
                      - id: 4491280
                        name: Ticket N° e1b29f26-6375-4cda-a5ba-49629e96f7bb
                      - id: 4491281
                        name: Ticket N° 96f10aee-1aeb-4e2f-b238-7674f799e0f9
                      - id: 4491282
                        name: Ticket N° 4087accf-865e-4274-9fda-8d6dc1b8b119
                      - id: 4491283
                        name: Ticket N° 864579ac-5ff6-47ba-8d5e-5d32f91a22f1
                      - id: 4491284
                        name: Ticket N° dafeee21-7e37-4cbc-96b8-e854db922a3f
                      - id: 4491285
                        name: Ticket N° 72373a2f-9ae2-4bc6-aac4-2c015aafe1bf
                      - id: 4491286
                        name: Ticket N° 2a3ed909-3db1-47b3-84a9-aec6892149fb
                      - id: 4491287
                        name: Ticket N° 6151b1bf-c495-4a18-8e66-1b68c57ed260
                      - id: 4491288
                        name: Ticket N° 77e5489a-6ab6-4309-bf9e-90916c00b11c
                      - id: 4491289
                        name: Ticket N° 636ab635-6907-4fb4-a495-02dc413ae9a6
                      - id: 4491290
                        name: Ticket N° 94337ba3-9a65-4bcb-bb98-9f933e78a160
                      - id: 4491291
                        name: Ticket N° a567991c-296e-494e-bf5c-d1165213fe3c
                      - id: 4491292
                        name: Ticket N° 4439c7f2-d27a-4db8-9021-64bd9c7cf3cf
                      - id: 4491293
                        name: Ticket N° f9fccc32-562a-486e-84a3-7dfb59e4369f
                      - id: 4491294
                        name: Ticket N° 9148e990-e40b-46f8-b4a3-3a6ab162b130
                      - id: 4491295
                        name: Ticket N° ddad33b9-7983-41e7-b34c-80410b1bd017
                      - id: 4491296
                        name: Ticket N° 470e9bd3-023f-43e1-9dbd-f62198ba18ca
                      - id: 4491297
                        name: Ticket N° 287f04ea-7102-4d87-9b0c-034206299171
                      - id: 4491298
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        name: Ticket N° d7b35ba1-2ca8-4bf1-8fbe-50445f23a104
                      - id: 4491299
                        name: Ticket N° b565f872-6965-4d97-a062-df92f5ed3bf4
                    - id: 95190
                      name: CASHPAD895
                      date: '2022-09-22T00:00:00Z'
                      tickets:
                      - id: 4481473
                        name: Ticket N° c63774b9-aa59-47c3-a384-3f020e30afae
                      - id: 4481474
                        name: Ticket N° 51e5ca32-15a6-47fb-8b0d-1eab62c82ee7
                      - id: 4481475
                        name: Ticket N° b060ab16-4b07-4335-877d-ac3938eea720
                      - id: 4481476
                        name: Ticket N° 1e3d28a6-ddda-4995-9249-7dab58bbd7d9
                      - id: 4481477
                        name: Ticket N° b000b467-32ee-4199-8a72-211b02e3fbc1
                      - id: 4481478
                        name: Ticket N° d1103c18-7ff8-4301-8644-9e82a460752f
                      - id: 4481479
                        name: Ticket N° 1997744d-ccd7-4bfa-b19c-2e78c1a42b14
                      - id: 4481480
                        name: Ticket N° e7c88692-73ba-40ae-9c9b-c9cebdaf6d1a
                      - id: 4481481
                        name: Ticket N° 90db3edc-c709-41df-8137-0f3ecdab3e32
                      - id: 4481482
                        name: Ticket N° b0b340af-440d-4708-916a-2ad0b3d7c545
                      - id: 4481483
                        name: Ticket N° b90b6bfe-8580-49bd-8fe9-89f2be5524fa
                      - id: 4481484
                        name: Ticket N° 6052a871-747a-49ee-a8bd-2bcd07d0199f
                      - id: 4481485
                        name: Ticket N° 16767800-c596-4215-88e9-f7854716738c
                      - id: 4481486
                        name: Ticket N° 46ae7696-84f2-4aef-bd80-406d2f3fb564
                      - id: 4481487
                        name: Ticket N° 74c8c730-cebd-4697-8a52-404315897eb7
                      - id: 4481488
                        name: Ticket N° 4f6888f2-d926-4d8c-8e90-4da55c905a40
                      - id: 4481489
                        name: Ticket N° 57b15ca5-d768-4b95-bdb9-ec7b460b4bd0
                      - id: 4481490
                        name: Ticket N° e4674062-7aaf-4234-ae45-14cc6a1e1de8
                      - id: 4481491
                        name: Ticket N° 83e23013-145c-42d0-a720-10ece3050f86
                      - id: 4481492
                        name: Ticket N° 71416c58-6c80-4064-a6f3-f72d84128f4a
                      - id: 4481493
                        name: Ticket N° 025f49f1-6e93-464e-966a-1e5e43920da3
                      - id: 4481494
                        name: Ticket N° 67c1a38d-02c9-42ae-b0b4-f321296e481d
                      - id: 4481495
                        name: Ticket N° 0d9a4bd7-7ae5-4ce8-a0de-718cc7cec7ce
                      - id: 4481496
                        name: Ticket N° 9bf4cb78-8816-423c-bf24-0bf30ea3a226
                      - id: 4481497
                        name: Ticket N° 09c8562a-df27-42f2-878e-f0977163238a
                      - id: 4481498
                        name: Ticket N° 6467c3b3-c096-4923-8edd-801464d80e94
                      - id: 4481499
                        name: Ticket N° 2cf278c1-ab4d-4a58-b2a5-44a0a3f14045
                      - id: 4481500
                        name: Ticket N° be96d04b-98bd-4973-aca1-cc045716eea9
                      - id: 4481501
                        name: Ticket N° 6e4905e9-5e32-4726-bd8c-110116e8ac20
                      - id: 4481502
                        name: Ticket N° d6d4935c-0f79-463d-9470-891f44019a20
                      - id: 4481503
                        name: Ticket N° d32dbb65-1e18-4f8c-90b3-a44a92411319
                      - id: 4481504
                        name: Ticket N° 52d287ab-1d18-4453-85c4-ffc8db801841
                      - id: 4481505
~'), q'~                        name: Ticket N° d7b35ba1-2ca8-4bf1-8fbe-50445f23a104
                      - id: 4491299
                        name: Ticket N° b565f872-6965-4d97-a062-df92f5ed3bf4
                    - id: 95190
                      name: CASHPAD895
                      date: '2022-09-22T00:00:00Z'
                      tickets:
                      - id: 4481473
                        name: Ticket N° c63774b9-aa59-47c3-a384-3f020e30afae
                      - id: 4481474
                        name: Ticket N° 51e5ca32-15a6-47fb-8b0d-1eab62c82ee7
                      - id: 4481475
                        name: Ticket N° b060ab16-4b07-4335-877d-ac3938eea720
                      - id: 4481476
                        name: Ticket N° 1e3d28a6-ddda-4995-9249-7dab58bbd7d9
                      - id: 4481477
                        name: Ticket N° b000b467-32ee-4199-8a72-211b02e3fbc1
                      - id: 4481478
                        name: Ticket N° d1103c18-7ff8-4301-8644-9e82a460752f
                      - id: 4481479
                        name: Ticket N° 1997744d-ccd7-4bfa-b19c-2e78c1a42b14
                      - id: 4481480
                        name: Ticket N° e7c88692-73ba-40ae-9c9b-c9cebdaf6d1a
                      - id: 4481481
                        name: Ticket N° 90db3edc-c709-41df-8137-0f3ecdab3e32
                      - id: 4481482
                        name: Ticket N° b0b340af-440d-4708-916a-2ad0b3d7c545
                      - id: 4481483
                        name: Ticket N° b90b6bfe-8580-49bd-8fe9-89f2be5524fa
                      - id: 4481484
                        name: Ticket N° 6052a871-747a-49ee-a8bd-2bcd07d0199f
                      - id: 4481485
                        name: Ticket N° 16767800-c596-4215-88e9-f7854716738c
                      - id: 4481486
                        name: Ticket N° 46ae7696-84f2-4aef-bd80-406d2f3fb564
                      - id: 4481487
                        name: Ticket N° 74c8c730-cebd-4697-8a52-404315897eb7
                      - id: 4481488
                        name: Ticket N° 4f6888f2-d926-4d8c-8e90-4da55c905a40
                      - id: 4481489
                        name: Ticket N° 57b15ca5-d768-4b95-bdb9-ec7b460b4bd0
                      - id: 4481490
                        name: Ticket N° e4674062-7aaf-4234-ae45-14cc6a1e1de8
                      - id: 4481491
                        name: Ticket N° 83e23013-145c-42d0-a720-10ece3050f86
                      - id: 4481492
                        name: Ticket N° 71416c58-6c80-4064-a6f3-f72d84128f4a
                      - id: 4481493
                        name: Ticket N° 025f49f1-6e93-464e-966a-1e5e43920da3
                      - id: 4481494
                        name: Ticket N° 67c1a38d-02c9-42ae-b0b4-f321296e481d
                      - id: 4481495
                        name: Ticket N° 0d9a4bd7-7ae5-4ce8-a0de-718cc7cec7ce
                      - id: 4481496
                        name: Ticket N° 9bf4cb78-8816-423c-bf24-0bf30ea3a226
                      - id: 4481497
                        name: Ticket N° 09c8562a-df27-42f2-878e-f0977163238a
                      - id: 4481498
                        name: Ticket N° 6467c3b3-c096-4923-8edd-801464d80e94
                      - id: 4481499
                        name: Ticket N° 2cf278c1-ab4d-4a58-b2a5-44a0a3f14045
                      - id: 4481500
                        name: Ticket N° be96d04b-98bd-4973-aca1-cc045716eea9
                      - id: 4481501
                        name: Ticket N° 6e4905e9-5e32-4726-bd8c-110116e8ac20
                      - id: 4481502
                        name: Ticket N° d6d4935c-0f79-463d-9470-891f44019a20
                      - id: 4481503
                        name: Ticket N° d32dbb65-1e18-4f8c-90b3-a44a92411319
                      - id: 4481504
                        name: Ticket N° 52d287ab-1d18-4453-85c4-ffc8db801841
                      - id: 4481505
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        name: Ticket N° b078af72-b7d3-4853-9e68-635e4d0324c2
                      - id: 4481506
                        name: Ticket N° fc47980b-e452-436f-a786-dd22aefc0bc9
                      - id: 4481507
                        name: Ticket N° 037e383d-e410-4f55-aabf-0875e50c3a9f
                      - id: 4481508
                        name: Ticket N° 8055bfeb-ccee-447d-8070-b84bb69c718b
                      - id: 4481509
                        name: Ticket N° e8724b6c-8d56-4ae7-9076-f5b51b265837
                      - id: 4481510
                        name: Ticket N° 44051c4c-ecd9-45f4-82e1-a1dfa7c19c52
                    - id: 94995
                      name: CASHPAD894
                      date: '2022-09-21T00:00:00Z'
                      tickets:
                      - id: 4472527
                        name: Ticket N° a4c02161-36e5-4d6d-a1da-60b20ea1cd90
                      - id: 4472528
                        name: Ticket N° 4c1c982c-c4f5-4c6d-bea0-3bfeb3af5643
                      - id: 4472529
                        name: Ticket N° 881f3839-e613-4b41-a2c7-9174ba83671b
                      - id: 4472530
                        name: Ticket N° 1faa8207-2e41-4aa6-8270-3157317607dc
                      - id: 4472531
                        name: Ticket N° eaaf39d9-4b61-49b2-96b0-88c790be949b
                      - id: 4472532
                        name: Ticket N° 287ed322-8a4e-4faa-8997-89107a514a6c
                      - id: 4472533
                        name: Ticket N° f6afefc5-b3a0-4d6c-b594-d529d32bb261
                      - id: 4472534
                        name: Ticket N° 0cd32183-2d14-44e2-b08c-d6b881e591bd
                      - id: 4472535
                        name: Ticket N° 433e5718-787d-46cb-ae68-9b26c4925671
                      - id: 4472536
                        name: Ticket N° 07d1dd1f-dcc9-4c02-a33f-68a1a5c8d7c1
                      - id: 4472537
                        name: Ticket N° 0ec3aafd-9410-4d55-b04c-9d2f24befe92
                      - id: 4472538
                        name: Ticket N° 852bf4d2-74d0-4e58-91d7-40d24541fa34
                      - id: 4472539
                        name: Ticket N° fddf9637-8008-4761-bebd-30e4e964e91e
                      - id: 4472540
                        name: Ticket N° e884ad1e-6153-4d7a-afe4-67b85fcb05c7
                      - id: 4472541
                        name: Ticket N° 56da7e0c-147d-4d16-816a-2076cc5d7d75
                      - id: 4472542
                        name: Ticket N° fe84afee-a369-4e4c-80f5-f1684c0be123
                      - id: 4472543
                        name: Ticket N° 3958a7ad-341a-47a2-a41e-f806cdcd84cc
                      - id: 4472544
                        name: Ticket N° 87b3b80b-dbec-475a-82c7-e14098bd9a41
                      - id: 4472545
                        name: Ticket N° 678a6db2-f7f0-4786-9ca5-1207e527cb0a
                      - id: 4472546
                        name: Ticket N° d3f643de-c1f9-4460-925d-0bb3cdb20c21
                      - id: 4472547
                        name: Ticket N° 06b3de0b-bed0-4781-9b56-53ce92fc9118
                      - id: 4472548
                        name: Ticket N° 24e659bb-d11a-4444-b260-d7ca9c19d2f2
                      - id: 4472549
                        name: Ticket N° 2ad3732a-d3b5-496a-903b-9e492bc57b0d
                      - id: 4472550
                        name: Ticket N° 9ca75de9-33f7-43b6-8f23-84e7fc8b95f9
                      - id: 4472551
                        name: Ticket N° 224f7cce-cb49-49bc-a784-11472ac2e719
                      - id: 4472552
                        name: Ticket N° 2f265cb5-0875-4555-b897-ad4fa4d837f8
                      - id: 4472553
                        name: Ticket N° baeb21e2-50bb-43e3-b272-ecd7b7578b15
                    - id: 94819
                      name: CASHPAD893
                      date: '2022-09-20T00:00:00Z'
                      tickets:
~'), q'~                        name: Ticket N° b078af72-b7d3-4853-9e68-635e4d0324c2
                      - id: 4481506
                        name: Ticket N° fc47980b-e452-436f-a786-dd22aefc0bc9
                      - id: 4481507
                        name: Ticket N° 037e383d-e410-4f55-aabf-0875e50c3a9f
                      - id: 4481508
                        name: Ticket N° 8055bfeb-ccee-447d-8070-b84bb69c718b
                      - id: 4481509
                        name: Ticket N° e8724b6c-8d56-4ae7-9076-f5b51b265837
                      - id: 4481510
                        name: Ticket N° 44051c4c-ecd9-45f4-82e1-a1dfa7c19c52
                    - id: 94995
                      name: CASHPAD894
                      date: '2022-09-21T00:00:00Z'
                      tickets:
                      - id: 4472527
                        name: Ticket N° a4c02161-36e5-4d6d-a1da-60b20ea1cd90
                      - id: 4472528
                        name: Ticket N° 4c1c982c-c4f5-4c6d-bea0-3bfeb3af5643
                      - id: 4472529
                        name: Ticket N° 881f3839-e613-4b41-a2c7-9174ba83671b
                      - id: 4472530
                        name: Ticket N° 1faa8207-2e41-4aa6-8270-3157317607dc
                      - id: 4472531
                        name: Ticket N° eaaf39d9-4b61-49b2-96b0-88c790be949b
                      - id: 4472532
                        name: Ticket N° 287ed322-8a4e-4faa-8997-89107a514a6c
                      - id: 4472533
                        name: Ticket N° f6afefc5-b3a0-4d6c-b594-d529d32bb261
                      - id: 4472534
                        name: Ticket N° 0cd32183-2d14-44e2-b08c-d6b881e591bd
                      - id: 4472535
                        name: Ticket N° 433e5718-787d-46cb-ae68-9b26c4925671
                      - id: 4472536
                        name: Ticket N° 07d1dd1f-dcc9-4c02-a33f-68a1a5c8d7c1
                      - id: 4472537
                        name: Ticket N° 0ec3aafd-9410-4d55-b04c-9d2f24befe92
                      - id: 4472538
                        name: Ticket N° 852bf4d2-74d0-4e58-91d7-40d24541fa34
                      - id: 4472539
                        name: Ticket N° fddf9637-8008-4761-bebd-30e4e964e91e
                      - id: 4472540
                        name: Ticket N° e884ad1e-6153-4d7a-afe4-67b85fcb05c7
                      - id: 4472541
                        name: Ticket N° 56da7e0c-147d-4d16-816a-2076cc5d7d75
                      - id: 4472542
                        name: Ticket N° fe84afee-a369-4e4c-80f5-f1684c0be123
                      - id: 4472543
                        name: Ticket N° 3958a7ad-341a-47a2-a41e-f806cdcd84cc
                      - id: 4472544
                        name: Ticket N° 87b3b80b-dbec-475a-82c7-e14098bd9a41
                      - id: 4472545
                        name: Ticket N° 678a6db2-f7f0-4786-9ca5-1207e527cb0a
                      - id: 4472546
                        name: Ticket N° d3f643de-c1f9-4460-925d-0bb3cdb20c21
                      - id: 4472547
                        name: Ticket N° 06b3de0b-bed0-4781-9b56-53ce92fc9118
                      - id: 4472548
                        name: Ticket N° 24e659bb-d11a-4444-b260-d7ca9c19d2f2
                      - id: 4472549
                        name: Ticket N° 2ad3732a-d3b5-496a-903b-9e492bc57b0d
                      - id: 4472550
                        name: Ticket N° 9ca75de9-33f7-43b6-8f23-84e7fc8b95f9
                      - id: 4472551
                        name: Ticket N° 224f7cce-cb49-49bc-a784-11472ac2e719
                      - id: 4472552
                        name: Ticket N° 2f265cb5-0875-4555-b897-ad4fa4d837f8
                      - id: 4472553
                        name: Ticket N° baeb21e2-50bb-43e3-b272-ecd7b7578b15
                    - id: 94819
                      name: CASHPAD893
                      date: '2022-09-20T00:00:00Z'
                      tickets:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4465074
                        name: Ticket N° 1296d4c5-3ea7-46c1-a66e-3a8d5e67018e
                      - id: 4465075
                        name: Ticket N° 9183df19-224e-4742-8ca0-14e326d25b99
                      - id: 4465076
                        name: Ticket N° 577a162a-4386-4f95-b04b-3f15bb47507b
                      - id: 4465077
                        name: Ticket N° af433fb8-669d-4ca1-aeda-26beaccffd52
                      - id: 4465078
                        name: Ticket N° 1f82316c-5782-406a-848b-4e6a07df960c
                      - id: 4465079
                        name: Ticket N° 8415438c-e8a4-4f73-8045-e35522287c63
                      - id: 4465080
                        name: Ticket N° 602d1fc2-316c-4bcc-aebc-5a5dbdc26d92
                      - id: 4465081
                        name: Ticket N° f9665feb-5214-44af-ba55-e59a40877571
                      - id: 4465082
                        name: Ticket N° e4c3b0ab-e93a-473d-a302-44e665f593f7
                      - id: 4465083
                        name: Ticket N° 15daa2d1-4d50-4c91-b9ea-2b630f8c3171
                      - id: 4465084
                        name: Ticket N° 47293d40-bdd9-4225-8fb6-af5e21342a68
                      - id: 4465085
                        name: Ticket N° ace5b039-170f-4ca0-a873-2ca8981a9e73
                      - id: 4465086
                        name: Ticket N° 1069f0d9-9dbb-498f-9d6f-25ff8b382e9b
                      - id: 4465087
                        name: Ticket N° c73efc56-8859-4a78-a243-ee740370669a
                      - id: 4465088
                        name: Ticket N° 7a7da5d0-bb39-4e76-b133-084ef520469c
                      - id: 4465089
                        name: Ticket N° 399ed4d2-dbf6-47d9-ad26-91094303d069
                      - id: 4465090
                        name: Ticket N° 045839a2-455d-45bb-931a-b44fc2577db4
                      - id: 4465091
                        name: Ticket N° 5141103c-b053-471d-af7e-f6143a7899b8
                      - id: 4465092
                        name: Ticket N° a10fc1e3-666c-4526-a38a-3d56bc9f7e66
                      - id: 4465093
                        name: Ticket N° ad73bc61-4d1a-4b3a-8ac4-bcc977fa6977
                      - id: 4465094
                        name: Ticket N° 50ed744c-0b03-4d1a-bd63-838e7d603f63
                      - id: 4465095
                        name: Ticket N° edb72192-5ca8-4b54-8c0c-d1e8e0576ba4
                      - id: 4465096
                        name: Ticket N° 3faa5722-0d36-42e5-be92-e6d6708a2577
                    - id: 94623
                      name: CASHPAD892
                      date: '2022-09-19T00:00:00Z'
                      tickets:
                      - id: 4458611
                        name: Ticket N° 295e0b6b-8ac8-42db-a764-49ad54630a72
                      - id: 4458612
                        name: Ticket N° 23c80e8b-0e5a-4fa1-b7bf-41658ec4b05b
                      - id: 4458613
                        name: Ticket N° 3df0d7c7-db29-4b68-b21b-ec543c9ec05b
                      - id: 4458614
                        name: Ticket N° 351a1c84-1054-4c4a-a380-cb7225236ca2
                      - id: 4458615
                        name: Ticket N° 2568c880-d298-41ab-898f-c9a52bb57255
                      - id: 4458616
                        name: Ticket N° c11f7ce3-a355-4b68-8865-7e94c063a39d
                      - id: 4458617
                        name: Ticket N° 2ebb8c4e-d9af-4f38-ab45-1c11b0541964
                      - id: 4458618
                        name: Ticket N° 3f7543f8-fb92-4451-9117-6802baad1be9
                      - id: 4458619
                        name: Ticket N° 2e89e58e-72e2-447a-8204-01ce9ab90d57
                      - id: 4458620
                        name: Ticket N° 26fcdeb0-df25-4bcd-8a85-c621bf9e28fc
                      - id: 4458621
                        name: Ticket N° 0d9c2e3e-099d-47bf-aebc-a310cfdfdb17
~'), q'~                      - id: 4465074
                        name: Ticket N° 1296d4c5-3ea7-46c1-a66e-3a8d5e67018e
                      - id: 4465075
                        name: Ticket N° 9183df19-224e-4742-8ca0-14e326d25b99
                      - id: 4465076
                        name: Ticket N° 577a162a-4386-4f95-b04b-3f15bb47507b
                      - id: 4465077
                        name: Ticket N° af433fb8-669d-4ca1-aeda-26beaccffd52
                      - id: 4465078
                        name: Ticket N° 1f82316c-5782-406a-848b-4e6a07df960c
                      - id: 4465079
                        name: Ticket N° 8415438c-e8a4-4f73-8045-e35522287c63
                      - id: 4465080
                        name: Ticket N° 602d1fc2-316c-4bcc-aebc-5a5dbdc26d92
                      - id: 4465081
                        name: Ticket N° f9665feb-5214-44af-ba55-e59a40877571
                      - id: 4465082
                        name: Ticket N° e4c3b0ab-e93a-473d-a302-44e665f593f7
                      - id: 4465083
                        name: Ticket N° 15daa2d1-4d50-4c91-b9ea-2b630f8c3171
                      - id: 4465084
                        name: Ticket N° 47293d40-bdd9-4225-8fb6-af5e21342a68
                      - id: 4465085
                        name: Ticket N° ace5b039-170f-4ca0-a873-2ca8981a9e73
                      - id: 4465086
                        name: Ticket N° 1069f0d9-9dbb-498f-9d6f-25ff8b382e9b
                      - id: 4465087
                        name: Ticket N° c73efc56-8859-4a78-a243-ee740370669a
                      - id: 4465088
                        name: Ticket N° 7a7da5d0-bb39-4e76-b133-084ef520469c
                      - id: 4465089
                        name: Ticket N° 399ed4d2-dbf6-47d9-ad26-91094303d069
                      - id: 4465090
                        name: Ticket N° 045839a2-455d-45bb-931a-b44fc2577db4
                      - id: 4465091
                        name: Ticket N° 5141103c-b053-471d-af7e-f6143a7899b8
                      - id: 4465092
                        name: Ticket N° a10fc1e3-666c-4526-a38a-3d56bc9f7e66
                      - id: 4465093
                        name: Ticket N° ad73bc61-4d1a-4b3a-8ac4-bcc977fa6977
                      - id: 4465094
                        name: Ticket N° 50ed744c-0b03-4d1a-bd63-838e7d603f63
                      - id: 4465095
                        name: Ticket N° edb72192-5ca8-4b54-8c0c-d1e8e0576ba4
                      - id: 4465096
                        name: Ticket N° 3faa5722-0d36-42e5-be92-e6d6708a2577
                    - id: 94623
                      name: CASHPAD892
                      date: '2022-09-19T00:00:00Z'
                      tickets:
                      - id: 4458611
                        name: Ticket N° 295e0b6b-8ac8-42db-a764-49ad54630a72
                      - id: 4458612
                        name: Ticket N° 23c80e8b-0e5a-4fa1-b7bf-41658ec4b05b
                      - id: 4458613
                        name: Ticket N° 3df0d7c7-db29-4b68-b21b-ec543c9ec05b
                      - id: 4458614
                        name: Ticket N° 351a1c84-1054-4c4a-a380-cb7225236ca2
                      - id: 4458615
                        name: Ticket N° 2568c880-d298-41ab-898f-c9a52bb57255
                      - id: 4458616
                        name: Ticket N° c11f7ce3-a355-4b68-8865-7e94c063a39d
                      - id: 4458617
                        name: Ticket N° 2ebb8c4e-d9af-4f38-ab45-1c11b0541964
                      - id: 4458618
                        name: Ticket N° 3f7543f8-fb92-4451-9117-6802baad1be9
                      - id: 4458619
                        name: Ticket N° 2e89e58e-72e2-447a-8204-01ce9ab90d57
                      - id: 4458620
                        name: Ticket N° 26fcdeb0-df25-4bcd-8a85-c621bf9e28fc
                      - id: 4458621
                        name: Ticket N° 0d9c2e3e-099d-47bf-aebc-a310cfdfdb17
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4458622
                        name: Ticket N° 4aad5812-a8e4-4ed5-8838-d948656b9513
                      - id: 4458623
                        name: Ticket N° a726ebcf-4fa4-415d-8983-ba7142988741
                      - id: 4458624
                        name: Ticket N° b16cabd8-3c54-4696-821f-eb9d7de59443
                      - id: 4458625
                        name: Ticket N° 53ac556e-59d5-4110-abe8-9d3b6e7cd5cd
                      - id: 4458626
                        name: Ticket N° 47709010-6a4f-499d-9d1e-2e35c379fe94
                      - id: 4458627
                        name: Ticket N° 235cc2ee-c305-473b-bcf9-a95f2ff0d25d
                      - id: 4458628
                        name: Ticket N° ecd47fe2-a892-44ad-a537-40135f3b8d8f
                      - id: 4458629
                        name: Ticket N° 7c8abe89-ff45-4508-b179-5d5d4e36f1fe
                      - id: 4458630
                        name: Ticket N° 3568eb08-f5b2-4d68-a0b5-aac8956321db
                      - id: 4458631
                        name: Ticket N° 70de7fd4-1b77-4c8b-b580-ff4a7a4a9b13
                      - id: 4458632
                        name: Ticket N° 48546978-2d80-47e9-b126-6e0b48b5f36e
                      - id: 4458633
                        name: Ticket N° 6cb44f76-afe0-4c63-a899-337a83be43cb
                      - id: 4458634
                        name: Ticket N° d0ade923-d195-4ca1-a510-8ef33fe4353b
                      - id: 4458635
                        name: Ticket N° 01578da3-54a9-433d-93dc-30a0e38589b9
                      - id: 4458636
                        name: Ticket N° da9294c0-d77a-4f37-bd04-f557eb7e32be
                      - id: 4458637
                        name: Ticket N° ad67d248-38aa-42b8-90b5-0592923baabf
                      - id: 4458638
                        name: Ticket N° b0a8c91b-311b-4f62-9383-deba43ecd12d
                      - id: 4458639
                        name: Ticket N° 543634cf-3abf-4a60-a8e2-848d7cdded7f
                      - id: 4458640
                        name: Ticket N° 1dc36489-febd-4735-ae5f-79fd282e3bff
                      - id: 4458641
                        name: Ticket N° 95440652-3d24-47ea-9c90-74bbd76d00cd
                      - id: 4458642
                        name: Ticket N° 9e40078b-d956-4b9b-9007-ebd6cb816a62
                      - id: 4458643
                        name: Ticket N° 0671fd9e-b29b-4a2d-b095-dffd5a95cc92
                      - id: 4458644
                        name: Ticket N° f2f5aa99-42bd-4aba-9479-53c1c8e7a212
                      - id: 4458645
                        name: Ticket N° 72a40089-8ea2-42fe-a765-ddc06d8036ec
                    - id: 94465
                      name: CASHPAD891
                      date: '2022-09-18T00:00:00Z'
                      tickets:
                      - id: 4451758
                        name: Ticket N° db0c77cf-0201-4e10-9083-4f37050ee9ca
                      - id: 4451759
                        name: Ticket N° 9ec10979-5a61-4b8d-950c-4d1f2612c56f
                      - id: 4451760
                        name: Ticket N° 4b692c74-c0a5-4c6a-8800-6c661073952b
                      - id: 4451761
                        name: Ticket N° ee0f3dd8-6e22-4785-aa03-984d0f058aeb
                      - id: 4451762
                        name: Ticket N° 04c4e507-c33e-4a4a-98c1-32b403bb89ec
                      - id: 4451763
                        name: Ticket N° b078f382-1261-41b9-aadf-260e0c27cf87
                      - id: 4451764
                        name: Ticket N° 51bcbeeb-0c8f-463e-b8f8-3d64c9e68e11
                      - id: 4451765
                        name: Ticket N° 5cf12c93-8395-4173-8c4b-a95a74fbef13
                      - id: 4451766
                        name: Ticket N° cb864e41-8609-4c3f-84c9-dd56da791936
                      - id: 4451767
                        name: Ticket N° 8e6a9ab5-0ae5-41c6-ba67-a35b4fcaac4a
~'), q'~                      - id: 4458622
                        name: Ticket N° 4aad5812-a8e4-4ed5-8838-d948656b9513
                      - id: 4458623
                        name: Ticket N° a726ebcf-4fa4-415d-8983-ba7142988741
                      - id: 4458624
                        name: Ticket N° b16cabd8-3c54-4696-821f-eb9d7de59443
                      - id: 4458625
                        name: Ticket N° 53ac556e-59d5-4110-abe8-9d3b6e7cd5cd
                      - id: 4458626
                        name: Ticket N° 47709010-6a4f-499d-9d1e-2e35c379fe94
                      - id: 4458627
                        name: Ticket N° 235cc2ee-c305-473b-bcf9-a95f2ff0d25d
                      - id: 4458628
                        name: Ticket N° ecd47fe2-a892-44ad-a537-40135f3b8d8f
                      - id: 4458629
                        name: Ticket N° 7c8abe89-ff45-4508-b179-5d5d4e36f1fe
                      - id: 4458630
                        name: Ticket N° 3568eb08-f5b2-4d68-a0b5-aac8956321db
                      - id: 4458631
                        name: Ticket N° 70de7fd4-1b77-4c8b-b580-ff4a7a4a9b13
                      - id: 4458632
                        name: Ticket N° 48546978-2d80-47e9-b126-6e0b48b5f36e
                      - id: 4458633
                        name: Ticket N° 6cb44f76-afe0-4c63-a899-337a83be43cb
                      - id: 4458634
                        name: Ticket N° d0ade923-d195-4ca1-a510-8ef33fe4353b
                      - id: 4458635
                        name: Ticket N° 01578da3-54a9-433d-93dc-30a0e38589b9
                      - id: 4458636
                        name: Ticket N° da9294c0-d77a-4f37-bd04-f557eb7e32be
                      - id: 4458637
                        name: Ticket N° ad67d248-38aa-42b8-90b5-0592923baabf
                      - id: 4458638
                        name: Ticket N° b0a8c91b-311b-4f62-9383-deba43ecd12d
                      - id: 4458639
                        name: Ticket N° 543634cf-3abf-4a60-a8e2-848d7cdded7f
                      - id: 4458640
                        name: Ticket N° 1dc36489-febd-4735-ae5f-79fd282e3bff
                      - id: 4458641
                        name: Ticket N° 95440652-3d24-47ea-9c90-74bbd76d00cd
                      - id: 4458642
                        name: Ticket N° 9e40078b-d956-4b9b-9007-ebd6cb816a62
                      - id: 4458643
                        name: Ticket N° 0671fd9e-b29b-4a2d-b095-dffd5a95cc92
                      - id: 4458644
                        name: Ticket N° f2f5aa99-42bd-4aba-9479-53c1c8e7a212
                      - id: 4458645
                        name: Ticket N° 72a40089-8ea2-42fe-a765-ddc06d8036ec
                    - id: 94465
                      name: CASHPAD891
                      date: '2022-09-18T00:00:00Z'
                      tickets:
                      - id: 4451758
                        name: Ticket N° db0c77cf-0201-4e10-9083-4f37050ee9ca
                      - id: 4451759
                        name: Ticket N° 9ec10979-5a61-4b8d-950c-4d1f2612c56f
                      - id: 4451760
                        name: Ticket N° 4b692c74-c0a5-4c6a-8800-6c661073952b
                      - id: 4451761
                        name: Ticket N° ee0f3dd8-6e22-4785-aa03-984d0f058aeb
                      - id: 4451762
                        name: Ticket N° 04c4e507-c33e-4a4a-98c1-32b403bb89ec
                      - id: 4451763
                        name: Ticket N° b078f382-1261-41b9-aadf-260e0c27cf87
                      - id: 4451764
                        name: Ticket N° 51bcbeeb-0c8f-463e-b8f8-3d64c9e68e11
                      - id: 4451765
                        name: Ticket N° 5cf12c93-8395-4173-8c4b-a95a74fbef13
                      - id: 4451766
                        name: Ticket N° cb864e41-8609-4c3f-84c9-dd56da791936
                      - id: 4451767
                        name: Ticket N° 8e6a9ab5-0ae5-41c6-ba67-a35b4fcaac4a
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4451768
                        name: Ticket N° 7618fc4a-911d-4cea-afb2-a1241a768f65
                      - id: 4451769
                        name: Ticket N° 8f4bd823-e8e0-4851-a307-73b59494610b
                      - id: 4451770
                        name: Ticket N° 44de08e5-9626-436f-ba38-4d68a286dbf3
                      - id: 4451771
                        name: Ticket N° b212dc3c-de37-4619-8361-f5ad8fb1713b
                      - id: 4451772
                        name: Ticket N° a9c68e19-8169-48ce-8e15-ba1047fa7fcf
                      - id: 4451773
                        name: Ticket N° 3c1ef818-b3e1-4cfc-9b23-1641fdd6613e
                      - id: 4451774
                        name: Ticket N° 71b55a36-60c2-41e5-abd1-f881e5198e53
                      - id: 4451775
                        name: Ticket N° 6f63d354-475f-4582-ace9-33edc09f1b69
                      - id: 4451776
                        name: Ticket N° 7f92f385-4f39-402d-afcc-45c9228bc0bd
                      - id: 4451777
                        name: Ticket N° d18c237f-852b-4509-9634-896b570b1ce0
                      - id: 4451778
                        name: Ticket N° 82ece9cb-4242-4716-bef3-c55b91dbee50
                      - id: 4451779
                        name: Ticket N° 318ae8dc-6aa1-4cdd-84e0-1d21896bb86c
                      - id: 4451780
                        name: Ticket N° 10c40a19-b635-4f2d-b029-098d3e27d7ef
                      - id: 4451781
                        name: Ticket N° 04df62d5-b941-446a-b380-d8f575436b58
                      - id: 4451782
                        name: Ticket N° 9526e95a-eac7-4477-b73d-e6b9e744b285
                      - id: 4451783
                        name: Ticket N° 0651317c-de76-4917-8210-a89a97fb1284
                      - id: 4451784
                        name: Ticket N° 7eacc06c-4ba2-43a6-980d-e37db9234dfe
                      - id: 4451785
                        name: Ticket N° 7ecb1c14-331f-4d24-8d8d-46e2d85f089e
                      - id: 4451786
                        name: Ticket N° bcf5b7a2-47ce-4c3f-a8af-c0fb8d04c961
                      - id: 4451787
                        name: Ticket N° e25c7249-fbb3-4210-9514-8b274a7878c3
                      - id: 4451788
                        name: Ticket N° fd190c4f-6dd1-490a-8263-6f9dd4ea9d8d
                      - id: 4451789
                        name: Ticket N° 0741065d-30b7-40c7-a6ff-680d8c16e3a0
                    - id: 94339
                      name: CASHPAD890
                      date: '2022-09-17T00:00:00Z'
                      tickets:
                      - id: 4441239
                        name: Ticket N° e9b4193a-87f8-4cc4-9253-64b2d67f7f6b
                      - id: 4441245
                        name: Ticket N° 4fe5c542-e10b-4000-bbe6-8c293c741ec0
                      - id: 4441247
                        name: Ticket N° f588e42b-1888-4f39-bd24-e89d20a1e36c
                      - id: 4441249
                        name: Ticket N° bcca49ce-882b-4725-a841-60a6713168b6
                      - id: 4441252
                        name: Ticket N° 68d0c13b-2b56-459c-9c6d-cd3c5c7814d1
                      - id: 4441254
                        name: Ticket N° 7626592e-21ff-4431-bc8a-ddf88094c1c1
                      - id: 4441256
                        name: Ticket N° bbc54947-5cd3-419f-a5b9-ce0f84c0b848
                      - id: 4441259
                        name: Ticket N° 22146bdb-826c-4abd-8a32-1487ea8bfad9
                      - id: 4441261
                        name: Ticket N° 8f584717-f020-4d9f-a0c3-d1535807825e
                      - id: 4441262
                        name: Ticket N° 3d19db61-db99-43c9-a18a-372d527d12ff
                      - id: 4441263
                        name: Ticket N° 52720e41-e8b5-4bab-a6ca-b577aa381657
                      - id: 4441264
                        name: Ticket N° d04b0e7d-155e-4db9-b98f-249c670e9afc
~'), q'~                      - id: 4451768
                        name: Ticket N° 7618fc4a-911d-4cea-afb2-a1241a768f65
                      - id: 4451769
                        name: Ticket N° 8f4bd823-e8e0-4851-a307-73b59494610b
                      - id: 4451770
                        name: Ticket N° 44de08e5-9626-436f-ba38-4d68a286dbf3
                      - id: 4451771
                        name: Ticket N° b212dc3c-de37-4619-8361-f5ad8fb1713b
                      - id: 4451772
                        name: Ticket N° a9c68e19-8169-48ce-8e15-ba1047fa7fcf
                      - id: 4451773
                        name: Ticket N° 3c1ef818-b3e1-4cfc-9b23-1641fdd6613e
                      - id: 4451774
                        name: Ticket N° 71b55a36-60c2-41e5-abd1-f881e5198e53
                      - id: 4451775
                        name: Ticket N° 6f63d354-475f-4582-ace9-33edc09f1b69
                      - id: 4451776
                        name: Ticket N° 7f92f385-4f39-402d-afcc-45c9228bc0bd
                      - id: 4451777
                        name: Ticket N° d18c237f-852b-4509-9634-896b570b1ce0
                      - id: 4451778
                        name: Ticket N° 82ece9cb-4242-4716-bef3-c55b91dbee50
                      - id: 4451779
                        name: Ticket N° 318ae8dc-6aa1-4cdd-84e0-1d21896bb86c
                      - id: 4451780
                        name: Ticket N° 10c40a19-b635-4f2d-b029-098d3e27d7ef
                      - id: 4451781
                        name: Ticket N° 04df62d5-b941-446a-b380-d8f575436b58
                      - id: 4451782
                        name: Ticket N° 9526e95a-eac7-4477-b73d-e6b9e744b285
                      - id: 4451783
                        name: Ticket N° 0651317c-de76-4917-8210-a89a97fb1284
                      - id: 4451784
                        name: Ticket N° 7eacc06c-4ba2-43a6-980d-e37db9234dfe
                      - id: 4451785
                        name: Ticket N° 7ecb1c14-331f-4d24-8d8d-46e2d85f089e
                      - id: 4451786
                        name: Ticket N° bcf5b7a2-47ce-4c3f-a8af-c0fb8d04c961
                      - id: 4451787
                        name: Ticket N° e25c7249-fbb3-4210-9514-8b274a7878c3
                      - id: 4451788
                        name: Ticket N° fd190c4f-6dd1-490a-8263-6f9dd4ea9d8d
                      - id: 4451789
                        name: Ticket N° 0741065d-30b7-40c7-a6ff-680d8c16e3a0
                    - id: 94339
                      name: CASHPAD890
                      date: '2022-09-17T00:00:00Z'
                      tickets:
                      - id: 4441239
                        name: Ticket N° e9b4193a-87f8-4cc4-9253-64b2d67f7f6b
                      - id: 4441245
                        name: Ticket N° 4fe5c542-e10b-4000-bbe6-8c293c741ec0
                      - id: 4441247
                        name: Ticket N° f588e42b-1888-4f39-bd24-e89d20a1e36c
                      - id: 4441249
                        name: Ticket N° bcca49ce-882b-4725-a841-60a6713168b6
                      - id: 4441252
                        name: Ticket N° 68d0c13b-2b56-459c-9c6d-cd3c5c7814d1
                      - id: 4441254
                        name: Ticket N° 7626592e-21ff-4431-bc8a-ddf88094c1c1
                      - id: 4441256
                        name: Ticket N° bbc54947-5cd3-419f-a5b9-ce0f84c0b848
                      - id: 4441259
                        name: Ticket N° 22146bdb-826c-4abd-8a32-1487ea8bfad9
                      - id: 4441261
                        name: Ticket N° 8f584717-f020-4d9f-a0c3-d1535807825e
                      - id: 4441262
                        name: Ticket N° 3d19db61-db99-43c9-a18a-372d527d12ff
                      - id: 4441263
                        name: Ticket N° 52720e41-e8b5-4bab-a6ca-b577aa381657
                      - id: 4441264
                        name: Ticket N° d04b0e7d-155e-4db9-b98f-249c670e9afc
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4441265
                        name: Ticket N° 403f73d2-9b5e-49d9-b8c5-6b0013ff95a3
                      - id: 4441266
                        name: Ticket N° d39fe617-5857-47a8-98f3-3e1c30b224b8
                      - id: 4441267
                        name: Ticket N° cc5730cd-d3f5-4a64-8a40-9fcba6dd90d9
                      - id: 4441268
                        name: Ticket N° 32a81ebc-1cb1-4f48-adc1-d5e05da30408
                      - id: 4441269
                        name: Ticket N° c2d660db-d7ba-4792-b09e-080459edfab1
                      - id: 4441270
                        name: Ticket N° 7b931df2-a451-450d-9153-b3f4345addf4
                      - id: 4441271
                        name: Ticket N° eb91b17d-c0c5-4843-9a32-522060b97d0c
                      - id: 4441272
                        name: Ticket N° 643280f4-bad1-4105-a59c-fdb346048e59
                      - id: 4441273
                        name: Ticket N° c8583c27-c096-4ec2-b980-ae86c1fc96d3
                      - id: 4441274
                        name: Ticket N° 93ebfef5-4487-4d7b-83ad-dfb90469618b
                      - id: 4441275
                        name: Ticket N° 78ba79a1-3c6b-45d0-b80f-ff00e3d66f1c
                      - id: 4441276
                        name: Ticket N° 9b16d61d-3782-4408-ac03-cbd9146d5003
                      - id: 4441277
                        name: Ticket N° 0afa6fa8-2400-44b5-b4a3-16860fc2dc5c
                      - id: 4441278
                        name: Ticket N° 3986efb0-ec54-42d4-8417-aadcecbcfb13
                      - id: 4441279
                        name: Ticket N° 48f849e4-baa6-4930-950a-2853605e27a1
                      - id: 4441280
                        name: Ticket N° 5b42ec34-e718-41cf-bf2d-f5b4ba5e7a6d
                      - id: 4441281
                        name: Ticket N° 6cebd4ce-94aa-4b16-91e3-ca0dbe7edcb5
                      - id: 4441282
                        name: Ticket N° 32da3319-5988-4e93-ab30-4f2326c88810
                      - id: 4441283
                        name: Ticket N° 542bcae8-b2c6-4fd9-acdb-e5ccfc662b2b
                      - id: 4441284
                        name: Ticket N° f56eed5e-e6a2-4db2-8e09-3767fbd19ef0
                      - id: 4441285
                        name: Ticket N° 7afaed87-5076-431e-9df9-ebeec3458936
                      - id: 4441286
                        name: Ticket N° a4c0cf55-cddc-48fd-9703-7f3b79905d70
                      - id: 4441287
                        name: Ticket N° 2f194850-2d73-4087-9dc4-b4ff5c857fb1
                    - id: 94198
                      name: CASHPAD889
                      date: '2022-09-16T00:00:00Z'
                      tickets:
                      - id: 4431738
                        name: Ticket N° 5ec7b950-7b62-46bd-9bae-347b5cdd4765
                      - id: 4431739
                        name: Ticket N° c5b69818-c6c4-4f76-b528-e3909139fa50
                      - id: 4431740
                        name: Ticket N° 11cf74c1-37d1-4aab-bdcd-cc4180827339
                      - id: 4431741
                        name: Ticket N° 74395b62-9465-4522-b03d-a373e6f6ccd8
                      - id: 4431742
                        name: Ticket N° 1b827670-6719-4c74-a272-728d31f38830
                      - id: 4431743
                        name: Ticket N° 8596592a-b37d-461e-9fa6-3c464cc09e4d
                      - id: 4431744
                        name: Ticket N° 5997f084-1217-4eda-982e-dbb92ab10074
                      - id: 4431745
                        name: Ticket N° 6c182afd-2928-4d5b-af9f-9960ba58fdb7
                      - id: 4431746
                        name: Ticket N° 66bae4b7-e4c1-48df-90db-8c4514919d3e
                      - id: 4431747
                        name: Ticket N° c780b5fd-659b-4411-ba5b-2b0ddac9644e
                      - id: 4431748
                        name: Ticket N° 68305526-a5f6-4c21-ba51-74ae9ed90863
~'), q'~                      - id: 4441265
                        name: Ticket N° 403f73d2-9b5e-49d9-b8c5-6b0013ff95a3
                      - id: 4441266
                        name: Ticket N° d39fe617-5857-47a8-98f3-3e1c30b224b8
                      - id: 4441267
                        name: Ticket N° cc5730cd-d3f5-4a64-8a40-9fcba6dd90d9
                      - id: 4441268
                        name: Ticket N° 32a81ebc-1cb1-4f48-adc1-d5e05da30408
                      - id: 4441269
                        name: Ticket N° c2d660db-d7ba-4792-b09e-080459edfab1
                      - id: 4441270
                        name: Ticket N° 7b931df2-a451-450d-9153-b3f4345addf4
                      - id: 4441271
                        name: Ticket N° eb91b17d-c0c5-4843-9a32-522060b97d0c
                      - id: 4441272
                        name: Ticket N° 643280f4-bad1-4105-a59c-fdb346048e59
                      - id: 4441273
                        name: Ticket N° c8583c27-c096-4ec2-b980-ae86c1fc96d3
                      - id: 4441274
                        name: Ticket N° 93ebfef5-4487-4d7b-83ad-dfb90469618b
                      - id: 4441275
                        name: Ticket N° 78ba79a1-3c6b-45d0-b80f-ff00e3d66f1c
                      - id: 4441276
                        name: Ticket N° 9b16d61d-3782-4408-ac03-cbd9146d5003
                      - id: 4441277
                        name: Ticket N° 0afa6fa8-2400-44b5-b4a3-16860fc2dc5c
                      - id: 4441278
                        name: Ticket N° 3986efb0-ec54-42d4-8417-aadcecbcfb13
                      - id: 4441279
                        name: Ticket N° 48f849e4-baa6-4930-950a-2853605e27a1
                      - id: 4441280
                        name: Ticket N° 5b42ec34-e718-41cf-bf2d-f5b4ba5e7a6d
                      - id: 4441281
                        name: Ticket N° 6cebd4ce-94aa-4b16-91e3-ca0dbe7edcb5
                      - id: 4441282
                        name: Ticket N° 32da3319-5988-4e93-ab30-4f2326c88810
                      - id: 4441283
                        name: Ticket N° 542bcae8-b2c6-4fd9-acdb-e5ccfc662b2b
                      - id: 4441284
                        name: Ticket N° f56eed5e-e6a2-4db2-8e09-3767fbd19ef0
                      - id: 4441285
                        name: Ticket N° 7afaed87-5076-431e-9df9-ebeec3458936
                      - id: 4441286
                        name: Ticket N° a4c0cf55-cddc-48fd-9703-7f3b79905d70
                      - id: 4441287
                        name: Ticket N° 2f194850-2d73-4087-9dc4-b4ff5c857fb1
                    - id: 94198
                      name: CASHPAD889
                      date: '2022-09-16T00:00:00Z'
                      tickets:
                      - id: 4431738
                        name: Ticket N° 5ec7b950-7b62-46bd-9bae-347b5cdd4765
                      - id: 4431739
                        name: Ticket N° c5b69818-c6c4-4f76-b528-e3909139fa50
                      - id: 4431740
                        name: Ticket N° 11cf74c1-37d1-4aab-bdcd-cc4180827339
                      - id: 4431741
                        name: Ticket N° 74395b62-9465-4522-b03d-a373e6f6ccd8
                      - id: 4431742
                        name: Ticket N° 1b827670-6719-4c74-a272-728d31f38830
                      - id: 4431743
                        name: Ticket N° 8596592a-b37d-461e-9fa6-3c464cc09e4d
                      - id: 4431744
                        name: Ticket N° 5997f084-1217-4eda-982e-dbb92ab10074
                      - id: 4431745
                        name: Ticket N° 6c182afd-2928-4d5b-af9f-9960ba58fdb7
                      - id: 4431746
                        name: Ticket N° 66bae4b7-e4c1-48df-90db-8c4514919d3e
                      - id: 4431747
                        name: Ticket N° c780b5fd-659b-4411-ba5b-2b0ddac9644e
                      - id: 4431748
                        name: Ticket N° 68305526-a5f6-4c21-ba51-74ae9ed90863
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - id: 4431749
                        name: Ticket N° b9d6190f-4484-4222-a327-0fead2ae887a
                      - id: 4431750
                        name: Ticket N° e2553eb4-0f30-40a7-8f60-0e62fe0e9d9b
                      - id: 4431751
                        name: Ticket N° cd27e98e-79ae-4b6d-bb31-1cb879e1045e
                      - id: 4431752
                        name: Ticket N° f543d4b9-303f-448f-8d0d-9730e7cc1dc7
                      - id: 4431753
                        name: Ticket N° 4f212e28-bb5c-4269-8307-83c2d16c83a6
                      - id: 4431754
                        name: Ticket N° 31ed6ab6-4877-42cd-88b1-122759348f15
                      - id: 4431755
                        name: Ticket N° f163b765-1b0d-463b-814c-0953bcb88c69
                      - id: 4431756
                        name: Ticket N° e2eed1fa-1152-42f0-8df9-900fdc695dfc
                      - id: 4431757
                        name: Ticket N° 17cf443d-1ebb-4f82-90c2-4414bd14dd7f
                      - id: 4431758
                        name: Ticket N° 1b1f8d53-6634-4416-a764-f0f121704f10
                      - id: 4431759
                        name: Ticket N° 9d6fa641-789c-4642-abbb-cdf5248e33cb
                      - id: 4431760
                        name: Ticket N° bea9aecd-5765-4900-b9c5-2fabb66d0cbb
                      - id: 4431761
                        name: Ticket N° 2a8b9673-89f1-4d1c-8b48-2bb795b5b733
                      - id: 4431762
                        name: Ticket N° aa24c5c4-2e8b-4bfc-aa3b-f8b858394911
                      - id: 4431763
                        name: Ticket N° 154f1519-42f0-4310-b451-16da08551bac
                      - id: 4431764
                        name: Ticket N° b6262e66-1213-474b-bc31-78d135a5a352
                      - id: 4431765
                        name: Ticket N° 14ddb045-3354-43db-9952-4f7831e38455
                      - id: 4431766
                        name: Ticket N° e3fafdbb-9746-4f48-a2ac-14942d91063e
                      - id: 4431767
                        name: Ticket N° 0a9b56a2-5866-4e64-b5be-045d0003adfd
                      - id: 4431768
                        name: Ticket N° 3a9021d4-57c9-4633-8bc4-e5f838f377d6
                      - id: 4431769
                        name: Ticket N° 83e638b9-a1bd-419f-ad3f-69dcc7f8f182
                      - id: 4431770
                        name: Ticket N° 14e076f4-884e-46f3-9a81-51d31408984d
                      - id: 4431771
                        name: Ticket N° c4c2cd0e-79ff-49c4-a78e-3d6079444e2b
                      - id: 4431772
                        name: Ticket N° 80d6fea2-ae1f-4337-bc7f-ac0dbb475d6b
                      - id: 4431773
                        name: Ticket N° e616076d-a4e3-4cb5-844d-c11a6dd829d5
                      - id: 4431774
                        name: Ticket N° 3f493414-fa31-48f2-b0a4-967c4298f1f9
                      - id: 4431775
                        name: Ticket N° 0799335f-c1a0-4486-b06e-d61a23aeb8bd
                      - id: 4431776
                        name: Ticket N° f706d66b-e93c-4a97-82dc-22b6dd14bf83
                      - id: 4431777
                        name: Ticket N° cfc7f0fe-3f00-4fe5-a535-439909614906
                    page: 0
                    elements: 10
              examples:
                Closures:
                  value:
                    content:
                    - id: 95581
                      name: CAISSE
                      date: '2022-09-25T00:00:00Z'
                      tickets:
                      - id: 4509705
                        name: Ticket N° ac73466f-0175-4b5b-9c58-1d952c04a9cd
                      - id: 4509706
                        name: Ticket N° 5c523d54-282e-4466-8490-4456e69da43f
                    page: 0
                    elements: 1
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
~'), q'~                      - id: 4431749
                        name: Ticket N° b9d6190f-4484-4222-a327-0fead2ae887a
                      - id: 4431750
                        name: Ticket N° e2553eb4-0f30-40a7-8f60-0e62fe0e9d9b
                      - id: 4431751
                        name: Ticket N° cd27e98e-79ae-4b6d-bb31-1cb879e1045e
                      - id: 4431752
                        name: Ticket N° f543d4b9-303f-448f-8d0d-9730e7cc1dc7
                      - id: 4431753
                        name: Ticket N° 4f212e28-bb5c-4269-8307-83c2d16c83a6
                      - id: 4431754
                        name: Ticket N° 31ed6ab6-4877-42cd-88b1-122759348f15
                      - id: 4431755
                        name: Ticket N° f163b765-1b0d-463b-814c-0953bcb88c69
                      - id: 4431756
                        name: Ticket N° e2eed1fa-1152-42f0-8df9-900fdc695dfc
                      - id: 4431757
                        name: Ticket N° 17cf443d-1ebb-4f82-90c2-4414bd14dd7f
                      - id: 4431758
                        name: Ticket N° 1b1f8d53-6634-4416-a764-f0f121704f10
                      - id: 4431759
                        name: Ticket N° 9d6fa641-789c-4642-abbb-cdf5248e33cb
                      - id: 4431760
                        name: Ticket N° bea9aecd-5765-4900-b9c5-2fabb66d0cbb
                      - id: 4431761
                        name: Ticket N° 2a8b9673-89f1-4d1c-8b48-2bb795b5b733
                      - id: 4431762
                        name: Ticket N° aa24c5c4-2e8b-4bfc-aa3b-f8b858394911
                      - id: 4431763
                        name: Ticket N° 154f1519-42f0-4310-b451-16da08551bac
                      - id: 4431764
                        name: Ticket N° b6262e66-1213-474b-bc31-78d135a5a352
                      - id: 4431765
                        name: Ticket N° 14ddb045-3354-43db-9952-4f7831e38455
                      - id: 4431766
                        name: Ticket N° e3fafdbb-9746-4f48-a2ac-14942d91063e
                      - id: 4431767
                        name: Ticket N° 0a9b56a2-5866-4e64-b5be-045d0003adfd
                      - id: 4431768
                        name: Ticket N° 3a9021d4-57c9-4633-8bc4-e5f838f377d6
                      - id: 4431769
                        name: Ticket N° 83e638b9-a1bd-419f-ad3f-69dcc7f8f182
                      - id: 4431770
                        name: Ticket N° 14e076f4-884e-46f3-9a81-51d31408984d
                      - id: 4431771
                        name: Ticket N° c4c2cd0e-79ff-49c4-a78e-3d6079444e2b
                      - id: 4431772
                        name: Ticket N° 80d6fea2-ae1f-4337-bc7f-ac0dbb475d6b
                      - id: 4431773
                        name: Ticket N° e616076d-a4e3-4cb5-844d-c11a6dd829d5
                      - id: 4431774
                        name: Ticket N° 3f493414-fa31-48f2-b0a4-967c4298f1f9
                      - id: 4431775
                        name: Ticket N° 0799335f-c1a0-4486-b06e-d61a23aeb8bd
                      - id: 4431776
                        name: Ticket N° f706d66b-e93c-4a97-82dc-22b6dd14bf83
                      - id: 4431777
                        name: Ticket N° cfc7f0fe-3f00-4fe5-a535-439909614906
                    page: 0
                    elements: 10
              examples:
                Closures:
                  value:
                    content:
                    - id: 95581
                      name: CAISSE
                      date: '2022-09-25T00:00:00Z'
                      tickets:
                      - id: 4509705
                        name: Ticket N° ac73466f-0175-4b5b-9c58-1d952c04a9cd
                      - id: 4509706
                        name: Ticket N° 5c523d54-282e-4466-8490-4456e69da43f
                    page: 0
                    elements: 1
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~      operationId: get-closures
      description: Use this endpoint to retrieve the list of closures between two dates
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
        description: 'Starting date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: string
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      tags:
      - Closures
  /closures/tickets/{id}:
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: Get ticket detail
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - id: 18144070
                      turnover_excl_tax: 3.333
                      quantity: 1
                      article:
                        id: 227377
                        name: Demi 25 cl  brut
                        price: 0
                        mode: Eat In
                    - id: 18144071
                      turnover_excl_tax: 5.455
                      quantity: 1
                      article:
                        id: 228256
                        name: Caramel
                        price: 7.273
                        mode: Eat In
                    - id: 18144072
                      turnover_excl_tax: 4.091
                      quantity: 1
                      article:
                        id: 228303
                        name: 'Lemonaid '
                        price: 3.545
                        mode: Eat In
                    - id: 18144073
                      turnover_excl_tax: 0
                      quantity: 1
                      article:
                        id: 228304
                        name: Fruit de la passion
                        mode: Eat In
                    - id: 18144074
                      turnover_excl_tax: 13.182
                      quantity: 1
                      article:
                        id: 228269
                        name: Cigalou
                        price: 12.636
                        mode: Eat In
                    - id: 18144075
                      turnover_excl_tax: 0
                      quantity: 3
                      article:
                        id: 295046
                        name: 'Avec Salade '
                        mode: Eat In
                    - id: 18144076
                      turnover_excl_tax: 0
                      quantity: 0
                      article:
                        id: 228273
                        name: Petit chef
                        price: 11.727
                        mode: Eat In
                    - id: 18144077
                      turnover_excl_tax: 14.091
                      quantity: 1
                      article:
                        id: 243285
                        name: Avocado Toast
                        price: 12.636
                        mode: Eat In
                    - id: 18144078
                      turnover_excl_tax: 0
                      quantity: 1
                      article:
                        id: 274852
                        name: 'Chèvre '
                        mode: Eat In
                    elements: 9
                properties:
                  content:
                    type: array
                    items:
~'), q'~      operationId: get-closures
      description: Use this endpoint to retrieve the list of closures between two dates
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
        description: 'Starting date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: string
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      tags:
      - Closures
  /closures/tickets/{id}:
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: Get ticket detail
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - id: 18144070
                      turnover_excl_tax: 3.333
                      quantity: 1
                      article:
                        id: 227377
                        name: Demi 25 cl  brut
                        price: 0
                        mode: Eat In
                    - id: 18144071
                      turnover_excl_tax: 5.455
                      quantity: 1
                      article:
                        id: 228256
                        name: Caramel
                        price: 7.273
                        mode: Eat In
                    - id: 18144072
                      turnover_excl_tax: 4.091
                      quantity: 1
                      article:
                        id: 228303
                        name: 'Lemonaid '
                        price: 3.545
                        mode: Eat In
                    - id: 18144073
                      turnover_excl_tax: 0
                      quantity: 1
                      article:
                        id: 228304
                        name: Fruit de la passion
                        mode: Eat In
                    - id: 18144074
                      turnover_excl_tax: 13.182
                      quantity: 1
                      article:
                        id: 228269
                        name: Cigalou
                        price: 12.636
                        mode: Eat In
                    - id: 18144075
                      turnover_excl_tax: 0
                      quantity: 3
                      article:
                        id: 295046
                        name: 'Avec Salade '
                        mode: Eat In
                    - id: 18144076
                      turnover_excl_tax: 0
                      quantity: 0
                      article:
                        id: 228273
                        name: Petit chef
                        price: 11.727
                        mode: Eat In
                    - id: 18144077
                      turnover_excl_tax: 14.091
                      quantity: 1
                      article:
                        id: 243285
                        name: Avocado Toast
                        price: 12.636
                        mode: Eat In
                    - id: 18144078
                      turnover_excl_tax: 0
                      quantity: 1
                      article:
                        id: 274852
                        name: 'Chèvre '
                        mode: Eat In
                    elements: 9
                properties:
                  content:
                    type: array
                    items:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      type: object
                      properties:
                        id:
                          type: integer
                        turnover_excl_tax:
                          type: number
                        quantity:
                          type: integer
                        article:
                          type: object
                          properties:
                            id:
                              type: integer
                            name:
                              type: string
                            price:
                              type: number
                            mode:
                              type: string
                            sku_ref:
                              type: string
                              x-stoplight:
                                id: 96xv5sv9xgg1s
                  elements:
                    type: integer
              examples:
                Ticket Details:
                  value:
                    content:
                    - id: 18144071
                      turnover_excl_tax: 5.455
                      quantity: 1
                      article:
                        id: 228256
                        name: Caramel
                        price: 7.273
                        mode: Eat In
                    - id: 18144077
                      turnover_excl_tax: 14.091
                      quantity: 1
                      article:
                        id: 243285
                        name: Avocado Toast
                        price: 12.636
                        mode: Eat In
                    elements: 2
        '401':
          description: Unauthorized
        '555':
          description: 'Error, please, contact us.

            '
      operationId: get-closures-tickets-id
      security:
      - oauth2: []
      - bearerToken: []
      description: Use this endpoint to retrieve a ticket detail
      tags:
      - Closures
  /destination:
    get:
      summary: List destination
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                x-examples:
                  Example 1:
                    content:
                    - id: 99
                      name: école du lac
                    - id: 100
                      name: Cuisine du lac
                items:
                  $ref: '#/components/schemas/Destination'
              examples:
                example:
                  value:
                  - id: 6789
                    name: Kitchen's Storage
                  - id: 1254
                    name: Mr example
                    email: exemple@gmail.fr
                    telephone: '0744675501'
                  - id: 1543
                    name: Restaurant Le Gourmet
                    nom_contact: Marie Martin
                    email: marie@legourmet.fr
                    telephone: 0645678901
                    adresse: 12 Avenue des Champs
                    code_postal: '75008'
                    ville: Paris
        '401':
          description: Unauthorized
        '555':
          description: 'Error, please, contact us.

            '
      operationId: get-destination
      security:
      - oauth2: []
      - bearerToken: []
      description: 'Use this endpoint to get the destinations.


        This endpoint is used for the **destination_id** used in **/productions** endpoint'
      x-stoplight:
        id: tj8izjz14yrpx
      tags:
      - Destinations
    post:
      summary: Create destination(s)
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  x-stoplight:
                    id: xcl2tymc1eu7e
                  type: object
                  properties:
~'), q'~                      type: object
                      properties:
                        id:
                          type: integer
                        turnover_excl_tax:
                          type: number
                        quantity:
                          type: integer
                        article:
                          type: object
                          properties:
                            id:
                              type: integer
                            name:
                              type: string
                            price:
                              type: number
                            mode:
                              type: string
                            sku_ref:
                              type: string
                              x-stoplight:
                                id: 96xv5sv9xgg1s
                  elements:
                    type: integer
              examples:
                Ticket Details:
                  value:
                    content:
                    - id: 18144071
                      turnover_excl_tax: 5.455
                      quantity: 1
                      article:
                        id: 228256
                        name: Caramel
                        price: 7.273
                        mode: Eat In
                    - id: 18144077
                      turnover_excl_tax: 14.091
                      quantity: 1
                      article:
                        id: 243285
                        name: Avocado Toast
                        price: 12.636
                        mode: Eat In
                    elements: 2
        '401':
          description: Unauthorized
        '555':
          description: 'Error, please, contact us.

            '
      operationId: get-closures-tickets-id
      security:
      - oauth2: []
      - bearerToken: []
      description: Use this endpoint to retrieve a ticket detail
      tags:
      - Closures
  /destination:
    get:
      summary: List destination
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                x-examples:
                  Example 1:
                    content:
                    - id: 99
                      name: école du lac
                    - id: 100
                      name: Cuisine du lac
                items:
                  $ref: '#/components/schemas/Destination'
              examples:
                example:
                  value:
                  - id: 6789
                    name: Kitchen's Storage
                  - id: 1254
                    name: Mr example
                    email: exemple@gmail.fr
                    telephone: '0744675501'
                  - id: 1543
                    name: Restaurant Le Gourmet
                    nom_contact: Marie Martin
                    email: marie@legourmet.fr
                    telephone: 0645678901
                    adresse: 12 Avenue des Champs
                    code_postal: '75008'
                    ville: Paris
        '401':
          description: Unauthorized
        '555':
          description: 'Error, please, contact us.

            '
      operationId: get-destination
      security:
      - oauth2: []
      - bearerToken: []
      description: 'Use this endpoint to get the destinations.


        This endpoint is used for the **destination_id** used in **/productions** endpoint'
      x-stoplight:
        id: tj8izjz14yrpx
      tags:
      - Destinations
    post:
      summary: Create destination(s)
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  x-stoplight:
                    id: xcl2tymc1eu7e
                  type: object
                  properties:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                    status:
                      type: string
                      x-stoplight:
                        id: o80est42lelms
                    id:
                      type: number
                      x-stoplight:
                        id: yz15swbrzv89k
                    name:
                      type: string
                      x-stoplight:
                        id: p6u4oq179ozeq
              examples:
                Example 1:
                  value:
                  - status: OK
                    id: 156
                    name: Restaurant Le Gourmet
                  - status: OK
                    id: 157
                    name: Brasserie du Coin
                  - status: OK
                    id: 158
                    name: Café Central
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: tjw5zna02zgmg
                  message:
                    type: string
                    x-stoplight:
                      id: teyvinlgx6eis
              examples:
                Example 1:
                  value:
                    status: failure
                    message: you need to add at least one destination
        '401':
          description: Unauthorized
          content: {}
        '409':
          description: Conflict
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: npyathx9kb5p5
                  message:
                    type: string
                    x-stoplight:
                      id: fov9xh0s5sb0s
              examples:
                Example 1:
                  value:
                    status: failure
                    message: Destination "Restaurant Le Gourmet" already exists.
      operationId: post-destination
      x-stoplight:
        id: 2f9slhklmg56g
      description: This endpoint is used to create a new destination on Koust
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - $ref: '#/components/parameters/Authorization'
      requestBody:
        content:
          application/json:
            schema:
              type: array
              items:
                x-stoplight:
                  id: mzvi1kv5o3yjf
                type: object
                required:
                - name
                properties:
                  name:
                    type: string
                    x-stoplight:
                      id: ure7iwdfy61lk
                  nom_contact:
                    type: string
                    x-stoplight:
                      id: 8xyb1pzzdvd1b
                  email:
                    type: string
                    x-stoplight:
                      id: vsf1vcgn036wt
                  telephone:
                    type: string
                    x-stoplight:
                      id: 8prjoen7r3llx
                  adresse:
                    type: string
                    x-stoplight:
                      id: trk9cb7vxloqk
                  code_postal:
                    type: string
                    x-stoplight:
                      id: irtd5zae84dhw
                  ville:
                    type: string
                    x-stoplight:
                      id: 0ipdmq17fk2h9
            examples:
              Example 1:
                value:
                  destinataires:
                  - name: Restaurant Le Gourmet
                    nom_contact: Marie Martin
                    email: marie@legourmet.fr
                    telephone: 0645678901
                    adresse: 12 Avenue des Champs
~'), q'~                    status:
                      type: string
                      x-stoplight:
                        id: o80est42lelms
                    id:
                      type: number
                      x-stoplight:
                        id: yz15swbrzv89k
                    name:
                      type: string
                      x-stoplight:
                        id: p6u4oq179ozeq
              examples:
                Example 1:
                  value:
                  - status: OK
                    id: 156
                    name: Restaurant Le Gourmet
                  - status: OK
                    id: 157
                    name: Brasserie du Coin
                  - status: OK
                    id: 158
                    name: Café Central
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: tjw5zna02zgmg
                  message:
                    type: string
                    x-stoplight:
                      id: teyvinlgx6eis
              examples:
                Example 1:
                  value:
                    status: failure
                    message: you need to add at least one destination
        '401':
          description: Unauthorized
          content: {}
        '409':
          description: Conflict
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: npyathx9kb5p5
                  message:
                    type: string
                    x-stoplight:
                      id: fov9xh0s5sb0s
              examples:
                Example 1:
                  value:
                    status: failure
                    message: Destination "Restaurant Le Gourmet" already exists.
      operationId: post-destination
      x-stoplight:
        id: 2f9slhklmg56g
      description: This endpoint is used to create a new destination on Koust
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - $ref: '#/components/parameters/Authorization'
      requestBody:
        content:
          application/json:
            schema:
              type: array
              items:
                x-stoplight:
                  id: mzvi1kv5o3yjf
                type: object
                required:
                - name
                properties:
                  name:
                    type: string
                    x-stoplight:
                      id: ure7iwdfy61lk
                  nom_contact:
                    type: string
                    x-stoplight:
                      id: 8xyb1pzzdvd1b
                  email:
                    type: string
                    x-stoplight:
                      id: vsf1vcgn036wt
                  telephone:
                    type: string
                    x-stoplight:
                      id: 8prjoen7r3llx
                  adresse:
                    type: string
                    x-stoplight:
                      id: trk9cb7vxloqk
                  code_postal:
                    type: string
                    x-stoplight:
                      id: irtd5zae84dhw
                  ville:
                    type: string
                    x-stoplight:
                      id: 0ipdmq17fk2h9
            examples:
              Example 1:
                value:
                  destinataires:
                  - name: Restaurant Le Gourmet
                    nom_contact: Marie Martin
                    email: marie@legourmet.fr
                    telephone: 0645678901
                    adresse: 12 Avenue des Champs
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                    code_postal: '75008'
                    ville: Paris
                  - name: Brasserie du Coin
                    nom_contact: Jean Dubois
                    telephone: 0756789012
                  - name: Café Central
      tags:
      - Destinations
  /history_cost:
    get:
      summary: History cost
      operationId: get-history
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  recipe_id:
                    type: integer
                  ingredient_id:
                    type: integer
                  total_cost:
                    type: number
                  last_date_cost:
                    type: string
                x-examples:
                  Example 1:
                    recipe_id: 348672
                    ingredient_id: 48672
                    total_cost: 2.960471
                    last_date_cost: '2023-06-09'
              examples:
                Type ingredient:
                  value:
                    ingredient_id: 23939
                    total_cost: 2.9
                    last_date_cost: '2023-06-09'
                Type recipe:
                  value:
                    recipe_id: 23982
                    total_cost: 12.1
                    last_date_cost: '2023-06-09'
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  status:
                    type: string
                    minLength: 1
                  message:
                    type: string
                    minLength: 1
                required:
                - status
                - message
                x-examples:
                  example-1:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
              examples:
                Missing pageNumber parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un numéro de page (pagination).
                Missing numberOfRows parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      description: Use this endpoint to retrieve the cost of an ingredient or a recipe
      parameters:
      - schema:
          type: number
        in: query
        name: id
        description: The id of an ingredient or a recipe
        required: true
      - schema:
          type: number
        in: query
        name: type
        description: I or R (R for Recipe, I for ingredient)
        required: true
      - schema:
          type: string
        in: query
        name: date_search
        required: true
        description: 'date (Format : YYYY-MM-DD)'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - History cost
    parameters: []
  /ingredients:
    parameters: []
    get:
      summary: List ingredients
      operationId: get-ingredients
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  content:
                    type: array
                    uniqueItems: true
                    minItems: 1
                    items:
                      required:
                      - id
                      - name
                      - unit
                      - price
                      - default_edc_delay
                      - is_food
~'), q'~                    code_postal: '75008'
                    ville: Paris
                  - name: Brasserie du Coin
                    nom_contact: Jean Dubois
                    telephone: 0756789012
                  - name: Café Central
      tags:
      - Destinations
  /history_cost:
    get:
      summary: History cost
      operationId: get-history
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  recipe_id:
                    type: integer
                  ingredient_id:
                    type: integer
                  total_cost:
                    type: number
                  last_date_cost:
                    type: string
                x-examples:
                  Example 1:
                    recipe_id: 348672
                    ingredient_id: 48672
                    total_cost: 2.960471
                    last_date_cost: '2023-06-09'
              examples:
                Type ingredient:
                  value:
                    ingredient_id: 23939
                    total_cost: 2.9
                    last_date_cost: '2023-06-09'
                Type recipe:
                  value:
                    recipe_id: 23982
                    total_cost: 12.1
                    last_date_cost: '2023-06-09'
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  status:
                    type: string
                    minLength: 1
                  message:
                    type: string
                    minLength: 1
                required:
                - status
                - message
                x-examples:
                  example-1:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
              examples:
                Missing pageNumber parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un numéro de page (pagination).
                Missing numberOfRows parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      description: Use this endpoint to retrieve the cost of an ingredient or a recipe
      parameters:
      - schema:
          type: number
        in: query
        name: id
        description: The id of an ingredient or a recipe
        required: true
      - schema:
          type: number
        in: query
        name: type
        description: I or R (R for Recipe, I for ingredient)
        required: true
      - schema:
          type: string
        in: query
        name: date_search
        required: true
        description: 'date (Format : YYYY-MM-DD)'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - History cost
    parameters: []
  /ingredients:
    parameters: []
    get:
      summary: List ingredients
      operationId: get-ingredients
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  content:
                    type: array
                    uniqueItems: true
                    minItems: 1
                    items:
                      required:
                      - id
                      - name
                      - unit
                      - price
                      - default_edc_delay
                      - is_food
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      - auto_order
                      - inventory_counting
                      properties:
                        id:
                          type: number
                        name:
                          type: string
                          minLength: 1
                        unit:
                          type: string
                          minLength: 1
                        price:
                          type: string
                          minLength: 1
                        default_edc_delay:
                          type: number
                        is_food:
                          type: boolean
                        category:
                          type: object
                          properties:
                            id:
                              type: number
                            name:
                              type: string
                              minLength: 1
                          required:
                          - id
                          - name
                        stock:
                          type: object
                          properties:
                            current:
                              type: number
                            minimum:
                              type: number
                          required:
                          - current
                          - minimum
                        suppliers:
                          type: array
                          uniqueItems: true
                          minItems: 1
                          items:
                            required:
                            - id
                            - name
                            - price
                            - reference
                            - barcode
                            - retained
                            - delivery_min_date
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                                minLength: 1
                              price:
                                type: number
                              reference:
                                type: string
                                minLength: 1
                              allergens:
                                type: array
                                uniqueItems: true
                                minItems: 1
                                items:
                                  required:
                                  - id
                                  - name
                                  properties:
                                    id:
                                      type: string
                                      minLength: 1
                                    name:
                                      type: string
                                      minLength: 1
                              barcode:
                                type: string
                                minLength: 1
                              retained:
                                type: boolean
                              conditioning:
                                type: object
                                properties:
                                  text:
                                    type: string
                                    minLength: 1
                                required:
                                - text
                              delivery_min_date:
                                type: string
                                minLength: 1
                        auto_order:
                          type: boolean
                        inventory_counting:
                          type: number
                        storage_areas:
~'), q'~                      - auto_order
                      - inventory_counting
                      properties:
                        id:
                          type: number
                        name:
                          type: string
                          minLength: 1
                        unit:
                          type: string
                          minLength: 1
                        price:
                          type: string
                          minLength: 1
                        default_edc_delay:
                          type: number
                        is_food:
                          type: boolean
                        category:
                          type: object
                          properties:
                            id:
                              type: number
                            name:
                              type: string
                              minLength: 1
                          required:
                          - id
                          - name
                        stock:
                          type: object
                          properties:
                            current:
                              type: number
                            minimum:
                              type: number
                          required:
                          - current
                          - minimum
                        suppliers:
                          type: array
                          uniqueItems: true
                          minItems: 1
                          items:
                            required:
                            - id
                            - name
                            - price
                            - reference
                            - barcode
                            - retained
                            - delivery_min_date
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                                minLength: 1
                              price:
                                type: number
                              reference:
                                type: string
                                minLength: 1
                              allergens:
                                type: array
                                uniqueItems: true
                                minItems: 1
                                items:
                                  required:
                                  - id
                                  - name
                                  properties:
                                    id:
                                      type: string
                                      minLength: 1
                                    name:
                                      type: string
                                      minLength: 1
                              barcode:
                                type: string
                                minLength: 1
                              retained:
                                type: boolean
                              conditioning:
                                type: object
                                properties:
                                  text:
                                    type: string
                                    minLength: 1
                                required:
                                - text
                              delivery_min_date:
                                type: string
                                minLength: 1
                        auto_order:
                          type: boolean
                        inventory_counting:
                          type: number
                        storage_areas:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                          type: array
                          items:
                            properties: {}
                        updated_at:
                          type: string
                          description: Last modification, UTC (YYYY-MM-DDTHH:MI:SS).
                  page:
                    type: number
                  elements:
                    type: number
                  server_time:
                    type: string
                    description: 'Server time, UTC: use it as modified_since for the next call.'
                  deleted:
                    type: array
                    items:
                      type: number
                    description: 'Only with modified_since: ids deleted or moved to the trash since then.'
                required:
                - content
                - page
                - elements
                x-examples:
                  example-1:
                    content:
                    - id: 236775
                      name: Beurre
                      unit: Kg
                      price: '5'
                      default_edc_delay: 3
                      is_food: true
                      category:
                        id: 120252
                        name: Divers
                      stock:
                        current: -85.80246333333334
                        minimum: 0
                      suppliers:
                      - id: 363
                        name: S METRO
                        price: 2.5
                        quantity_unit: 0.5
                        allergens:
                        - id: L
                          name: Lait
                        retained: true
                        conditioning:
                          text: Carton de
                          value: 12
                        delivery_min_date: '2022-04-11'
                      - id: 2680
                        name: ' Reseau KRILL'
                        price: 5.56
                        reference: 094062 (SAXO)
                        allergens:
                        - id: L
                          name: Lait
                        barcode: '3057640117008'
                        retained: true
                        conditioning:
                          text: Carton de
                        delivery_min_date: '2022-04-09'
                      - id: 167560
                        name: ' Mon Crémier'
                        retained: true
                        delivery_min_date: '2022-04-08'
                      auto_order: true
                      inventory_counting: 0.5
                      storage_areas: []
                    page: 0
                    elements: 1
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  status:
                    type: string
                    minLength: 1
                  message:
                    type: string
                    minLength: 1
                required:
                - status
                - message
                x-examples:
                  example-1:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
              examples:
                Missing pageNumber parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un numéro de page (pagination).
                Missing numberOfRows parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      description: 'Use this endpoint to retrieve the list of ingredients


~'), q'~                          type: array
                          items:
                            properties: {}
                        updated_at:
                          type: string
                          description: Last modification, UTC (YYYY-MM-DDTHH:MI:SS).
                  page:
                    type: number
                  elements:
                    type: number
                  server_time:
                    type: string
                    description: 'Server time, UTC: use it as modified_since for the next call.'
                  deleted:
                    type: array
                    items:
                      type: number
                    description: 'Only with modified_since: ids deleted or moved to the trash since then.'
                required:
                - content
                - page
                - elements
                x-examples:
                  example-1:
                    content:
                    - id: 236775
                      name: Beurre
                      unit: Kg
                      price: '5'
                      default_edc_delay: 3
                      is_food: true
                      category:
                        id: 120252
                        name: Divers
                      stock:
                        current: -85.80246333333334
                        minimum: 0
                      suppliers:
                      - id: 363
                        name: S METRO
                        price: 2.5
                        quantity_unit: 0.5
                        allergens:
                        - id: L
                          name: Lait
                        retained: true
                        conditioning:
                          text: Carton de
                          value: 12
                        delivery_min_date: '2022-04-11'
                      - id: 2680
                        name: ' Reseau KRILL'
                        price: 5.56
                        reference: 094062 (SAXO)
                        allergens:
                        - id: L
                          name: Lait
                        barcode: '3057640117008'
                        retained: true
                        conditioning:
                          text: Carton de
                        delivery_min_date: '2022-04-09'
                      - id: 167560
                        name: ' Mon Crémier'
                        retained: true
                        delivery_min_date: '2022-04-08'
                      auto_order: true
                      inventory_counting: 0.5
                      storage_areas: []
                    page: 0
                    elements: 1
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  status:
                    type: string
                    minLength: 1
                  message:
                    type: string
                    minLength: 1
                required:
                - status
                - message
                x-examples:
                  example-1:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
              examples:
                Missing pageNumber parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un numéro de page (pagination).
                Missing numberOfRows parameter:
                  value:
                    status: failure
                    message: Veuillez saisir un nombre de lignes (pagination).
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      description: 'Use this endpoint to retrieve the list of ingredients


~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        **Fetch by id**: `ids=12,34,56` returns these items only.


        **Incremental synchronisation**:

        1. first, a full synchronisation (all pages, without `modified_since`); keep the `server_time` of the response;

        2. then call with `modified_since` = the previous `server_time`;

        3. apply `deleted` first (ids deleted or moved to the trash since then), then the returned items.


        Each item has `updated_at` (UTC). Dates are in UTC.'
      parameters:
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0) Required unless `ids` is provided.
        required: false
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return Required unless `ids` is provided.
        required: false
      - schema:
          type: string
        in: query
        name: search
        description: Ingredient name searched
      - name: ids
        in: query
        required: false
        schema:
          type: string
        description: Comma-separated Koust ids (up to 100). Returns these items with the same content as the list.
          When provided, pageNumber and numberOfRows are optional. Ids that do not belong to your establishment
          are ignored.
        example: 549627,549608
      - name: modified_since
        in: query
        required: false
        schema:
          type: string
        description: 'Only items modified since this date, in **UTC**: `YYYY-MM-DD` or `YYYY-MM-DDTHH:MI:SS`, 180
          days maximum. Use the `server_time` of your previous response.'
        example: '2026-11-30T11:50:58'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Ingredients
  /inventories:
    get:
      summary: List inventories
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - inventory_id: 76080
                      inventory_date: '2022-04-28T00:00:00Z'
                      inventory_real_total: 8033.8
                      inventory_lock: true
                    - inventory_id: 75980
                      inventory_date: '2022-04-13T00:00:00Z'
                      inventory_real_total: 48
                      inventory_lock: false
                    - page: 0
                      elements: 2
                      totalElements: 40
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        inventory_id:
                          type: integer
                        inventory_date:
                          type: string
                        inventory_real_total:
                          type: number
                        inventory_lock:
                          type: boolean
                  page:
                    type: integer
                  elements:
                    type: integer
              examples:
                example:
                  value:
                    content:
                    - inventory_id: 64270
                      inventory_date: '2021-08-31T00:00:00Z'
                      inventory_real_total: 32.44
                      inventory_lock: false
                    - inventory_id: 60030
                      inventory_date: '2021-07-09T00:00:00Z'
                      inventory_real_total: 457.84
                      inventory_lock: true
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-inventories
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
~'), q'~        **Fetch by id**: `ids=12,34,56` returns these items only.


        **Incremental synchronisation**:

        1. first, a full synchronisation (all pages, without `modified_since`); keep the `server_time` of the response;

        2. then call with `modified_since` = the previous `server_time`;

        3. apply `deleted` first (ids deleted or moved to the trash since then), then the returned items.


        Each item has `updated_at` (UTC). Dates are in UTC.'
      parameters:
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0) Required unless `ids` is provided.
        required: false
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return Required unless `ids` is provided.
        required: false
      - schema:
          type: string
        in: query
        name: search
        description: Ingredient name searched
      - name: ids
        in: query
        required: false
        schema:
          type: string
        description: Comma-separated Koust ids (up to 100). Returns these items with the same content as the list.
          When provided, pageNumber and numberOfRows are optional. Ids that do not belong to your establishment
          are ignored.
        example: 549627,549608
      - name: modified_since
        in: query
        required: false
        schema:
          type: string
        description: 'Only items modified since this date, in **UTC**: `YYYY-MM-DD` or `YYYY-MM-DDTHH:MI:SS`, 180
          days maximum. Use the `server_time` of your previous response.'
        example: '2026-11-30T11:50:58'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Ingredients
  /inventories:
    get:
      summary: List inventories
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - inventory_id: 76080
                      inventory_date: '2022-04-28T00:00:00Z'
                      inventory_real_total: 8033.8
                      inventory_lock: true
                    - inventory_id: 75980
                      inventory_date: '2022-04-13T00:00:00Z'
                      inventory_real_total: 48
                      inventory_lock: false
                    - page: 0
                      elements: 2
                      totalElements: 40
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        inventory_id:
                          type: integer
                        inventory_date:
                          type: string
                        inventory_real_total:
                          type: number
                        inventory_lock:
                          type: boolean
                  page:
                    type: integer
                  elements:
                    type: integer
              examples:
                example:
                  value:
                    content:
                    - inventory_id: 64270
                      inventory_date: '2021-08-31T00:00:00Z'
                      inventory_real_total: 32.44
                      inventory_lock: false
                    - inventory_id: 60030
                      inventory_date: '2021-07-09T00:00:00Z'
                      inventory_real_total: 457.84
                      inventory_lock: true
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-inventories
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        description: 'Starting date (Format : YYYY-MM-DD)'
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      description: Use this endpoint to retrieve the list of inventories between two dates
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Inventories
  /inventories/{id}:
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: Get inventory detail
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - item_ingredient_id: 856181
                      item_ingredient_name: Blette (pied entier)
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 8
                      item_barcodes: []
                    - item_ingredient_id: 856197
                      item_ingredient_name: Carotte violette
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 2.2
                      item_barcodes: []
                    pageNumber: 0
                    limitElementsDisplays: 20
                    totalElements: 2
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        item_ingredient_id:
                          type: integer
                        item_ingredient_name:
                          type: string
                        item_ingredient_unit:
                          type: string
                        item_ingredient_unit_counting:
                          type: object
                          properties:
                            id:
                              type: integer
                            libelle:
                              type: string
                        item_ingredient_category:
                          type: object
                          properties:
                            id:
                              type: integer
                            name:
                              type: string
                        item_quantities:
                          type: array
                          items:
                            type: object
                            properties:
                              item_quantity:
                                type: number
                        item_barcodes:
                          type: array
                          items:
                            type: object
                  page:
                    type: integer
                  elements:
                    type: integer
              examples:
                example:
                  value:
                    content:
                    - item_ingredient_id: 856181
~'), q'~        description: 'Starting date (Format : YYYY-MM-DD)'
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      description: Use this endpoint to retrieve the list of inventories between two dates
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Inventories
  /inventories/{id}:
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: Get inventory detail
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - item_ingredient_id: 856181
                      item_ingredient_name: Blette (pied entier)
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 8
                      item_barcodes: []
                    - item_ingredient_id: 856197
                      item_ingredient_name: Carotte violette
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 2.2
                      item_barcodes: []
                    pageNumber: 0
                    limitElementsDisplays: 20
                    totalElements: 2
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        item_ingredient_id:
                          type: integer
                        item_ingredient_name:
                          type: string
                        item_ingredient_unit:
                          type: string
                        item_ingredient_unit_counting:
                          type: object
                          properties:
                            id:
                              type: integer
                            libelle:
                              type: string
                        item_ingredient_category:
                          type: object
                          properties:
                            id:
                              type: integer
                            name:
                              type: string
                        item_quantities:
                          type: array
                          items:
                            type: object
                            properties:
                              item_quantity:
                                type: number
                        item_barcodes:
                          type: array
                          items:
                            type: object
                  page:
                    type: integer
                  elements:
                    type: integer
              examples:
                example:
                  value:
                    content:
                    - item_ingredient_id: 856181
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      item_ingredient_name: Blette (pied entier)
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 8
                      item_barcodes: []
                    - item_ingredient_id: 856197
                      item_ingredient_name: Carotte violette
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 2.2
                      item_barcodes: []
                    page: 0
                    elements: 2
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-inventories-id
      parameters:
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      description: Use this endpoint to retrieve the detail of an inventory
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Inventories
  /loss:
    get:
      summary: List loss
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        date:
                          type: string
                  page:
                    type: integer
                  elements:
                    type: integer
                x-examples:
                  Example 1:
                    content:
                    - id: 1
                      date: '2023-06-16T00:00:00Z'
                    - id: 42
                      date: '2023-06-15T00:00:00Z'
                    - id: 566
                      date: '2023-06-14T00:00:00Z'
                    page: 0
                    elements: 100
              examples:
                Loss:
                  value:
                    content:
                    - id: 1
                      date: '2023-06-16T00:00:00Z'
                    - id: 42
                      date: '2023-06-15T00:00:00Z'
                    - id: 566
                      date: '2023-06-14T00:00:00Z'
                    page: 0
                    elements: 100
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-loss
      description: Use this endpoint to retrieve the list of loss between two dates
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
        description: 'Starting date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: string
        in: query
~'), q'~                      item_ingredient_name: Blette (pied entier)
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 8
                      item_barcodes: []
                    - item_ingredient_id: 856197
                      item_ingredient_name: Carotte violette
                      item_ingredient_unit: le kilo
                      item_ingredient_unit_counting:
                        id: -1
                        libelle: le kilo
                      item_ingredient_category:
                        id: 195953
                        name: BIERE
                      item_quantities:
                      - item_quantity: 2.2
                      item_barcodes: []
                    page: 0
                    elements: 2
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-inventories-id
      parameters:
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return
        required: true
      description: Use this endpoint to retrieve the detail of an inventory
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Inventories
  /loss:
    get:
      summary: List loss
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        date:
                          type: string
                  page:
                    type: integer
                  elements:
                    type: integer
                x-examples:
                  Example 1:
                    content:
                    - id: 1
                      date: '2023-06-16T00:00:00Z'
                    - id: 42
                      date: '2023-06-15T00:00:00Z'
                    - id: 566
                      date: '2023-06-14T00:00:00Z'
                    page: 0
                    elements: 100
              examples:
                Loss:
                  value:
                    content:
                    - id: 1
                      date: '2023-06-16T00:00:00Z'
                    - id: 42
                      date: '2023-06-15T00:00:00Z'
                    - id: 566
                      date: '2023-06-14T00:00:00Z'
                    page: 0
                    elements: 100
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-loss
      description: Use this endpoint to retrieve the list of loss between two dates
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - schema:
          type: string
        in: query
        name: date_from
        description: 'Starting date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: date_to
        description: 'Ending date (Format : YYYY-MM-DD)'
        required: true
      - schema:
          type: string
        in: query
        name: pageNumber
        description: The page number (starting at 0)
        required: true
      - schema:
          type: string
        in: query
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        name: numberOfRows
        description: The number of rows to return
        required: true
      tags:
      - Loss
    parameters: []
  /loss/{id}:
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: Get loss detail
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        total_excl_tax:
                          type: number
                        unit_price_excl_tax:
                          type: number
                        quantity:
                          type: integer
                        items:
                          type: object
                          properties:
                            ingredient_id:
                              type: integer
                            ingredient_name:
                              type: string
                            recipe_id:
                              type: integer
                            recipe_name:
                              type: string
                        type:
                          type: object
                          properties:
                            id:
                              type: integer
                            name_fr:
                              type: string
                            name_en:
                              type: string
                  elements:
                    type: integer
                x-examples:
                  Example 1:
                    content:
                    - id: 117948
                      total_excl_tax: 26.7
                      unit_price_excl_tax: 8.9
                      quantity: 3
                      items:
                        ingredient_id: 1111939
                        ingredient_name: 'Mélange 4 fromages râpés 1 kg '
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 118209
                      total_excl_tax: 18.9
                      unit_price_excl_tax: 1.35
                      quantity: 14
                      items:
                        ingredient_id: 1111911
                        ingredient_name: Mousse au chocolat
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 179970
                      total_excl_tax: 2.8
                      unit_price_excl_tax: 1.4
                      quantity: 2
                      items:
                        recipe_id: 111113
                        recipe_name: Tiramissu café
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    elements: 3
              examples:
                example:
                  value:
                    content:
                    - id: 117948
                      total_excl_tax: 26.7
                      unit_price_excl_tax: 8.9
                      quantity: 3
                      items:
                        ingredient_id: 1111939
                        ingredient_name: 'Mélange 4 fromages râpés 1 kg '
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 118209
                      total_excl_tax: 18.9
                      unit_price_excl_tax: 1.35
                      quantity: 14
~'), q'~        name: numberOfRows
        description: The number of rows to return
        required: true
      tags:
      - Loss
    parameters: []
  /loss/{id}:
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: Get loss detail
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  content:
                    type: array
                    items:
                      type: object
                      properties:
                        id:
                          type: integer
                        total_excl_tax:
                          type: number
                        unit_price_excl_tax:
                          type: number
                        quantity:
                          type: integer
                        items:
                          type: object
                          properties:
                            ingredient_id:
                              type: integer
                            ingredient_name:
                              type: string
                            recipe_id:
                              type: integer
                            recipe_name:
                              type: string
                        type:
                          type: object
                          properties:
                            id:
                              type: integer
                            name_fr:
                              type: string
                            name_en:
                              type: string
                  elements:
                    type: integer
                x-examples:
                  Example 1:
                    content:
                    - id: 117948
                      total_excl_tax: 26.7
                      unit_price_excl_tax: 8.9
                      quantity: 3
                      items:
                        ingredient_id: 1111939
                        ingredient_name: 'Mélange 4 fromages râpés 1 kg '
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 118209
                      total_excl_tax: 18.9
                      unit_price_excl_tax: 1.35
                      quantity: 14
                      items:
                        ingredient_id: 1111911
                        ingredient_name: Mousse au chocolat
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 179970
                      total_excl_tax: 2.8
                      unit_price_excl_tax: 1.4
                      quantity: 2
                      items:
                        recipe_id: 111113
                        recipe_name: Tiramissu café
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    elements: 3
              examples:
                example:
                  value:
                    content:
                    - id: 117948
                      total_excl_tax: 26.7
                      unit_price_excl_tax: 8.9
                      quantity: 3
                      items:
                        ingredient_id: 1111939
                        ingredient_name: 'Mélange 4 fromages râpés 1 kg '
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 118209
                      total_excl_tax: 18.9
                      unit_price_excl_tax: 1.35
                      quantity: 14
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      items:
                        ingredient_id: 1111911
                        ingredient_name: Mousse au chocolat
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 179970
                      total_excl_tax: 2.8
                      unit_price_excl_tax: 1.4
                      quantity: 2
                      items:
                        recipe_id: 111113
                        recipe_name: Tiramissu café
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    elements: 3
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-loss-id
      parameters:
      - $ref: '#/components/parameters/Authorization'
      description: Use this endpoint to retrieve the detail of a loss
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Loss
  /lots:
    get:
      summary: List Lots
      tags:
      - Lots
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  lots:
                    type: array
                    x-stoplight:
                      id: q5jpfrxkns2ct
                    items:
                      $ref: '#/components/schemas/lots-model'
              examples:
                Example 1:
                  value:
                    lots:
                    - id: 1
                      date_lot: 01-30-2020
                      recipe_id: 12345
                      quantity: 30
                      unit: Portion(s)
                      responsible: Joe Banane
                      date_dlc: 02-02-2020
                      allergens: Anhydride & Sulfites,   Crustacé, Fruit à coque, Gluten, Lait, Mollusque, Oeuf,
                        Poisson
      operationId: get-lots
      x-stoplight:
        id: jbytrvcv64o8c
      description: Use this endpoint to retrieve the lots made on your account.
      parameters:
      - schema:
          type: integer
        in: query
        name: pageNumber
        required: true
        description: The page's number
      - schema:
          type: integer
        in: query
        name: rowNumber
        description: 'the number of Row you want to return (default : 50, optional)'
      - schema:
          type: string
        in: query
        name: dateBeg
        description: date min of productions (optional)
      - schema:
          type: string
        in: query
        name: dateEnd
        description: 'date max of productions (optional) '
      - $ref: '#/components/parameters/Authorization'
      security:
      - oauth2: []
      - bearerToken: []
    parameters: []
  /productions:
    post:
      summary: Create a new production
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: jp48dp7fyzpcm
                  id:
                    type: integer
                    x-stoplight:
                      id: 5upfadqfc150g
                  products:
                    type: array
                    x-stoplight:
                      id: xd06p9evzruy8
                    items:
                      x-stoplight:
                        id: x7atvcc2fuudx
                      type: object
                      properties:
                        status:
                          type: string
                          x-stoplight:
~'), q'~                      items:
                        ingredient_id: 1111911
                        ingredient_name: Mousse au chocolat
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    - id: 179970
                      total_excl_tax: 2.8
                      unit_price_excl_tax: 1.4
                      quantity: 2
                      items:
                        recipe_id: 111113
                        recipe_name: Tiramissu café
                      type:
                        id: 1
                        name_fr: DLC dépassé
                        name_en: Use-by date expired
                    elements: 3
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-loss-id
      parameters:
      - $ref: '#/components/parameters/Authorization'
      description: Use this endpoint to retrieve the detail of a loss
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Loss
  /lots:
    get:
      summary: List Lots
      tags:
      - Lots
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  lots:
                    type: array
                    x-stoplight:
                      id: q5jpfrxkns2ct
                    items:
                      $ref: '#/components/schemas/lots-model'
              examples:
                Example 1:
                  value:
                    lots:
                    - id: 1
                      date_lot: 01-30-2020
                      recipe_id: 12345
                      quantity: 30
                      unit: Portion(s)
                      responsible: Joe Banane
                      date_dlc: 02-02-2020
                      allergens: Anhydride & Sulfites,   Crustacé, Fruit à coque, Gluten, Lait, Mollusque, Oeuf,
                        Poisson
      operationId: get-lots
      x-stoplight:
        id: jbytrvcv64o8c
      description: Use this endpoint to retrieve the lots made on your account.
      parameters:
      - schema:
          type: integer
        in: query
        name: pageNumber
        required: true
        description: The page's number
      - schema:
          type: integer
        in: query
        name: rowNumber
        description: 'the number of Row you want to return (default : 50, optional)'
      - schema:
          type: string
        in: query
        name: dateBeg
        description: date min of productions (optional)
      - schema:
          type: string
        in: query
        name: dateEnd
        description: 'date max of productions (optional) '
      - $ref: '#/components/parameters/Authorization'
      security:
      - oauth2: []
      - bearerToken: []
    parameters: []
  /productions:
    post:
      summary: Create a new production
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: jp48dp7fyzpcm
                  id:
                    type: integer
                    x-stoplight:
                      id: 5upfadqfc150g
                  products:
                    type: array
                    x-stoplight:
                      id: xd06p9evzruy8
                    items:
                      x-stoplight:
                        id: x7atvcc2fuudx
                      type: object
                      properties:
                        status:
                          type: string
                          x-stoplight:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                            id: 3b2xjv1sewsfz
                        product_id:
                          type: integer
                          x-stoplight:
                            id: ef3agzkyiv7z0
                        recipe_id:
                          type: integer
                          x-stoplight:
                            id: ggmdqyb3ml1su
                        message:
                          type: string
                          x-stoplight:
                            id: usav0r6jrxlwr
              examples:
                Example 1:
                  value:
                    status: OK
                    id: 1234
                    products:
                    - status: OK
                      product_id: 3
                    - status: OK
                      recipe_id: 90
                    - status: failure
                      message: Product 90342 not found.
        '401':
          description: Unauthorized
        '404':
          description: Not Found
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: amkxeqxgxt0gh
                  message:
                    type: string
                    x-stoplight:
                      id: j11dh17hocbh9
              examples:
                Example 1:
                  value:
                    status: failure
                    message: The destination is unknown.
        '555':
          description: 'Error, please, contact us.

            '
      operationId: post-production
      x-stoplight:
        id: xps072pkrpu18
      description: This endpoint is used to create a new production on Koust
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                name:
                  type: string
                  x-stoplight:
                    id: xe3xt9kov5v2a
                parts:
                  x-stoplight:
                    id: u827hruquf6wq
                  type: integer
                date:
                  type: string
                  x-stoplight:
                    id: cqipl9s3js19u
                  example: 12-31-2000 21:30:00
                  description: '*format : MM-DD-YYYY HH24:MI:SS*'
                destination_id:
                  type: integer
                  x-stoplight:
                    id: 3q4p4v7z4h4db
                  description: can be found with /destination endpoint
                products:
                  type: array
                  x-stoplight:
                    id: l1pcf4otpu5t1
                  items:
                    $ref: '#/components/schemas/Production_detail'
            examples:
              Example 1:
                value:
                  name: Production number 1
                  parts: 10
                  date: 03-27-2024 16:30:00
                  destination_id: 345
                  products:
                  - product_id: 123
                    quantity: 3
                  - recipe_id: 23
                    quantity: 1
                    type_id: 34
                  - recipe_id: 98
                    quantity: 1
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - $ref: '#/components/parameters/Authorization'
    get:
      summary: List Productions
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  productions:
                    x-stoplight:
                      id: fcul9dzttsdxj
                    type: array
                    items:
                      $ref: '#/components/schemas/Production'
                  page:
~'), q'~                            id: 3b2xjv1sewsfz
                        product_id:
                          type: integer
                          x-stoplight:
                            id: ef3agzkyiv7z0
                        recipe_id:
                          type: integer
                          x-stoplight:
                            id: ggmdqyb3ml1su
                        message:
                          type: string
                          x-stoplight:
                            id: usav0r6jrxlwr
              examples:
                Example 1:
                  value:
                    status: OK
                    id: 1234
                    products:
                    - status: OK
                      product_id: 3
                    - status: OK
                      recipe_id: 90
                    - status: failure
                      message: Product 90342 not found.
        '401':
          description: Unauthorized
        '404':
          description: Not Found
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                    x-stoplight:
                      id: amkxeqxgxt0gh
                  message:
                    type: string
                    x-stoplight:
                      id: j11dh17hocbh9
              examples:
                Example 1:
                  value:
                    status: failure
                    message: The destination is unknown.
        '555':
          description: 'Error, please, contact us.

            '
      operationId: post-production
      x-stoplight:
        id: xps072pkrpu18
      description: This endpoint is used to create a new production on Koust
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                name:
                  type: string
                  x-stoplight:
                    id: xe3xt9kov5v2a
                parts:
                  x-stoplight:
                    id: u827hruquf6wq
                  type: integer
                date:
                  type: string
                  x-stoplight:
                    id: cqipl9s3js19u
                  example: 12-31-2000 21:30:00
                  description: '*format : MM-DD-YYYY HH24:MI:SS*'
                destination_id:
                  type: integer
                  x-stoplight:
                    id: 3q4p4v7z4h4db
                  description: can be found with /destination endpoint
                products:
                  type: array
                  x-stoplight:
                    id: l1pcf4otpu5t1
                  items:
                    $ref: '#/components/schemas/Production_detail'
            examples:
              Example 1:
                value:
                  name: Production number 1
                  parts: 10
                  date: 03-27-2024 16:30:00
                  destination_id: 345
                  products:
                  - product_id: 123
                    quantity: 3
                  - recipe_id: 23
                    quantity: 1
                    type_id: 34
                  - recipe_id: 98
                    quantity: 1
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - $ref: '#/components/parameters/Authorization'
    get:
      summary: List Productions
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  productions:
                    x-stoplight:
                      id: fcul9dzttsdxj
                    type: array
                    items:
                      $ref: '#/components/schemas/Production'
                  page:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                    type: integer
                    x-stoplight:
                      id: owy6u0ow5084i
                  elements:
                    type: integer
                    x-stoplight:
                      id: 05fff1aiy987z
              examples:
                Example 1:
                  value:
                    productions:
                    - id: 1
                      name: example 1
                      date: 01-20-2024 20:00:00
                    - id: 2
                      name: example 2
                      date: 04-24-2024 02:00:00
                    page: 0
                    elements: 2
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Status'
              examples:
                Example 1:
                  value:
                    status: failure
                    message: Row's number is not valid (min=1, max=100, default=50
      operationId: get-productions
      x-stoplight:
        id: zb0djbgwy3tvt
      parameters:
      - $ref: '#/components/parameters/Authorization'
      - schema:
          type: integer
          minimum: 0
          exclusiveMinimum: false
        in: query
        name: pageNumber
        required: true
        description: The page's number
      - schema:
          type: integer
          minimum: 1
          maximum: 100
        in: query
        name: rowNumber
        description: 'the number of Row you want to return (default : 50, optional)'
      - schema:
          type: string
          pattern: MM-DD-YYYY
        in: query
        name: dateBeg
        description: date min of productions (optional)
        allowEmptyValue: true
      - schema:
          type: string
          format: date
          pattern: MM-DD-YYYY
        in: query
        name: dateEnd
        description: 'date max of productions (optional) '
      requestBody:
        content: {}
      description: Use this endpoint to retrieve the establishement's production list
      security:
      - oauth2: []
      - bearerToken: []
  /productions/{id}:
    post:
      summary: Add products/recipes to a production
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  x-stoplight:
                    id: fmsj7cbtjxdfs
                  type: object
                  properties:
                    status:
                      type: string
                      x-stoplight:
                        id: eifxre45n84vr
                    product_id:
                      type: string
                      x-stoplight:
                        id: mzyz4b1v5faeq
                    recipe_id:
                      type: string
                      x-stoplight:
                        id: vxqemhr4dfzbf
                    message:
                      type: string
                      x-stoplight:
                        id: hall0wzj4bxsk
              examples:
                Example 1:
                  value:
                  - - status: OK
                      product_id: 3
                    - status: OK
                      recipe_id: 90
                    - status: failure
                      message: Product 90342 not found.
        '404':
          description: Not Found
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Status'
              examples:
                Example 1:
                  value:
                    status: failure
                    message: this production_id is unknown.
        '555':
          description: 'Error, please, contact us.

            '
      operationId: post-production-id
      x-stoplight:
        id: 42rc5e7u9q2kx
      security:
      - oauth2: []
~'), q'~                    type: integer
                    x-stoplight:
                      id: owy6u0ow5084i
                  elements:
                    type: integer
                    x-stoplight:
                      id: 05fff1aiy987z
              examples:
                Example 1:
                  value:
                    productions:
                    - id: 1
                      name: example 1
                      date: 01-20-2024 20:00:00
                    - id: 2
                      name: example 2
                      date: 04-24-2024 02:00:00
                    page: 0
                    elements: 2
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Status'
              examples:
                Example 1:
                  value:
                    status: failure
                    message: Row's number is not valid (min=1, max=100, default=50
      operationId: get-productions
      x-stoplight:
        id: zb0djbgwy3tvt
      parameters:
      - $ref: '#/components/parameters/Authorization'
      - schema:
          type: integer
          minimum: 0
          exclusiveMinimum: false
        in: query
        name: pageNumber
        required: true
        description: The page's number
      - schema:
          type: integer
          minimum: 1
          maximum: 100
        in: query
        name: rowNumber
        description: 'the number of Row you want to return (default : 50, optional)'
      - schema:
          type: string
          pattern: MM-DD-YYYY
        in: query
        name: dateBeg
        description: date min of productions (optional)
        allowEmptyValue: true
      - schema:
          type: string
          format: date
          pattern: MM-DD-YYYY
        in: query
        name: dateEnd
        description: 'date max of productions (optional) '
      requestBody:
        content: {}
      description: Use this endpoint to retrieve the establishement's production list
      security:
      - oauth2: []
      - bearerToken: []
  /productions/{id}:
    post:
      summary: Add products/recipes to a production
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  x-stoplight:
                    id: fmsj7cbtjxdfs
                  type: object
                  properties:
                    status:
                      type: string
                      x-stoplight:
                        id: eifxre45n84vr
                    product_id:
                      type: string
                      x-stoplight:
                        id: mzyz4b1v5faeq
                    recipe_id:
                      type: string
                      x-stoplight:
                        id: vxqemhr4dfzbf
                    message:
                      type: string
                      x-stoplight:
                        id: hall0wzj4bxsk
              examples:
                Example 1:
                  value:
                  - - status: OK
                      product_id: 3
                    - status: OK
                      recipe_id: 90
                    - status: failure
                      message: Product 90342 not found.
        '404':
          description: Not Found
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Status'
              examples:
                Example 1:
                  value:
                    status: failure
                    message: this production_id is unknown.
        '555':
          description: 'Error, please, contact us.

            '
      operationId: post-production-id
      x-stoplight:
        id: 42rc5e7u9q2kx
      security:
      - oauth2: []
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~      - bearerToken: []
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                products:
                  type: array
                  x-stoplight:
                    id: w3o78ch285kuw
                  items:
                    $ref: '#/components/schemas/Production_detail'
            examples:
              Example 1:
                value:
                  products:
                  - product_id: 123
                    quantity: 3
                  - recipe_id: 89
                    quantity: 20
                    type_id: 3
                  - recipe_id: 43
                    quantity: 20
      parameters:
      - $ref: '#/components/parameters/Authorization'
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: List Production's detail
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  id:
                    type: integer
                    x-stoplight:
                      id: e6ajc2ybiywy8
                  name:
                    type: string
                    x-stoplight:
                      id: pqpji487xq2go
                  date:
                    type: string
                    x-stoplight:
                      id: 1yujssqjlgk0f
                  recipes:
                    type: array
                    x-stoplight:
                      id: gq83a4e0tkqdx
                    items:
                      x-stoplight:
                        id: 8lv29x2nlnzpg
                      type: object
                      properties:
                        id:
                          type: string
                          x-stoplight:
                            id: x56sh8gaaff0m
                        name:
                          type: string
                          x-stoplight:
                            id: gq773s2z913x5
                        state:
                          type: string
                          x-stoplight:
                            id: 7dnxbupqq629j
                        type:
                          type: string
                          x-stoplight:
                            id: 6b27qum6p9ch9
                        quantity:
                          type: number
                          x-stoplight:
                            id: 4nqqi8p4qd6df
                        unite:
                          type: string
                          x-stoplight:
                            id: tkgtt0wxrsr6j
                        price:
                          type: number
                          x-stoplight:
                            id: ymwe0ujz9jkel
                        tva:
                          type: number
                          x-stoplight:
                            id: 7oydm8vel1mzr
                        responsible:
                          type: string
                          x-stoplight:
                            id: as8sgqutecvxz
                        production_hour_begin:
                          type: string
                          x-stoplight:
                            id: l51d6ymovvd7l
                        production_hour_end:
                          type: string
                          x-stoplight:
                            id: w0zkwovekwtli
                  products:
                    type: array
                    x-stoplight:
                      id: 52f2zlu06pk0z
                    items:
                      x-stoplight:
                        id: 8rwwx1hjf8pdv
                      type: object
                      properties:
                        id:
                          type: string
                          x-stoplight:
~'), q'~      - bearerToken: []
      requestBody:
        content:
          application/json:
            schema:
              type: object
              properties:
                products:
                  type: array
                  x-stoplight:
                    id: w3o78ch285kuw
                  items:
                    $ref: '#/components/schemas/Production_detail'
            examples:
              Example 1:
                value:
                  products:
                  - product_id: 123
                    quantity: 3
                  - recipe_id: 89
                    quantity: 20
                    type_id: 3
                  - recipe_id: 43
                    quantity: 20
      parameters:
      - $ref: '#/components/parameters/Authorization'
    parameters:
    - schema:
        type: string
      name: id
      in: path
      required: true
    get:
      summary: List Production's detail
      tags:
      - Production
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  id:
                    type: integer
                    x-stoplight:
                      id: e6ajc2ybiywy8
                  name:
                    type: string
                    x-stoplight:
                      id: pqpji487xq2go
                  date:
                    type: string
                    x-stoplight:
                      id: 1yujssqjlgk0f
                  recipes:
                    type: array
                    x-stoplight:
                      id: gq83a4e0tkqdx
                    items:
                      x-stoplight:
                        id: 8lv29x2nlnzpg
                      type: object
                      properties:
                        id:
                          type: string
                          x-stoplight:
                            id: x56sh8gaaff0m
                        name:
                          type: string
                          x-stoplight:
                            id: gq773s2z913x5
                        state:
                          type: string
                          x-stoplight:
                            id: 7dnxbupqq629j
                        type:
                          type: string
                          x-stoplight:
                            id: 6b27qum6p9ch9
                        quantity:
                          type: number
                          x-stoplight:
                            id: 4nqqi8p4qd6df
                        unite:
                          type: string
                          x-stoplight:
                            id: tkgtt0wxrsr6j
                        price:
                          type: number
                          x-stoplight:
                            id: ymwe0ujz9jkel
                        tva:
                          type: number
                          x-stoplight:
                            id: 7oydm8vel1mzr
                        responsible:
                          type: string
                          x-stoplight:
                            id: as8sgqutecvxz
                        production_hour_begin:
                          type: string
                          x-stoplight:
                            id: l51d6ymovvd7l
                        production_hour_end:
                          type: string
                          x-stoplight:
                            id: w0zkwovekwtli
                  products:
                    type: array
                    x-stoplight:
                      id: 52f2zlu06pk0z
                    items:
                      x-stoplight:
                        id: 8rwwx1hjf8pdv
                      type: object
                      properties:
                        id:
                          type: string
                          x-stoplight:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                            id: d965gneo1ap66
                        name:
                          type: string
                          x-stoplight:
                            id: uu49zana11bxa
                        category:
                          type: string
                          x-stoplight:
                            id: 77s66097v8ilb
                        quantity:
                          type: number
                          x-stoplight:
                            id: 60gr0wmlf5ksm
                        unite:
                          type: string
                          x-stoplight:
                            id: xlz8v0fneiwon
                        price:
                          type: string
                          x-stoplight:
                            id: fcfr8rjenskiz
              examples:
                Example 1:
                  value:
                    id: 1
                    name: production 1
                    date: 03-02-2024 15:00:00
                    recipes:
                    - id: '1'
                      name: Banana Split
                      state: Done
                      type: dessert
                      quantity: 3
                      unite: cup
                      tva: 3
                      responsible: Pierre
                      production_hour_begin: 03-02-2024 14:00:00
                      production_hour_end: 03-02-2024 14:15:00
                    products:
                    - id: '34'
                      name: speculoos
                      category: biscuit
                      quantity: 3
                      unite: ''
                      price: string
      operationId: get-productions-id
      x-stoplight:
        id: ttjx60lcawcst
      description: List products and recipes from a production
      parameters:
      - $ref: '#/components/parameters/Authorization'
      security:
      - oauth2: []
      - bearerToken: []
  /recipes:
    get:
      summary: List recipes
      responses:
        '200':
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - id: 360
                      name: Banana split
                      category: Dessert
                      portions: 12.1
                      price: 4.2
                      tva: 0.1
                      weight: 100
                      food_cost: 0.161
                      total_cost: 0.161
                      ratio: 23.65
                      order:
                      - id: 16341
                        service: Uber
                        commission: 0.25
                        ratio: 17.79
                      - id: 16344
                        service: Deliveroo
                        commission: 0.31
                        ratio: 16.36
                      - id: 16345
                        service: Just Eat
                        commission: 0.26
                        ratio: 17.55
                      ingredients:
                      - id: 460
                        name: Banane
                        is_food: true
                        unit_price: 9
                        amount: 1
                        unit: unité
                        price: 1.125
                        loss: 0
                      - id: 562
                        name: Vrac vanille
                        is_food: true
                        unit_price: 3
                        amount: 0.12
                        unit: L
                        price: 0.36
                        loss: 0
                      - id: 564
                        name: Vrac chocolat
                        is_food: true
                        unit_price: 2
                        amount: 0.14
                        unit: L
                        price: 0.322
                        loss: 0
~'), q'~                            id: d965gneo1ap66
                        name:
                          type: string
                          x-stoplight:
                            id: uu49zana11bxa
                        category:
                          type: string
                          x-stoplight:
                            id: 77s66097v8ilb
                        quantity:
                          type: number
                          x-stoplight:
                            id: 60gr0wmlf5ksm
                        unite:
                          type: string
                          x-stoplight:
                            id: xlz8v0fneiwon
                        price:
                          type: string
                          x-stoplight:
                            id: fcfr8rjenskiz
              examples:
                Example 1:
                  value:
                    id: 1
                    name: production 1
                    date: 03-02-2024 15:00:00
                    recipes:
                    - id: '1'
                      name: Banana Split
                      state: Done
                      type: dessert
                      quantity: 3
                      unite: cup
                      tva: 3
                      responsible: Pierre
                      production_hour_begin: 03-02-2024 14:00:00
                      production_hour_end: 03-02-2024 14:15:00
                    products:
                    - id: '34'
                      name: speculoos
                      category: biscuit
                      quantity: 3
                      unite: ''
                      price: string
      operationId: get-productions-id
      x-stoplight:
        id: ttjx60lcawcst
      description: List products and recipes from a production
      parameters:
      - $ref: '#/components/parameters/Authorization'
      security:
      - oauth2: []
      - bearerToken: []
  /recipes:
    get:
      summary: List recipes
      responses:
        '200':
          content:
            application/json:
              schema:
                type: object
                x-examples:
                  example-1:
                    content:
                    - id: 360
                      name: Banana split
                      category: Dessert
                      portions: 12.1
                      price: 4.2
                      tva: 0.1
                      weight: 100
                      food_cost: 0.161
                      total_cost: 0.161
                      ratio: 23.65
                      order:
                      - id: 16341
                        service: Uber
                        commission: 0.25
                        ratio: 17.79
                      - id: 16344
                        service: Deliveroo
                        commission: 0.31
                        ratio: 16.36
                      - id: 16345
                        service: Just Eat
                        commission: 0.26
                        ratio: 17.55
                      ingredients:
                      - id: 460
                        name: Banane
                        is_food: true
                        unit_price: 9
                        amount: 1
                        unit: unité
                        price: 1.125
                        loss: 0
                      - id: 562
                        name: Vrac vanille
                        is_food: true
                        unit_price: 3
                        amount: 0.12
                        unit: L
                        price: 0.36
                        loss: 0
                      - id: 564
                        name: Vrac chocolat
                        is_food: true
                        unit_price: 2
                        amount: 0.14
                        unit: L
                        price: 0.322
                        loss: 0
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                      subrecipes:
                      - id: 31441
                        name: Chantilly
                        unit_price: 0.15
                        amount: 1
                        unit: Portion(s)
                        price: 0.1467
                      steps:
                      - position: 1
                        description: Eplucher la banane
                      - position: 2
                        description: Poser la banane au milieu
                      description: ''
                      youtube_url: ''
                      days_validity: 2
                      tags:
                      - name: Origine France
                      nutritional_values:
                        portion: 1
                        kj: 0
                        kcal: 0
                        fat: 0
                        saturated: 0
                        polyunsaturated: 0
                        monounsaturated: 0
                        carbs: 0
                        sugar: 0
                        polyol: 0
                        starch: 0
                        fiber: 0
                      gemrcn:
                        criteria:
                        - name: Crudites
                        - name: Desserts de fruits cru
                        quantities:
                        - type: Maternelle
                          quantity: 20
                        - type: Adulte
                          quantity: 70
                    - id: 360
                      name: Banana split
                      category: Dessert
                      portions: 12.1
                      price: 4.2
                      tva: 0.1
                      weight: 100
                      food_cost: 0.161
                      total_cost: 0.161
                      ratio: 23.65
                      order:
                      - id: 16341
                        service: Uber
                        commission: 0.25
                        ratio: 17.79
                      - id: 16344
                        service: Deliveroo
                        commission: 0.31
                        ratio: 16.36
                      - id: 16345
                        service: Just Eat
                        commission: 0.26
                        ratio: 17.55
                      ingredients:
                      - id: 460
                        name: Banane
                        is_food: true
                        unit_price: 9
                        amount: 1
                        unit: unité
                        price: 1.125
                        loss: 0
                      - id: 562
                        name: Vrac vanille
                        is_food: true
                        unit_price: 3
                        amount: 0.12
                        unit: L
                        price: 0.36
                        loss: 0
                      - id: 564
                        name: Vrac chocolat
                        is_food: true
                        unit_price: 2
                        amount: 0.14
                        unit: L
                        price: 0.322
                        loss: 0
                      subrecipes:
                      - id: 31441
                        name: Chantilly
                        unit_price: 0.15
                        amount: 1
                        unit: Portion(s)
                        price: 0.1467
                      steps:
                      - position: 1
                        description: Eplucher la banane
                      - position: 2
                        description: Poser la banane au milieu
                      description: ''
                      youtube_url: ''
                      days_validity: 2
                      tags:
                      - name: Origine France
                      nutritional_values:
                        portion: 1
~'), q'~                      subrecipes:
                      - id: 31441
                        name: Chantilly
                        unit_price: 0.15
                        amount: 1
                        unit: Portion(s)
                        price: 0.1467
                      steps:
                      - position: 1
                        description: Eplucher la banane
                      - position: 2
                        description: Poser la banane au milieu
                      description: ''
                      youtube_url: ''
                      days_validity: 2
                      tags:
                      - name: Origine France
                      nutritional_values:
                        portion: 1
                        kj: 0
                        kcal: 0
                        fat: 0
                        saturated: 0
                        polyunsaturated: 0
                        monounsaturated: 0
                        carbs: 0
                        sugar: 0
                        polyol: 0
                        starch: 0
                        fiber: 0
                      gemrcn:
                        criteria:
                        - name: Crudites
                        - name: Desserts de fruits cru
                        quantities:
                        - type: Maternelle
                          quantity: 20
                        - type: Adulte
                          quantity: 70
                    - id: 360
                      name: Banana split
                      category: Dessert
                      portions: 12.1
                      price: 4.2
                      tva: 0.1
                      weight: 100
                      food_cost: 0.161
                      total_cost: 0.161
                      ratio: 23.65
                      order:
                      - id: 16341
                        service: Uber
                        commission: 0.25
                        ratio: 17.79
                      - id: 16344
                        service: Deliveroo
                        commission: 0.31
                        ratio: 16.36
                      - id: 16345
                        service: Just Eat
                        commission: 0.26
                        ratio: 17.55
                      ingredients:
                      - id: 460
                        name: Banane
                        is_food: true
                        unit_price: 9
                        amount: 1
                        unit: unité
                        price: 1.125
                        loss: 0
                      - id: 562
                        name: Vrac vanille
                        is_food: true
                        unit_price: 3
                        amount: 0.12
                        unit: L
                        price: 0.36
                        loss: 0
                      - id: 564
                        name: Vrac chocolat
                        is_food: true
                        unit_price: 2
                        amount: 0.14
                        unit: L
                        price: 0.322
                        loss: 0
                      subrecipes:
                      - id: 31441
                        name: Chantilly
                        unit_price: 0.15
                        amount: 1
                        unit: Portion(s)
                        price: 0.1467
                      steps:
                      - position: 1
                        description: Eplucher la banane
                      - position: 2
                        description: Poser la banane au milieu
                      description: ''
                      youtube_url: ''
                      days_validity: 2
                      tags:
                      - name: Origine France
                      nutritional_values:
                        portion: 1
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        kj: 0
                        kcal: 0
                        fat: 0
                        saturated: 0
                        polyunsaturated: 0
                        monounsaturated: 0
                        carbs: 0
                        sugar: 0
                        polyol: 0
                        starch: 0
                        fiber: 0
                      gemrcn:
                        criteria:
                        - name: Crudites
                        - name: Desserts de fruits cru
                        quantities:
                        - type: Maternelle
                          quantity: 20
                        - type: Adulte
                          quantity: 70
                    page: 0
                    elements: 1
                required:
                - content
                - page
                - elements
                properties:
                  content:
                    type: array
                    uniqueItems: true
                    minItems: 1
                    items:
                      type: object
                      required:
                      - id
                      - name
                      properties:
                        id:
                          type: number
                        name:
                          type: string
                        category:
                          type: string
                        amount:
                          type: number
                        unit:
                          type: string
                        price:
                          type: number
                        tva:
                          type: number
                        weight:
                          type: number
                        food_cost:
                          type: number
                        total_cost:
                          type: number
                        ratio:
                          type: number
                        order:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              service:
                                type: string
                              commission:
                                type: number
                              ratio:
                                type: number
                        ingredients:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                              is_food:
                                type: string
                              unit_price:
                                type: number
                              amount:
                                type: number
                              unit:
                                type: string
                              price:
                                type: number
                              loss:
                                type: number
                        subrecipes:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                                x-stoplight:
                                  id: 9j9cin3ccbdmg
                              unit_price:
                                type: number
                              amount:
                                type: number
~'), q'~                        kj: 0
                        kcal: 0
                        fat: 0
                        saturated: 0
                        polyunsaturated: 0
                        monounsaturated: 0
                        carbs: 0
                        sugar: 0
                        polyol: 0
                        starch: 0
                        fiber: 0
                      gemrcn:
                        criteria:
                        - name: Crudites
                        - name: Desserts de fruits cru
                        quantities:
                        - type: Maternelle
                          quantity: 20
                        - type: Adulte
                          quantity: 70
                    page: 0
                    elements: 1
                required:
                - content
                - page
                - elements
                properties:
                  content:
                    type: array
                    uniqueItems: true
                    minItems: 1
                    items:
                      type: object
                      required:
                      - id
                      - name
                      properties:
                        id:
                          type: number
                        name:
                          type: string
                        category:
                          type: string
                        amount:
                          type: number
                        unit:
                          type: string
                        price:
                          type: number
                        tva:
                          type: number
                        weight:
                          type: number
                        food_cost:
                          type: number
                        total_cost:
                          type: number
                        ratio:
                          type: number
                        order:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              service:
                                type: string
                              commission:
                                type: number
                              ratio:
                                type: number
                        ingredients:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                              is_food:
                                type: string
                              unit_price:
                                type: number
                              amount:
                                type: number
                              unit:
                                type: string
                              price:
                                type: number
                              loss:
                                type: number
                        subrecipes:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                                x-stoplight:
                                  id: 9j9cin3ccbdmg
                              unit_price:
                                type: number
                              amount:
                                type: number
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                              unit:
                                type: string
                              price:
                                type: number
                        steps:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              position:
                                type: number
                              description:
                                type: string
                        description:
                          type: string
                        youtube_url:
                          type: string
                        days_validity:
                          type: number
                        tags:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                        nutritional_values:
                          type: object
                          properties:
                            portion:
                              type: number
                            kj:
                              type: number
                            kcal:
                              type: number
                            fat:
                              type: number
                            saturated:
                              type: number
                            polyunsaturated:
                              type: number
                            monounsaturated:
                              type: number
                            carbs:
                              type: number
                            sugar:
                              type: number
                            polyol:
                              type: number
                            starch:
                              type: number
                            fiber:
                              type: number
                            protein:
                              type: number
                            salt:
                              type: number
                        min_temp:
                          type: number
                        max_temp:
                          type: number
                        ean:
                          type: string
                        ingredient_list:
                          type: string
                        allergens:
                          type: string
                        gemrcn:
                          type: object
                          properties:
                            criteria:
                              type: array
                              items:
                                type: object
                                properties:
                                  id:
                                    type: number
                                  name:
                                    type: string
                            quantities:
                              type: array
                              items:
                                type: object
                                properties:
                                  id:
                                    type: number
                                  type:
                                    type: string
                                  quantity:
                                    type: number
                        updated_at:
                          type: string
                          description: Last modification, UTC (YYYY-MM-DDTHH:MI:SS).
                  page:
                    type: number
                  elements:
~'), q'~                              unit:
                                type: string
                              price:
                                type: number
                        steps:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              position:
                                type: number
                              description:
                                type: string
                        description:
                          type: string
                        youtube_url:
                          type: string
                        days_validity:
                          type: number
                        tags:
                          type: array
                          items:
                            type: object
                            properties:
                              id:
                                type: number
                              name:
                                type: string
                        nutritional_values:
                          type: object
                          properties:
                            portion:
                              type: number
                            kj:
                              type: number
                            kcal:
                              type: number
                            fat:
                              type: number
                            saturated:
                              type: number
                            polyunsaturated:
                              type: number
                            monounsaturated:
                              type: number
                            carbs:
                              type: number
                            sugar:
                              type: number
                            polyol:
                              type: number
                            starch:
                              type: number
                            fiber:
                              type: number
                            protein:
                              type: number
                            salt:
                              type: number
                        min_temp:
                          type: number
                        max_temp:
                          type: number
                        ean:
                          type: string
                        ingredient_list:
                          type: string
                        allergens:
                          type: string
                        gemrcn:
                          type: object
                          properties:
                            criteria:
                              type: array
                              items:
                                type: object
                                properties:
                                  id:
                                    type: number
                                  name:
                                    type: string
                            quantities:
                              type: array
                              items:
                                type: object
                                properties:
                                  id:
                                    type: number
                                  type:
                                    type: string
                                  quantity:
                                    type: number
                        updated_at:
                          type: string
                          description: Last modification, UTC (YYYY-MM-DDTHH:MI:SS).
                  page:
                    type: number
                  elements:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                    type: number
                  server_time:
                    type: string
                    description: 'Server time, UTC: use it as modified_since for the next call.'
                  deleted:
                    type: array
                    items:
                      type: number
                    description: 'Only with modified_since: ids deleted or moved to the trash since then.'
              examples:
                example:
                  value:
                    content:
                    - id: 360
                      name: Banana split
                      category: Dessert
                      amount: 12
                      unit: Portion(s)
                      price: 4.2
                      tva: 0.1
                      weight: 100
                      food_cost: 0.161
                      total_cost: 0.161
                      ratio: 23.65
                      order:
                      - id: 16341
                        service: Uber
                        commission: 0.25
                        ratio: 17.79
                      - id: 16344
                        service: Deliveroo
                        commission: 0.31
                        ratio: 16.36
                      - id: 16345
                        service: Just Eat
                        commission: 0.26
                        ratio: 17.55
                      ingredients:
                      - id: 460
                        name: Banane
                        is_food: 'true'
                        unit_price: 9
                        amount: 1
                        unit: unité
                        price: 1.125
                        loss: 0
                      - id: 562
                        name: Vrac vanille
                        is_food: 'true'
                        unit_price: 3
                        amount: 0.12
                        unit: L
                        price: 0.36
                        loss: 0
                      - id: 564
                        name: Vrac chocolat
                        is_food: 'true'
                        unit_price: 2
                        amount: 0.14
                        unit: L
                        price: 0.322
                        loss: 0
                      subrecipes:
                      - id: 31441
                        name: Chantilly
                        unit_price: 0.15
                        amount: 1
                        unit: Portion(s)
                        price: 0.1467
                      steps:
                      - id: 1324
                        position: 1
                        description: Eplucher la banane
                      - id: 1325
                        position: 2
                        description: Poser la banane au milieu
                      description: Un banana split.
                      youtube_url: ''
                      days_validity: 2
                      tags:
                      - id: 12
                        name: Origine France
                      nutritional_values:
                        portion: 100
                        kj: 3305
                        kcal: 790
                        fat: 23
                        saturated: 12
                        polyunsaturated: 4
                        monounsaturated: 7
                        carbs: 72
                        sugar: 56
                        polyol: 0
                        starch: 8
                        fiber: 4
                        protein: 12
                        salt: 2
                      min_temp: 0
                      max_temp: 4
                      ean: '123456789'
                      ingredient_list: Banane, Crème vanillée DEBIC, Vrac chocolat, Vrac vanille
                      allergens: Arachide, Coque, Crustacé, Lait, Soja
                      gemrcn:
                        criteria:
~'), q'~                    type: number
                  server_time:
                    type: string
                    description: 'Server time, UTC: use it as modified_since for the next call.'
                  deleted:
                    type: array
                    items:
                      type: number
                    description: 'Only with modified_since: ids deleted or moved to the trash since then.'
              examples:
                example:
                  value:
                    content:
                    - id: 360
                      name: Banana split
                      category: Dessert
                      amount: 12
                      unit: Portion(s)
                      price: 4.2
                      tva: 0.1
                      weight: 100
                      food_cost: 0.161
                      total_cost: 0.161
                      ratio: 23.65
                      order:
                      - id: 16341
                        service: Uber
                        commission: 0.25
                        ratio: 17.79
                      - id: 16344
                        service: Deliveroo
                        commission: 0.31
                        ratio: 16.36
                      - id: 16345
                        service: Just Eat
                        commission: 0.26
                        ratio: 17.55
                      ingredients:
                      - id: 460
                        name: Banane
                        is_food: 'true'
                        unit_price: 9
                        amount: 1
                        unit: unité
                        price: 1.125
                        loss: 0
                      - id: 562
                        name: Vrac vanille
                        is_food: 'true'
                        unit_price: 3
                        amount: 0.12
                        unit: L
                        price: 0.36
                        loss: 0
                      - id: 564
                        name: Vrac chocolat
                        is_food: 'true'
                        unit_price: 2
                        amount: 0.14
                        unit: L
                        price: 0.322
                        loss: 0
                      subrecipes:
                      - id: 31441
                        name: Chantilly
                        unit_price: 0.15
                        amount: 1
                        unit: Portion(s)
                        price: 0.1467
                      steps:
                      - id: 1324
                        position: 1
                        description: Eplucher la banane
                      - id: 1325
                        position: 2
                        description: Poser la banane au milieu
                      description: Un banana split.
                      youtube_url: ''
                      days_validity: 2
                      tags:
                      - id: 12
                        name: Origine France
                      nutritional_values:
                        portion: 100
                        kj: 3305
                        kcal: 790
                        fat: 23
                        saturated: 12
                        polyunsaturated: 4
                        monounsaturated: 7
                        carbs: 72
                        sugar: 56
                        polyol: 0
                        starch: 8
                        fiber: 4
                        protein: 12
                        salt: 2
                      min_temp: 0
                      max_temp: 4
                      ean: '123456789'
                      ingredient_list: Banane, Crème vanillée DEBIC, Vrac chocolat, Vrac vanille
                      allergens: Arachide, Coque, Crustacé, Lait, Soja
                      gemrcn:
                        criteria:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        - id: 1
                          name: Crudites
                        - id: 16
                          name: Desserts de fruits cru
                        quantities:
                        - id: 1
                          type: Maternelle
                          quantity: 20
                        - id: 2
                          type: Adulte
                          quantity: 70
                    page: 0
                    elements: 1
          description: OK
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                  message:
                    type: string
                required:
                - status
                - message
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-recipes
      description: 'Use this endpoint to retrieve the list of recipes.


        **Fetch by id**: `ids=12,34,56` returns these items only.


        **Incremental synchronisation**:

        1. first, a full synchronisation (all pages, without `modified_since`); keep the `server_time` of the response;

        2. then call with `modified_since` = the previous `server_time`;

        3. apply `deleted` first (ids deleted or moved to the trash since then), then the returned items.


        Each item has `updated_at` (UTC). Dates are in UTC.'
      parameters:
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0) Required unless `ids` is provided.
        required: false
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return Required unless `ids` is provided.
        required: false
      - schema:
          type: string
        in: query
        name: search
        description: Recipe name searched
      - name: ids
        in: query
        required: false
        schema:
          type: string
        description: Comma-separated Koust ids (up to 100). Returns these items with the same content as the list.
          When provided, pageNumber and numberOfRows are optional. Ids that do not belong to your establishment
          are ignored.
        example: 549627,549608
      - name: modified_since
        in: query
        required: false
        schema:
          type: string
        description: 'Only items modified since this date, in **UTC**: `YYYY-MM-DD` or `YYYY-MM-DDTHH:MI:SS`, 180
          days maximum. Use the `server_time` of your previous response.'
        example: '2026-11-30T11:50:58'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Recipes
  /recipes_type:
    get:
      summary: List recipes_type
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  $ref: '#/components/schemas/Recipe_type'
        '401':
          description: Unauthorized
        '555':
          description: 'Error, please, contact us.

            '
      operationId: get-recipes_type
      x-stoplight:
        id: 3987ebmr9eewv
      tags:
      - Recipe_type
      security:
      - oauth2: []
      - bearerToken: []
      description: This endpoint is used to get the different recipe's types
      parameters:
      - $ref: '#/components/parameters/Authorization'
  /pos/order:
    parameters: []
    post:
      summary: Create Order
      operationId: post-pos-order
      responses:
        '201':
          description: Created
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Order-Model'
        '400':
~'), q'~                        - id: 1
                          name: Crudites
                        - id: 16
                          name: Desserts de fruits cru
                        quantities:
                        - id: 1
                          type: Maternelle
                          quantity: 20
                        - id: 2
                          type: Adulte
                          quantity: 70
                    page: 0
                    elements: 1
          description: OK
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                type: object
                properties:
                  status:
                    type: string
                  message:
                    type: string
                required:
                - status
                - message
        '401':
          description: Unauthorized
        '555':
          description: Error, please, contact us.
      operationId: get-recipes
      description: 'Use this endpoint to retrieve the list of recipes.


        **Fetch by id**: `ids=12,34,56` returns these items only.


        **Incremental synchronisation**:

        1. first, a full synchronisation (all pages, without `modified_since`); keep the `server_time` of the response;

        2. then call with `modified_since` = the previous `server_time`;

        3. apply `deleted` first (ids deleted or moved to the trash since then), then the returned items.


        Each item has `updated_at` (UTC). Dates are in UTC.'
      parameters:
      - schema:
          type: number
        in: query
        name: pageNumber
        description: The page number (starting at 0) Required unless `ids` is provided.
        required: false
      - schema:
          type: number
        in: query
        name: numberOfRows
        description: The number of rows to return Required unless `ids` is provided.
        required: false
      - schema:
          type: string
        in: query
        name: search
        description: Recipe name searched
      - name: ids
        in: query
        required: false
        schema:
          type: string
        description: Comma-separated Koust ids (up to 100). Returns these items with the same content as the list.
          When provided, pageNumber and numberOfRows are optional. Ids that do not belong to your establishment
          are ignored.
        example: 549627,549608
      - name: modified_since
        in: query
        required: false
        schema:
          type: string
        description: 'Only items modified since this date, in **UTC**: `YYYY-MM-DD` or `YYYY-MM-DDTHH:MI:SS`, 180
          days maximum. Use the `server_time` of your previous response.'
        example: '2026-11-30T11:50:58'
      security:
      - oauth2: []
      - bearerToken: []
      tags:
      - Recipes
  /recipes_type:
    get:
      summary: List recipes_type
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  $ref: '#/components/schemas/Recipe_type'
        '401':
          description: Unauthorized
        '555':
          description: 'Error, please, contact us.

            '
      operationId: get-recipes_type
      x-stoplight:
        id: 3987ebmr9eewv
      tags:
      - Recipe_type
      security:
      - oauth2: []
      - bearerToken: []
      description: This endpoint is used to get the different recipe's types
      parameters:
      - $ref: '#/components/parameters/Authorization'
  /pos/order:
    parameters: []
    post:
      summary: Create Order
      operationId: post-pos-order
      responses:
        '201':
          description: Created
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Order-Model'
        '400':
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~          description: An error occured
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
        '401':
          description: Cannot authenticate user
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
      tags:
      - POS
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      - $ref: '#/components/parameters/Authorization'
      requestBody:
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/Order-Model'
            examples:
              Order Scope:
                value:
                  id_cash_register: 0
                  order_id: 72321axcF261
                  order_date: '2021-01-18'
                  tickets:
                  - ticket_id: '2517'
                    consumption_mode: 2
                    dishes:
                    - dish_id: '1839'
                      dish_name: Burger Veggie
                      dish_price_excl_tax: 10.81
                      dish_origin_price_excl_tax: 10.81
                      dish_vat: 0.1
                      dish_canceled_reason: 2
                      dish_quantity: 1
                      dish_options:
                      - option_id: '183209'
                        option_name: Moutarde
                        option_quantity: 1
                        option_price_excl_tax: 0
                  - ticket_id: '2518'
                    consumption_mode: 2
                    dishes:
                    - dish_id: '1581'
                      dish_name: Pizza 31cm
                      dish_price_excl_tax: 11.72
                      dish_origin_price_excl_tax: 11.72
                      dish_vat: 0.1
                      dish_canceled_reason: 2
                      dish_quantity: 1
                    global_discounts:
                    - discount_name: 20%OFF
                      discount_amount: 2
                    global_charges:
                    - charge_name: Delivery fee
                      charge_amount: 1.99
      description: '**Create an Order linked to your account.**



        <!--

        type: tab

        title: Comsumption mode

        -->


        **Consumption mode** codes are :


        - **1** -> Delivery

        - **2** -> Take Away

        - **3** -> Eat in


        <!--

        type: tab

        title: Canceled reasons

        -->


        **Cancel reasons** codes are :


        - **0** -> Offered

        - **1** -> Loosed

        - **2** -> Employee


        <!-- type: tab-end -->'
      security:
      - oauth2: []
      - bearerToken: []
    delete:
      summary: Cancel Order
      operationId: delete-pos-order
      tags:
      - POS
      description: Delete an order
      responses:
        '204':
          description: Successfully deleted
        '400':
          description: An error has occured
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
      parameters:
      - schema:
          type: string
        in: query
        name: order_id
        description: The order_id you used when creating the order
        required: true
      - $ref: '#/components/parameters/Authorization'
      security:
      - oauth2: []
      - bearerToken: []
  /pos/cash_registers:
    get:
      summary: List Cash Registers
      tags:
      - POS
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  $ref: '#/components/schemas/Cash-Register-Model'
        '401':
          description: Cannot authenticate user
          content:
            application/json:
              schema:
~'), q'~          description: An error occured
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
        '401':
          description: Cannot authenticate user
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
      tags:
      - POS
      parameters:
      - $ref: '#/components/parameters/Content-Type'
      - $ref: '#/components/parameters/Authorization'
      requestBody:
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/Order-Model'
            examples:
              Order Scope:
                value:
                  id_cash_register: 0
                  order_id: 72321axcF261
                  order_date: '2021-01-18'
                  tickets:
                  - ticket_id: '2517'
                    consumption_mode: 2
                    dishes:
                    - dish_id: '1839'
                      dish_name: Burger Veggie
                      dish_price_excl_tax: 10.81
                      dish_origin_price_excl_tax: 10.81
                      dish_vat: 0.1
                      dish_canceled_reason: 2
                      dish_quantity: 1
                      dish_options:
                      - option_id: '183209'
                        option_name: Moutarde
                        option_quantity: 1
                        option_price_excl_tax: 0
                  - ticket_id: '2518'
                    consumption_mode: 2
                    dishes:
                    - dish_id: '1581'
                      dish_name: Pizza 31cm
                      dish_price_excl_tax: 11.72
                      dish_origin_price_excl_tax: 11.72
                      dish_vat: 0.1
                      dish_canceled_reason: 2
                      dish_quantity: 1
                    global_discounts:
                    - discount_name: 20%OFF
                      discount_amount: 2
                    global_charges:
                    - charge_name: Delivery fee
                      charge_amount: 1.99
      description: '**Create an Order linked to your account.**



        <!--

        type: tab

        title: Comsumption mode

        -->


        **Consumption mode** codes are :


        - **1** -> Delivery

        - **2** -> Take Away

        - **3** -> Eat in


        <!--

        type: tab

        title: Canceled reasons

        -->


        **Cancel reasons** codes are :


        - **0** -> Offered

        - **1** -> Loosed

        - **2** -> Employee


        <!-- type: tab-end -->'
      security:
      - oauth2: []
      - bearerToken: []
    delete:
      summary: Cancel Order
      operationId: delete-pos-order
      tags:
      - POS
      description: Delete an order
      responses:
        '204':
          description: Successfully deleted
        '400':
          description: An error has occured
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
      parameters:
      - schema:
          type: string
        in: query
        name: order_id
        description: The order_id you used when creating the order
        required: true
      - $ref: '#/components/parameters/Authorization'
      security:
      - oauth2: []
      - bearerToken: []
  /pos/cash_registers:
    get:
      summary: List Cash Registers
      tags:
      - POS
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                type: array
                items:
                  $ref: '#/components/schemas/Cash-Register-Model'
        '401':
          description: Cannot authenticate user
          content:
            application/json:
              schema:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                $ref: '#/components/schemas/Error-Model'
      operationId: get-pos-cash_registers
      description: Use this endpoint to retrieve the list of availaible cash registers.
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - $ref: '#/components/parameters/Authorization'
  /pos/last_order:
    get:
      summary: Last order informations
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  last_closure_id:
                    type: string
                    minLength: 1
                  last_closure_date:
                    type: string
                    minLength: 1
                  total_tickets_for_this_closure:
                    type: number
                required:
                - last_closure_id
                - last_closure_date
                - total_tickets_for_this_closure
              examples:
                Example:
                  value:
                    last_closure_id: '20210118141453'
                    last_closure_date: '2021-01-18T00:00:00Z'
                    total_tickets_for_this_closure: 898
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
      operationId: get-pos-last_closure
      tags:
      - POS
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - schema:
          type: number
        in: header
        name: cash_register_id
        required: true
      description: 'Use this endpoint to check informations about the last order you imported.


        Can be used to verify that no orders are missing in Koust.'
    parameters: []
components:
  schemas:
    Client-Response:
      title: Client Response
      type: array
      x-examples:
        Example:
        - client_id: EXAMPLEclientIdEstablishment1..
          client_secret: EXAMPLEclientSecretEstablishment1..
          establishment_name: My restaurant
        - client_id: EXAMPLEclientIdEstablishment2..
          client_secret: EXAMPLEclientSecretEstablishment2..
          establishment_name: Delivery POS
      items:
        type: object
        properties:
          client_id:
            type: string
          client_secret:
            type: string
          establishment_name:
            type: string
      description: Array of client_id and client_secret for each establishment linked to your account.
    Token-Response:
      title: Token Response
      type: object
      x-examples:
        Example:
          access_token: string
          token_type: bearer
          expires_in: int
      properties:
        access_token:
          type: string
        token_type:
          type: string
        expires_in:
          type: number
    Bills-Model:
      title: Bills-Model
      type: object
      properties:
        url_callback:
          type: string
        date_interval:
          type: object
          required:
          - start_from
          - end_at
          properties:
            start_from:
              type: string
            end_at:
              type: string
      required:
      - url_callback
    Error_Bills_Model:
      title: Error_Bills_Model
      type: object
      properties:
        status:
          type: string
        message:
          type: string
    Success_Bills_Model:
      title: Success_Bills_Model
      type: object
      properties:
        status:
          type: string
        message:
          type: string
        content:
          type: object
          properties:
            bills_returned:
~'), q'~                $ref: '#/components/schemas/Error-Model'
      operationId: get-pos-cash_registers
      description: Use this endpoint to retrieve the list of availaible cash registers.
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - $ref: '#/components/parameters/Authorization'
  /pos/last_order:
    get:
      summary: Last order informations
      responses:
        '200':
          description: OK
          content:
            application/json:
              schema:
                description: ''
                type: object
                properties:
                  last_closure_id:
                    type: string
                    minLength: 1
                  last_closure_date:
                    type: string
                    minLength: 1
                  total_tickets_for_this_closure:
                    type: number
                required:
                - last_closure_id
                - last_closure_date
                - total_tickets_for_this_closure
              examples:
                Example:
                  value:
                    last_closure_id: '20210118141453'
                    last_closure_date: '2021-01-18T00:00:00Z'
                    total_tickets_for_this_closure: 898
        '400':
          description: Bad Request
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
        '401':
          description: Unauthorized
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error-Model'
      operationId: get-pos-last_closure
      tags:
      - POS
      security:
      - oauth2: []
      - bearerToken: []
      parameters:
      - schema:
          type: number
        in: header
        name: cash_register_id
        required: true
      description: 'Use this endpoint to check informations about the last order you imported.


        Can be used to verify that no orders are missing in Koust.'
    parameters: []
components:
  schemas:
    Client-Response:
      title: Client Response
      type: array
      x-examples:
        Example:
        - client_id: EXAMPLEclientIdEstablishment1..
          client_secret: EXAMPLEclientSecretEstablishment1..
          establishment_name: My restaurant
        - client_id: EXAMPLEclientIdEstablishment2..
          client_secret: EXAMPLEclientSecretEstablishment2..
          establishment_name: Delivery POS
      items:
        type: object
        properties:
          client_id:
            type: string
          client_secret:
            type: string
          establishment_name:
            type: string
      description: Array of client_id and client_secret for each establishment linked to your account.
    Token-Response:
      title: Token Response
      type: object
      x-examples:
        Example:
          access_token: string
          token_type: bearer
          expires_in: int
      properties:
        access_token:
          type: string
        token_type:
          type: string
        expires_in:
          type: number
    Bills-Model:
      title: Bills-Model
      type: object
      properties:
        url_callback:
          type: string
        date_interval:
          type: object
          required:
          - start_from
          - end_at
          properties:
            start_from:
              type: string
            end_at:
              type: string
      required:
      - url_callback
    Error_Bills_Model:
      title: Error_Bills_Model
      type: object
      properties:
        status:
          type: string
        message:
          type: string
    Success_Bills_Model:
      title: Success_Bills_Model
      type: object
      properties:
        status:
          type: string
        message:
          type: string
        content:
          type: object
          properties:
            bills_returned:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~              type: string
            establishment_name:
              type: string
    Webhook_Model:
      title: Webhook_Model
      type: array
      items:
        type: object
        properties:
          invoice:
            type: string
          invoice_supplier:
            type: object
            properties:
              supplier_id:
                type: string
              supplier_name:
                type: string
          invoice_date:
            type: string
          delivery_date:
            type: string
          deadline_date:
            type: string
          invoice_total:
            type: string
          invoice_items:
            type: array
            items:
              type: object
              properties:
                ingredient_id:
                  type: string
                ingredient_name:
                  type: string
                ingredient_unit:
                  type: string
                ingredient_quantity:
                  type: string
                ingredient_price:
                  type: string
                ingredient_contenance:
                  type: string
                ingredient_contenance_supplier:
                  type: string
                ingredient_conditioning_value:
                  type: string
                ingredient_supplier_retained:
                  type: string
    Destination:
      title: Destination
      x-stoplight:
        id: 0ln6nvt204v1l
      type: object
      x-examples:
        Example 1:
        - id: 6789
          name: Kitchen's Storage
        - id: 1254
          name: Restaurant Le Gourmet
          nom_contact: Marie Martin
          email: marie@legourmet.fr
          telephone: 0145678901
          adresse: 12 Avenue des Champs
          code_postal: '75008'
          ville: Paris
      description: The destination are used to the production.
      required:
      - name
      properties:
        id:
          type: integer
          x-stoplight:
            id: ug8qdyc4hycav
        name:
          type: string
          x-stoplight:
            id: c1gq165x130e3
        nom_contact:
          type: string
          x-stoplight:
            id: 71l21rtwv0pgs
        email:
          type: string
          x-stoplight:
            id: uwjgbntca0p4b
        telephone:
          type: string
          x-stoplight:
            id: 6usjuga93kh3u
        adresse:
          type: string
          x-stoplight:
            id: pk6hg913r8c84
        code_postal:
          type: string
          x-stoplight:
            id: y4kbk9czzm3qx
        ville:
          type: string
          x-stoplight:
            id: dh8rfunso7x9f
    Production_detail:
      title: Production_detail
      x-stoplight:
        id: zaarm3vbnxafb
      type: object
      x-examples:
        Example 1:
          product_id: 12345
          quantity: 3
        Example 2:
          recipe_id: 789
          quantity: 1
          type_id: 45
        Example 3:
          recipe_id: 900
          quantity: 1
      required:
      - quantity
      properties:
        product_id:
          type: integer
          x-stoplight:
            id: vqcz3fdn9odu4
          description: '*not needed if it''s a recipe which is added*'
        recipe_id:
          type: integer
          x-stoplight:
            id: ack99qqdpgp19
          description: '*not needed if it''s a product which is added*'
        quantity:
          type: integer
          x-stoplight:
            id: s9rqpowpzkcez
        type_id:
          type: integer
          x-stoplight:
            id: wfuk8ju4yjtfs
          description: "***optional***.\r\nthe type of the recipe. not used when it's a product which is added"
    Recipe_type:
      title: Recipe_type
      x-stoplight:
        id: knkx78hipgi8x
      type: object
      properties:
        id:
          type: integer
          x-stoplight:
            id: s98lprizo2xkg
        name:
          type: string
~'), q'~              type: string
            establishment_name:
              type: string
    Webhook_Model:
      title: Webhook_Model
      type: array
      items:
        type: object
        properties:
          invoice:
            type: string
          invoice_supplier:
            type: object
            properties:
              supplier_id:
                type: string
              supplier_name:
                type: string
          invoice_date:
            type: string
          delivery_date:
            type: string
          deadline_date:
            type: string
          invoice_total:
            type: string
          invoice_items:
            type: array
            items:
              type: object
              properties:
                ingredient_id:
                  type: string
                ingredient_name:
                  type: string
                ingredient_unit:
                  type: string
                ingredient_quantity:
                  type: string
                ingredient_price:
                  type: string
                ingredient_contenance:
                  type: string
                ingredient_contenance_supplier:
                  type: string
                ingredient_conditioning_value:
                  type: string
                ingredient_supplier_retained:
                  type: string
    Destination:
      title: Destination
      x-stoplight:
        id: 0ln6nvt204v1l
      type: object
      x-examples:
        Example 1:
        - id: 6789
          name: Kitchen's Storage
        - id: 1254
          name: Restaurant Le Gourmet
          nom_contact: Marie Martin
          email: marie@legourmet.fr
          telephone: 0145678901
          adresse: 12 Avenue des Champs
          code_postal: '75008'
          ville: Paris
      description: The destination are used to the production.
      required:
      - name
      properties:
        id:
          type: integer
          x-stoplight:
            id: ug8qdyc4hycav
        name:
          type: string
          x-stoplight:
            id: c1gq165x130e3
        nom_contact:
          type: string
          x-stoplight:
            id: 71l21rtwv0pgs
        email:
          type: string
          x-stoplight:
            id: uwjgbntca0p4b
        telephone:
          type: string
          x-stoplight:
            id: 6usjuga93kh3u
        adresse:
          type: string
          x-stoplight:
            id: pk6hg913r8c84
        code_postal:
          type: string
          x-stoplight:
            id: y4kbk9czzm3qx
        ville:
          type: string
          x-stoplight:
            id: dh8rfunso7x9f
    Production_detail:
      title: Production_detail
      x-stoplight:
        id: zaarm3vbnxafb
      type: object
      x-examples:
        Example 1:
          product_id: 12345
          quantity: 3
        Example 2:
          recipe_id: 789
          quantity: 1
          type_id: 45
        Example 3:
          recipe_id: 900
          quantity: 1
      required:
      - quantity
      properties:
        product_id:
          type: integer
          x-stoplight:
            id: vqcz3fdn9odu4
          description: '*not needed if it''s a recipe which is added*'
        recipe_id:
          type: integer
          x-stoplight:
            id: ack99qqdpgp19
          description: '*not needed if it''s a product which is added*'
        quantity:
          type: integer
          x-stoplight:
            id: s9rqpowpzkcez
        type_id:
          type: integer
          x-stoplight:
            id: wfuk8ju4yjtfs
          description: "***optional***.\r\nthe type of the recipe. not used when it's a product which is added"
    Recipe_type:
      title: Recipe_type
      x-stoplight:
        id: knkx78hipgi8x
      type: object
      properties:
        id:
          type: integer
          x-stoplight:
            id: s98lprizo2xkg
        name:
          type: string
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~          x-stoplight:
            id: 7pgz2tco6gky8
      x-examples:
        Example 1:
          id: 1
          name: starter
        Example 2:
          id: 2
          name: main course
        Example 3:
          id: 3
          name: dessert
    Status:
      title: Status
      x-stoplight:
        id: eh1lpwliqd15r
      type: object
      properties:
        status:
          type: string
          x-stoplight:
            id: yfzy1sfuok759
        message:
          type: string
          x-stoplight:
            id: oe1cgizaqi4s4
      x-examples:
        Example 1:
          status: failure
          message: this production_id is unknown.
    Production:
      title: Production
      x-stoplight:
        id: 3ptftzqyfsiz1
      type: object
      x-examples:
        Example 1:
          id: '1'
          name: Production example 1
          date: 01-30-2024 19:30:00
      properties:
        id:
          type: integer
          x-stoplight:
            id: j8vq4uqei6n6s
        name:
          type: string
          x-stoplight:
            id: 8k2i2n17iej5z
        date:
          type: string
          x-stoplight:
            id: eb3msswrmsium
          pattern: MM-DD-YYYY HH24:MI:SS
          format: date-time
    lots-model:
      title: Lots-model
      x-stoplight:
        id: jz6ix9c5cp9l6
      type: object
      properties:
        id:
          type: integer
          x-stoplight:
            id: g7362277h202m
        date_lot:
          type: string
          x-stoplight:
            id: 4uckfm89mvlgt
          format: date
        recipe_id:
          type: integer
          x-stoplight:
            id: p19ec2lagi2wo
        quantity:
          type: integer
          x-stoplight:
            id: 6l72a8216b4hj
        unit:
          type: string
          x-stoplight:
            id: bgzhsdx6mig72
        responsible:
          type: string
          x-stoplight:
            id: emh634bvxxhuy
        date_dlc:
          type: string
          x-stoplight:
            id: d4yeuxkpz605k
          format: date
        allergens:
          type: string
          x-stoplight:
            id: plq1kop93xc0k
      x-examples:
        Example 1:
          id: 1
          date_lot: 01-30-2020
          recipe_id: 12345
          quantity: 30
          unit: Portion(s)
          responsible: Joe Banane
          date_dlc: 02-02-2020
          allergens: Anhydride & Sulfites, Crustacé, Fruit à coque, Gluten, Lait, Mollusque, Oeuf, Poisson
    Order-Model:
      description: A configuration for an order
      type: object
      title: Order
      properties:
        id_cash_register:
          type: number
        order_id:
          type: string
          minLength: 1
        order_date:
          type: string
          minLength: 1
        tickets:
          type: array
          uniqueItems: true
          minItems: 1
          items:
            type: object
            properties:
              ticket_id:
                type: string
                minLength: 1
              consumption_mode:
                type: number
              dishes:
                type: array
                uniqueItems: true
                minItems: 1
                items:
                  type: object
                  properties:
                    dish_id:
                      type: string
                      minLength: 1
                    dish_name:
                      type: string
                      minLength: 1
                    dish_price_excl_tax:
                      type: number
                    dish_origin_price_excl_tax:
                      type: number
                    dish_vat:
                      type: number
                    dish_canceled_reason:
                      type: number
                    dish_quantity:
                      type: number
                    dish_options:
                      type: array
                      items:
~'), q'~          x-stoplight:
            id: 7pgz2tco6gky8
      x-examples:
        Example 1:
          id: 1
          name: starter
        Example 2:
          id: 2
          name: main course
        Example 3:
          id: 3
          name: dessert
    Status:
      title: Status
      x-stoplight:
        id: eh1lpwliqd15r
      type: object
      properties:
        status:
          type: string
          x-stoplight:
            id: yfzy1sfuok759
        message:
          type: string
          x-stoplight:
            id: oe1cgizaqi4s4
      x-examples:
        Example 1:
          status: failure
          message: this production_id is unknown.
    Production:
      title: Production
      x-stoplight:
        id: 3ptftzqyfsiz1
      type: object
      x-examples:
        Example 1:
          id: '1'
          name: Production example 1
          date: 01-30-2024 19:30:00
      properties:
        id:
          type: integer
          x-stoplight:
            id: j8vq4uqei6n6s
        name:
          type: string
          x-stoplight:
            id: 8k2i2n17iej5z
        date:
          type: string
          x-stoplight:
            id: eb3msswrmsium
          pattern: MM-DD-YYYY HH24:MI:SS
          format: date-time
    lots-model:
      title: Lots-model
      x-stoplight:
        id: jz6ix9c5cp9l6
      type: object
      properties:
        id:
          type: integer
          x-stoplight:
            id: g7362277h202m
        date_lot:
          type: string
          x-stoplight:
            id: 4uckfm89mvlgt
          format: date
        recipe_id:
          type: integer
          x-stoplight:
            id: p19ec2lagi2wo
        quantity:
          type: integer
          x-stoplight:
            id: 6l72a8216b4hj
        unit:
          type: string
          x-stoplight:
            id: bgzhsdx6mig72
        responsible:
          type: string
          x-stoplight:
            id: emh634bvxxhuy
        date_dlc:
          type: string
          x-stoplight:
            id: d4yeuxkpz605k
          format: date
        allergens:
          type: string
          x-stoplight:
            id: plq1kop93xc0k
      x-examples:
        Example 1:
          id: 1
          date_lot: 01-30-2020
          recipe_id: 12345
          quantity: 30
          unit: Portion(s)
          responsible: Joe Banane
          date_dlc: 02-02-2020
          allergens: Anhydride & Sulfites, Crustacé, Fruit à coque, Gluten, Lait, Mollusque, Oeuf, Poisson
    Order-Model:
      description: A configuration for an order
      type: object
      title: Order
      properties:
        id_cash_register:
          type: number
        order_id:
          type: string
          minLength: 1
        order_date:
          type: string
          minLength: 1
        tickets:
          type: array
          uniqueItems: true
          minItems: 1
          items:
            type: object
            properties:
              ticket_id:
                type: string
                minLength: 1
              consumption_mode:
                type: number
              dishes:
                type: array
                uniqueItems: true
                minItems: 1
                items:
                  type: object
                  properties:
                    dish_id:
                      type: string
                      minLength: 1
                    dish_name:
                      type: string
                      minLength: 1
                    dish_price_excl_tax:
                      type: number
                    dish_origin_price_excl_tax:
                      type: number
                    dish_vat:
                      type: number
                    dish_canceled_reason:
                      type: number
                    dish_quantity:
                      type: number
                    dish_options:
                      type: array
                      items:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v1.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~                        type: object
                        properties:
                          option_id:
                            type: string
                          option_name:
                            type: string
                          option_quantity:
                            type: number
                          option_price_excl_tax:
                            type: number
                        required:
                        - option_id
                        - option_name
                        - option_quantity
                        - option_price_excl_tax
                  required:
                  - dish_id
                  - dish_name
                  - dish_price_excl_tax
                  - dish_quantity
              global_discounts:
                type: array
                uniqueItems: true
                minItems: 1
                items:
                  type: object
                  properties:
                    discount_name:
                      type: string
                      minLength: 1
                    discount_amount:
                      type: number
                  required:
                  - discount_amount
              global_charges:
                type: array
                uniqueItems: true
                minItems: 1
                items:
                  type: object
                  properties:
                    charge_name:
                      type: string
                      minLength: 1
                    charge_amount:
                      type: number
                  required:
                  - charge_amount
            required:
            - ticket_id
      required:
      - id_cash_register
      - order_id
      - order_date
      - tickets
    Error-Model:
      title: Error-Model
      type: object
      properties:
        message:
          type: string
      description: The error object you'll receive when something went wrong.
    Cash-Register-Model:
      title: Cash-Register-Model
      type: object
      properties:
        id:
          type: number
        name:
          type: string
      description: The error object you'll receive when something went wrong.
  parameters:
    Content-Type:
      name: Content-Type
      in: header
      required: true
      schema:
        type: string
        default: application/json
      description: Resource MIME
    Authorization:
      name: Authorization
      in: header
      required: true
      schema:
        type: string
        default: ' Bearer YOUR_ACCESS_TOKEN'
      description: Authorization Header
  securitySchemes:
    oauth2:
      type: oauth2
      description: Client obtained with /generate_client.
      flows:
        clientCredentials:
          tokenUrl: https://koustapp.com/ords/rest/oauth/token
          scopes: {}
    bearerToken:
      type: http
      scheme: bearer
      description: Paste an access token obtained from /oauth/token (valid 1 hour).
~'), q'~                        type: object
                        properties:
                          option_id:
                            type: string
                          option_name:
                            type: string
                          option_quantity:
                            type: number
                          option_price_excl_tax:
                            type: number
                        required:
                        - option_id
                        - option_name
                        - option_quantity
                        - option_price_excl_tax
                  required:
                  - dish_id
                  - dish_name
                  - dish_price_excl_tax
                  - dish_quantity
              global_discounts:
                type: array
                uniqueItems: true
                minItems: 1
                items:
                  type: object
                  properties:
                    discount_name:
                      type: string
                      minLength: 1
                    discount_amount:
                      type: number
                  required:
                  - discount_amount
              global_charges:
                type: array
                uniqueItems: true
                minItems: 1
                items:
                  type: object
                  properties:
                    charge_name:
                      type: string
                      minLength: 1
                    charge_amount:
                      type: number
                  required:
                  - charge_amount
            required:
            - ticket_id
      required:
      - id_cash_register
      - order_id
      - order_date
      - tickets
    Error-Model:
      title: Error-Model
      type: object
      properties:
        message:
          type: string
      description: The error object you'll receive when something went wrong.
    Cash-Register-Model:
      title: Cash-Register-Model
      type: object
      properties:
        id:
          type: number
        name:
          type: string
      description: The error object you'll receive when something went wrong.
  parameters:
    Content-Type:
      name: Content-Type
      in: header
      required: true
      schema:
        type: string
        default: application/json
      description: Resource MIME
    Authorization:
      name: Authorization
      in: header
      required: true
      schema:
        type: string
        default: ' Bearer YOUR_ACCESS_TOKEN'
      description: Authorization Header
  securitySchemes:
    oauth2:
      type: oauth2
      description: Client obtained with /generate_client.
      flows:
        clientCredentials:
          tokenUrl: https://koustapp.com/ords/rest/oauth/token
          scopes: {}
    bearerToken:
      type: http
      scheme: bearer
      description: Paste an access token obtained from /oauth/token (valid 1 hour).
~');
  COMMIT;
END;
/

-- koust_api_v2.openapi.yaml
BEGIN
  MERGE INTO api_docs d
  USING (SELECT 'koust_api_v2.openapi.yaml' AS nom FROM dual) s ON (d.nom = s.nom)
  WHEN MATCHED THEN UPDATE SET d.mime = 'application/yaml', d.texte = EMPTY_CLOB(), d.date_maj = SYSDATE
  WHEN NOT MATCHED THEN INSERT (nom, mime, texte) VALUES (s.nom, 'application/yaml', EMPTY_CLOB());
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~openapi: 3.0.3
info:
  title: Koust API v2 (user access)
  version: '2.0'
  description: |-
    Read access to a user's Koust data: sales, purchases, margins, top items and price
    comparison between establishments.

    **Two ways to access Koust APIs**

    | | Integration (v1) | Personal access (v2, this API) |
    |---|---|---|
    | For | A POS, a partner software, an in-house tool | A person: manager, controller, chef, or their AI assistant |
    | Identity | One client per establishment | One client per user |
    | Scope | The establishment | The user's establishments, or the whole group, according to their rights |

    **Rights**

    - Users with group access see every establishment of their group, price comparison included.
    - Other users see their own establishment(s) only; price comparison endpoints answer `403`.
    - A single restaurant is a group of one establishment: every endpoint works, price
      comparison simply returns nothing to compare.

    **Getting started**

    1. Create your personal client (once): `POST /public_authentication/generate_user_client`
       with your Koust username and password. Available to group managers and establishment
       administrators, on plans that include API access.
    2. Get an access token: `POST /oauth/token` with `grant_type=client_credentials` and
       HTTP Basic authentication (`client_id:client_secret`). Tokens expire after 1 hour.
    3. Call the endpoints with `Authorization: Bearer <access_token>`.

    **Conventions**

    - Amounts are excluding VAT, in the establishment's currency, given by the `currency`
      field of every response (for example €, MGA, XPF). Never assume euros.
    - Dates use `YYYY-MM-DD` and are inclusive. Default period: first day of the current
      month to today. The end of a period is capped to yesterday (last complete day);
      responses state the period actually used.
    - Every response includes the definitions of its indicators and alerts: read them
      rather than assuming a rule.
  contact:
    name: Koust Support
    email: contact@koust.fr
    url: 'https://koust.net/contact/'
  termsOfService: 'https://koust.net/conditions-generales-de-vente/'
servers:
  - url: 'https://koustapp.com/ords/rest/v2'
    description: API v2
security:
  - koustOAuth: []
  - bearerToken: []
tags:
  - name: Authentication
  - name: Performance
  - name: Purchases
  - name: Sales
  - name: Price comparison
  - name: Recipes
  - name: Suppliers
  - name: Supplier orders
  - name: Dashboard
  - name: Sales ratios
paths:
  /public_authentication/generate_user_client:
    servers:
      - url: 'https://koustapp.com/ords/rest'
    post:
      tags: [Authentication]
      summary: Create your personal client
      operationId: generate-user-client
      security: []
      description: |-
        Returns your personal `client_id` and `client_secret` (the same ones on every call),
        the scope of your access and the establishments you can query. Keep the secret
        private: it gives access to your data.
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [username, password]
              properties:
                username: { type: string }
                password: { type: string, format: password }
      responses:
        '200':
          description: Personal client
          content:
            application/json:
              example:
                client_id: 'Ab12Cd34Ef56..'
                client_secret: 'Gh78Ij90Kl12..'
                group_name: 'BARS TOULOUSE'
                scope: group
                sites:
                  - { groupid: 13310, name: COCO CLUB }
                  - { groupid: 12523, name: THE BLACK LION }
        '401': { $ref: '#/components/responses/Unauthorized' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /oauth/token:
    servers:
~'), q'~openapi: 3.0.3
info:
  title: Koust API v2 (user access)
  version: '2.0'
  description: |-
    Read access to a user's Koust data: sales, purchases, margins, top items and price
    comparison between establishments.

    **Two ways to access Koust APIs**

    | | Integration (v1) | Personal access (v2, this API) |
    |---|---|---|
    | For | A POS, a partner software, an in-house tool | A person: manager, controller, chef, or their AI assistant |
    | Identity | One client per establishment | One client per user |
    | Scope | The establishment | The user's establishments, or the whole group, according to their rights |

    **Rights**

    - Users with group access see every establishment of their group, price comparison included.
    - Other users see their own establishment(s) only; price comparison endpoints answer `403`.
    - A single restaurant is a group of one establishment: every endpoint works, price
      comparison simply returns nothing to compare.

    **Getting started**

    1. Create your personal client (once): `POST /public_authentication/generate_user_client`
       with your Koust username and password. Available to group managers and establishment
       administrators, on plans that include API access.
    2. Get an access token: `POST /oauth/token` with `grant_type=client_credentials` and
       HTTP Basic authentication (`client_id:client_secret`). Tokens expire after 1 hour.
    3. Call the endpoints with `Authorization: Bearer <access_token>`.

    **Conventions**

    - Amounts are excluding VAT, in the establishment's currency, given by the `currency`
      field of every response (for example €, MGA, XPF). Never assume euros.
    - Dates use `YYYY-MM-DD` and are inclusive. Default period: first day of the current
      month to today. The end of a period is capped to yesterday (last complete day);
      responses state the period actually used.
    - Every response includes the definitions of its indicators and alerts: read them
      rather than assuming a rule.
  contact:
    name: Koust Support
    email: contact@koust.fr
    url: 'https://koust.net/contact/'
  termsOfService: 'https://koust.net/conditions-generales-de-vente/'
servers:
  - url: 'https://koustapp.com/ords/rest/v2'
    description: API v2
security:
  - koustOAuth: []
  - bearerToken: []
tags:
  - name: Authentication
  - name: Performance
  - name: Purchases
  - name: Sales
  - name: Price comparison
  - name: Recipes
  - name: Suppliers
  - name: Supplier orders
  - name: Dashboard
  - name: Sales ratios
paths:
  /public_authentication/generate_user_client:
    servers:
      - url: 'https://koustapp.com/ords/rest'
    post:
      tags: [Authentication]
      summary: Create your personal client
      operationId: generate-user-client
      security: []
      description: |-
        Returns your personal `client_id` and `client_secret` (the same ones on every call),
        the scope of your access and the establishments you can query. Keep the secret
        private: it gives access to your data.
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [username, password]
              properties:
                username: { type: string }
                password: { type: string, format: password }
      responses:
        '200':
          description: Personal client
          content:
            application/json:
              example:
                client_id: 'Ab12Cd34Ef56..'
                client_secret: 'Gh78Ij90Kl12..'
                group_name: 'BARS TOULOUSE'
                scope: group
                sites:
                  - { groupid: 13310, name: COCO CLUB }
                  - { groupid: 12523, name: THE BLACK LION }
        '401': { $ref: '#/components/responses/Unauthorized' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /oauth/token:
    servers:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~      - url: 'https://koustapp.com/ords/rest'
    post:
      tags: [Authentication]
      summary: Get an access token
      operationId: get-token
      security: []
      description: Standard OAuth 2.0 client credentials flow. Use HTTP Basic authentication with your client_id and client_secret.
      requestBody:
        required: true
        content:
          application/x-www-form-urlencoded:
            schema:
              type: object
              required: [grant_type]
              properties:
                grant_type: { type: string, enum: [client_credentials] }
      responses:
        '200':
          description: Access token
          content:
            application/json:
              example: { access_token: '2ys6njd9OCmfsAv-fRKsdw', token_type: bearer, expires_in: 3600 }
        '401': { $ref: '#/components/responses/Unauthorized' }

  /sites:
    get:
      tags: [Performance]
      summary: List your establishments
      operationId: list-sites
      description: Establishments you can query, with their region. Use the `groupid` values as filters.
      responses:
        '200':
          description: Establishments
          content:
            application/json:
              example:
                group_id: 1001
                group: BARS TOULOUSE
                sites:
                  - { groupid: 12523, name: THE BLACK LION, region_id: 0, region: Sans région, pilot: true }
        '401': { $ref: '#/components/responses/Unauthorized' }
  /network:
    get:
      tags: [Performance]
      summary: Performance by establishment
      operationId: network
      description: |-
        Sales, purchases, purchases/sales ratio, purchase margin, covers, average ticket and
        sales trend versus the same period last year, by establishment, by region and in total.
        Each establishment carries `alerts` (defined in `definitions.alerts`).
        `purchases_check.incomplete = true` means purchase invoices of the period are not
        entered yet: purchase ratios and purchase alerts are not meaningful.
      parameters:
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
      responses:
        '200': { description: Performance, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /profit-centres/{groupid}:
    get:
      tags: [Performance]
      summary: Profit centres of an establishment
      operationId: profit-centres
      parameters:
        - { name: groupid, in: path, required: true, schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
      responses:
        '200': { description: Profit centres, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /top-purchases:
    get:
      tags: [Purchases]
      summary: Main purchased ingredients
      operationId: top-purchases
      description: |-
        Actual consumption valued at the last known price. Product sheets of different
        establishments are grouped: same product type (`key_type` CANON), otherwise same
        name and unit (NOM), otherwise the sheet alone (FICHE). Quantity and average price
        are given only when all grouped sheets share the same unit (`mixed_units` = false).
      parameters:
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Ingredients, content: { application/json: { schema: { type: object } } } }
~'), q'~      - url: 'https://koustapp.com/ords/rest'
    post:
      tags: [Authentication]
      summary: Get an access token
      operationId: get-token
      security: []
      description: Standard OAuth 2.0 client credentials flow. Use HTTP Basic authentication with your client_id and client_secret.
      requestBody:
        required: true
        content:
          application/x-www-form-urlencoded:
            schema:
              type: object
              required: [grant_type]
              properties:
                grant_type: { type: string, enum: [client_credentials] }
      responses:
        '200':
          description: Access token
          content:
            application/json:
              example: { access_token: '2ys6njd9OCmfsAv-fRKsdw', token_type: bearer, expires_in: 3600 }
        '401': { $ref: '#/components/responses/Unauthorized' }

  /sites:
    get:
      tags: [Performance]
      summary: List your establishments
      operationId: list-sites
      description: Establishments you can query, with their region. Use the `groupid` values as filters.
      responses:
        '200':
          description: Establishments
          content:
            application/json:
              example:
                group_id: 1001
                group: BARS TOULOUSE
                sites:
                  - { groupid: 12523, name: THE BLACK LION, region_id: 0, region: Sans région, pilot: true }
        '401': { $ref: '#/components/responses/Unauthorized' }
  /network:
    get:
      tags: [Performance]
      summary: Performance by establishment
      operationId: network
      description: |-
        Sales, purchases, purchases/sales ratio, purchase margin, covers, average ticket and
        sales trend versus the same period last year, by establishment, by region and in total.
        Each establishment carries `alerts` (defined in `definitions.alerts`).
        `purchases_check.incomplete = true` means purchase invoices of the period are not
        entered yet: purchase ratios and purchase alerts are not meaningful.
      parameters:
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
      responses:
        '200': { description: Performance, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /profit-centres/{groupid}:
    get:
      tags: [Performance]
      summary: Profit centres of an establishment
      operationId: profit-centres
      parameters:
        - { name: groupid, in: path, required: true, schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
      responses:
        '200': { description: Profit centres, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /top-purchases:
    get:
      tags: [Purchases]
      summary: Main purchased ingredients
      operationId: top-purchases
      description: |-
        Actual consumption valued at the last known price. Product sheets of different
        establishments are grouped: same product type (`key_type` CANON), otherwise same
        name and unit (NOM), otherwise the sheet alone (FICHE). Quantity and average price
        are given only when all grouped sheets share the same unit (`mixed_units` = false).
      parameters:
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Ingredients, content: { application/json: { schema: { type: object } } } }
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        '403': { $ref: '#/components/responses/Forbidden' }
  /ingredient-prices/{ingredient_id}:
    get:
      tags: [Purchases]
      summary: Purchase price of an ingredient by establishment
      operationId: ingredient-prices
      parameters:
        - { name: ingredient_id, in: path, required: true, description: '`ingredient_id` from /top-purchases (C52, N…, R…)', schema: { type: string } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
      responses:
        '200': { description: Prices, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /top-sales:
    get:
      tags: [Sales]
      summary: Top sold items
      operationId: top-sales
      description: |-
        Quantities, sales, theoretical cost and margin. Items are grouped on a common
        reference (PROD, PLAT, ART). `cost_missing = true`: no recipe attached, cost and
        margin are not computed (common for set menus); such items come last when sorting
        by margin.
      parameters:
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - { name: sort, in: query, schema: { type: string, enum: [sales, qty, margin], default: sales } }
        - $ref: '#/components/parameters/top'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
      responses:
        '200': { description: Items, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /price-comparison:
    get:
      tags: [Price comparison]
      summary: Savings summary (group access only)
      operationId: price-comparison
      description: |-
        Yearly savings if every establishment paid the best price already obtained in the
        group, based on invoices of the last 3 months. Split between identical products
        (`savings_identical_products`: same sheet or same name, a real price gap) and similar
        products (`savings_similar_products`: comparable products of the same size class,
        format, origin or quality may differ). `savings_to_confirm_per_year`: part depending
        on a product sheet to check.
      responses:
        '200': { description: Summary, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /price-gaps:
    get:
      tags: [Price comparison]
      summary: Products with price gaps (group access only)
      operationId: price-gaps
      parameters:
        - { name: search, in: query, schema: { type: string } }
        - { name: category, in: query, schema: { type: string } }
        - { name: type, in: query, description: 'P = common group sheet, C = similar products, N = same name', schema: { type: string, enum: [P, C, N] } }
        - { name: groupid, in: query, schema: { type: integer } }
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Products, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /price-gaps/{key}:
    get:
      tags: [Price comparison]
      summary: Price paid by each establishment for a product (group access only)
      operationId: price-gap-detail
      parameters:
        - { name: key, in: path, required: true, description: '`key` from /price-gaps or /price-comparison', schema: { type: string } }
      responses:
        '200': { description: Detail, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /sheets-to-check:
    get:
      tags: [Price comparison]
      summary: Product sheets to check (group access only)
      operationId: sheets-to-check
~'), q'~        '403': { $ref: '#/components/responses/Forbidden' }
  /ingredient-prices/{ingredient_id}:
    get:
      tags: [Purchases]
      summary: Purchase price of an ingredient by establishment
      operationId: ingredient-prices
      parameters:
        - { name: ingredient_id, in: path, required: true, description: '`ingredient_id` from /top-purchases (C52, N…, R…)', schema: { type: string } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
      responses:
        '200': { description: Prices, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /top-sales:
    get:
      tags: [Sales]
      summary: Top sold items
      operationId: top-sales
      description: |-
        Quantities, sales, theoretical cost and margin. Items are grouped on a common
        reference (PROD, PLAT, ART). `cost_missing = true`: no recipe attached, cost and
        margin are not computed (common for set menus); such items come last when sorting
        by margin.
      parameters:
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - { name: sort, in: query, schema: { type: string, enum: [sales, qty, margin], default: sales } }
        - $ref: '#/components/parameters/top'
        - $ref: '#/components/parameters/region'
        - $ref: '#/components/parameters/groupids'
      responses:
        '200': { description: Items, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /price-comparison:
    get:
      tags: [Price comparison]
      summary: Savings summary (group access only)
      operationId: price-comparison
      description: |-
        Yearly savings if every establishment paid the best price already obtained in the
        group, based on invoices of the last 3 months. Split between identical products
        (`savings_identical_products`: same sheet or same name, a real price gap) and similar
        products (`savings_similar_products`: comparable products of the same size class,
        format, origin or quality may differ). `savings_to_confirm_per_year`: part depending
        on a product sheet to check.
      responses:
        '200': { description: Summary, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /price-gaps:
    get:
      tags: [Price comparison]
      summary: Products with price gaps (group access only)
      operationId: price-gaps
      parameters:
        - { name: search, in: query, schema: { type: string } }
        - { name: category, in: query, schema: { type: string } }
        - { name: type, in: query, description: 'P = common group sheet, C = similar products, N = same name', schema: { type: string, enum: [P, C, N] } }
        - { name: groupid, in: query, schema: { type: integer } }
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Products, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /price-gaps/{key}:
    get:
      tags: [Price comparison]
      summary: Price paid by each establishment for a product (group access only)
      operationId: price-gap-detail
      parameters:
        - { name: key, in: path, required: true, description: '`key` from /price-gaps or /price-comparison', schema: { type: string } }
      responses:
        '200': { description: Detail, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }
  /sheets-to-check:
    get:
      tags: [Price comparison]
      summary: Product sheets to check (group access only)
      operationId: sheets-to-check
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~      description: Product sheets whose price cannot be compared reliably (unit or pack size probably wrong). Data corrections, not real price gaps.
      parameters:
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Sheets, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }

  /recipes:
    get:
      tags: [Recipes]
      summary: Recipes with cost, food cost and margin
      operationId: list-recipes
      description: |-
        Recipes (technical sheets) of one establishment. Per portion: selling price excluding
        VAT, material cost (`food_cost` = food ingredients, `other_cost` = packaging and other
        components), food cost %, gross margin and coefficient. Same calculation as the Koust
        application, at the last purchase price of each ingredient; sub-recipes are expanded.
        `cost_reliable = false` when some ingredients have no known price (counted as 0).
        `labour_cost` is given separately and is not included in the margin.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - { name: search, in: query, description: Text searched in the recipe name (accent-insensitive)., schema: { type: string } }
        - { name: category, in: query, description: Text searched in the category., schema: { type: string } }
        - { name: type, in: query, description: '`dishes` = recipes with a selling price, `preparations` = without, `all`.', schema: { type: string, enum: [dishes, preparations, all], default: dishes } }
        - { name: min_food_cost_pct, in: query, description: Only recipes whose food cost % is at least this value., schema: { type: number } }
        - { name: sort, in: query, schema: { type: string, enum: [food_cost_pct, margin, cost, name], default: food_cost_pct } }
        - { name: top, in: query, description: Number of recipes (1 to 500)., schema: { type: integer, minimum: 1, maximum: 500, default: 50 } }
      responses:
        '200': { description: Recipes, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /recipes/{id}:
    get:
      tags: [Recipes]
      summary: Cost breakdown of a recipe
      operationId: get-recipe
      description: |-
        Cost of one portion, ingredient by ingredient (sub-recipes expanded), from the most to
        the least expensive, with each ingredient's share of the cost (`share_of_cost_pct`);
        plus the first-level sub-recipes and their contribution.
      parameters:
        - { name: id, in: path, required: true, description: '`id` from /recipes', schema: { type: integer } }
      responses:
        '200': { description: Recipe, content: { application/json: { schema: { type: object } } } }
        '404': { description: Recipe not found or outside your establishments }

  /suppliers:
    get:
      tags: [Suppliers]
      summary: Suppliers of an establishment
      operationId: list-suppliers
      description: |-
        Suppliers with the amount invoiced over the period (excluding VAT), their share of
        purchases, number of invoices, last invoice date, referenced products, delivery days,
        lead time, free-delivery threshold and contact. Sorted by amount, largest first.
        `internal = true`: another establishment of the group (internal transfer), not an
        external supplier.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
~'), q'~      description: Product sheets whose price cannot be compared reliably (unit or pack size probably wrong). Data corrections, not real price gaps.
      parameters:
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Sheets, content: { application/json: { schema: { type: object } } } }
        '403': { $ref: '#/components/responses/Forbidden' }

  /recipes:
    get:
      tags: [Recipes]
      summary: Recipes with cost, food cost and margin
      operationId: list-recipes
      description: |-
        Recipes (technical sheets) of one establishment. Per portion: selling price excluding
        VAT, material cost (`food_cost` = food ingredients, `other_cost` = packaging and other
        components), food cost %, gross margin and coefficient. Same calculation as the Koust
        application, at the last purchase price of each ingredient; sub-recipes are expanded.
        `cost_reliable = false` when some ingredients have no known price (counted as 0).
        `labour_cost` is given separately and is not included in the margin.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - { name: search, in: query, description: Text searched in the recipe name (accent-insensitive)., schema: { type: string } }
        - { name: category, in: query, description: Text searched in the category., schema: { type: string } }
        - { name: type, in: query, description: '`dishes` = recipes with a selling price, `preparations` = without, `all`.', schema: { type: string, enum: [dishes, preparations, all], default: dishes } }
        - { name: min_food_cost_pct, in: query, description: Only recipes whose food cost % is at least this value., schema: { type: number } }
        - { name: sort, in: query, schema: { type: string, enum: [food_cost_pct, margin, cost, name], default: food_cost_pct } }
        - { name: top, in: query, description: Number of recipes (1 to 500)., schema: { type: integer, minimum: 1, maximum: 500, default: 50 } }
      responses:
        '200': { description: Recipes, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /recipes/{id}:
    get:
      tags: [Recipes]
      summary: Cost breakdown of a recipe
      operationId: get-recipe
      description: |-
        Cost of one portion, ingredient by ingredient (sub-recipes expanded), from the most to
        the least expensive, with each ingredient's share of the cost (`share_of_cost_pct`);
        plus the first-level sub-recipes and their contribution.
      parameters:
        - { name: id, in: path, required: true, description: '`id` from /recipes', schema: { type: integer } }
      responses:
        '200': { description: Recipe, content: { application/json: { schema: { type: object } } } }
        '404': { description: Recipe not found or outside your establishments }

  /suppliers:
    get:
      tags: [Suppliers]
      summary: Suppliers of an establishment
      operationId: list-suppliers
      description: |-
        Suppliers with the amount invoiced over the period (excluding VAT), their share of
        purchases, number of invoices, last invoice date, referenced products, delivery days,
        lead time, free-delivery threshold and contact. Sorted by amount, largest first.
        `internal = true`: another establishment of the group (internal transfer), not an
        external supplier.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        - { name: search, in: query, description: Text searched in the supplier name., schema: { type: string } }
        - { name: all, in: query, description: 'true = also suppliers with no invoice over the period.', schema: { type: boolean, default: false } }
      responses:
        '200': { description: Suppliers, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }

  /supplier-orders:
    get:
      tags: [Supplier orders]
      summary: Supplier orders of an establishment
      operationId: list-supplier-orders
      description: |-
        Orders whose planned delivery date is in the period, most recent first: supplier,
        status, email delivery status (`email_status`: opened, delivered, sent, error,
        partial_error), profit centre, number of lines, amount excluding VAT (supplier catalogue
        price, as in the Koust orders page), plus a count by status. Status: `draft`, `sent`, `error`
        (email delivery failed: the order probably did not reach the supplier), `central`,
        `production` (central kitchen), `received`. The amount is the ordered amount; the
        amount actually paid is the invoice.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - { name: date_to, in: query, description: 'End date, inclusive (YYYY-MM-DD). Default today; may be in the future.', schema: { type: string, format: date } }
        - { name: status, in: query, schema: { type: string, enum: [draft, sent, error, central, production, received] } }
        - { name: supplier_id, in: query, description: 'Supplier `id` from /suppliers.', schema: { type: integer } }
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Orders, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /supplier-orders/{id}:
    get:
      tags: [Supplier orders]
      summary: Detail of a supplier order
      operationId: get-supplier-order
      parameters:
        - { name: id, in: path, required: true, schema: { type: integer } }
      responses:
        '200': { description: Order, content: { application/json: { schema: { type: object } } } }
        '404': { description: Order not found or outside your establishments }

  /dashboard:
    get:
      tags: [Dashboard]
      summary: Dashboard of an establishment
      operationId: get-dashboard
      description: |-
        Same figures as the Koust dashboard: sales, purchases, theoretical cost (sales valued
        at the cost of the recipes), theoretical food cost %, margin, covers and average ticket,
        compared with the previous period of the same length; weekly figures, average sales
        by weekday, and monthly sales over 12 months compared with the previous year.

        **Read `reliability` before interpreting**: `invoices_status` KO or PARTIEL means
        missing invoices (do not interpret the purchases/sales ratio); `recipes_status` KO means
        recipes do not cover enough sales (theoretical cost is then absent); `sales_status` KO
        means sales are missing. Periods end yesterday.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - { name: period, in: query, schema: { type: string, enum: [4w, 13w, 26w, 12m], default: 4w } }
        - { name: profit_centre, in: query, description: Profit centre (default all)., schema: { type: integer } }
      responses:
~'), q'~        - { name: search, in: query, description: Text searched in the supplier name., schema: { type: string } }
        - { name: all, in: query, description: 'true = also suppliers with no invoice over the period.', schema: { type: boolean, default: false } }
      responses:
        '200': { description: Suppliers, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }

  /supplier-orders:
    get:
      tags: [Supplier orders]
      summary: Supplier orders of an establishment
      operationId: list-supplier-orders
      description: |-
        Orders whose planned delivery date is in the period, most recent first: supplier,
        status, email delivery status (`email_status`: opened, delivered, sent, error,
        partial_error), profit centre, number of lines, amount excluding VAT (supplier catalogue
        price, as in the Koust orders page), plus a count by status. Status: `draft`, `sent`, `error`
        (email delivery failed: the order probably did not reach the supplier), `central`,
        `production` (central kitchen), `received`. The amount is the ordered amount; the
        amount actually paid is the invoice.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - { name: date_to, in: query, description: 'End date, inclusive (YYYY-MM-DD). Default today; may be in the future.', schema: { type: string, format: date } }
        - { name: status, in: query, schema: { type: string, enum: [draft, sent, error, central, production, received] } }
        - { name: supplier_id, in: query, description: 'Supplier `id` from /suppliers.', schema: { type: integer } }
        - $ref: '#/components/parameters/top'
      responses:
        '200': { description: Orders, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }
  /supplier-orders/{id}:
    get:
      tags: [Supplier orders]
      summary: Detail of a supplier order
      operationId: get-supplier-order
      parameters:
        - { name: id, in: path, required: true, schema: { type: integer } }
      responses:
        '200': { description: Order, content: { application/json: { schema: { type: object } } } }
        '404': { description: Order not found or outside your establishments }

  /dashboard:
    get:
      tags: [Dashboard]
      summary: Dashboard of an establishment
      operationId: get-dashboard
      description: |-
        Same figures as the Koust dashboard: sales, purchases, theoretical cost (sales valued
        at the cost of the recipes), theoretical food cost %, margin, covers and average ticket,
        compared with the previous period of the same length; weekly figures, average sales
        by weekday, and monthly sales over 12 months compared with the previous year.

        **Read `reliability` before interpreting**: `invoices_status` KO or PARTIEL means
        missing invoices (do not interpret the purchases/sales ratio); `recipes_status` KO means
        recipes do not cover enough sales (theoretical cost is then absent); `sales_status` KO
        means sales are missing. Periods end yesterday.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - { name: period, in: query, schema: { type: string, enum: [4w, 13w, 26w, 12m], default: 4w } }
        - { name: profit_centre, in: query, description: Profit centre (default all)., schema: { type: integer } }
      responses:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~        '200': { description: Dashboard, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }

  /sales-ratios:
    get:
      tags: [Sales ratios]
      summary: Sales and theoretical cost by item and range
      operationId: get-sales-ratios
      description: |-
        Every item sold over the period (POS sales), with its range: quantity sold, sales
        excluding VAT, average price actually charged, POS price, theoretical unit and total cost,
        margin and cost %; period totals.

        **Theoretical cost of an item** = recipe cost per portion × number of portions of the item
        + last purchase price of the linked ingredient × its quantity, at the latest purchase prices.
        `link` tells how the item is linked (`recipe`, `product`, `recipe+product`, `none`); without
        a link, or linked to a deleted recipe (`deleted_recipe`), the cost is absent (not zero).
        `totals.cost_pct` only covers items with a cost. `totals` and `ranges` cover every item sold;
        `items` holds the first `top` items by `sort`.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - { name: range_id, in: query, description: Range filter (`range_id` from a previous response)., schema: { type: integer } }
        - { name: profit_centre, in: query, description: Profit centre (default all)., schema: { type: integer } }
        - { name: sort, in: query, description: 'Order of returned items: sales (default), cost_pct, margin, quantity, name.', schema: { type: string, enum: [sales, cost_pct, margin, quantity, name], default: sales } }
        - { name: top, in: query, description: 'Number of items returned (1 to 1000, default 50). totals and ranges always cover all items.', schema: { type: integer, default: 50 } }
      responses:
        '200': { description: 'Totals, summary by range, and the first items', content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }

components:
  securitySchemes:
    bearerToken:
      type: http
      scheme: bearer
      description: Paste an access token obtained from /oauth/token (valid 1 hour).
    koustOAuth:
      type: oauth2
      description: Personal client created with /public_authentication/generate_user_client.
      flows:
        clientCredentials:
          tokenUrl: 'https://koustapp.com/ords/rest/oauth/token'
          scopes: {}
  parameters:
    date_from:
      name: date_from
      in: query
      description: Start date, inclusive (YYYY-MM-DD). Default first day of the current month.
      schema: { type: string, format: date }
    date_to:
      name: date_to
      in: query
      description: End date, inclusive (YYYY-MM-DD). Capped to yesterday. Default today.
      schema: { type: string, format: date }
    region:
      name: region
      in: query
      description: Region filter (`region_id` from /sites, 0 = no region).
      schema: { type: integer }
    groupids:
      name: groupids
      in: query
      description: Comma-separated establishment ids (`groupid` from /sites). Must be among your establishments.
      schema: { type: string, example: '12523,13310' }
    top:
      name: top
      in: query
      description: Number of rows (1 to 200).
      schema: { type: integer, minimum: 1, maximum: 200, default: 20 }
  responses:
    BadRequest:
      description: Invalid parameter
      content: { application/json: { example: { error: 'Période invalide : date de fin postérieure au début, 400 jours maximum.' } } }
    Unauthorized:
~'), q'~        '200': { description: Dashboard, content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }

  /sales-ratios:
    get:
      tags: [Sales ratios]
      summary: Sales and theoretical cost by item and range
      operationId: get-sales-ratios
      description: |-
        Every item sold over the period (POS sales), with its range: quantity sold, sales
        excluding VAT, average price actually charged, POS price, theoretical unit and total cost,
        margin and cost %; period totals.

        **Theoretical cost of an item** = recipe cost per portion × number of portions of the item
        + last purchase price of the linked ingredient × its quantity, at the latest purchase prices.
        `link` tells how the item is linked (`recipe`, `product`, `recipe+product`, `none`); without
        a link, or linked to a deleted recipe (`deleted_recipe`), the cost is absent (not zero).
        `totals.cost_pct` only covers items with a cost. `totals` and `ranges` cover every item sold;
        `items` holds the first `top` items by `sort`.
      parameters:
        - { name: groupid, in: query, description: 'Establishment (`groupid` from /sites). Required if you can access several establishments.', schema: { type: integer } }
        - $ref: '#/components/parameters/date_from'
        - $ref: '#/components/parameters/date_to'
        - { name: range_id, in: query, description: Range filter (`range_id` from a previous response)., schema: { type: integer } }
        - { name: profit_centre, in: query, description: Profit centre (default all)., schema: { type: integer } }
        - { name: sort, in: query, description: 'Order of returned items: sales (default), cost_pct, margin, quantity, name.', schema: { type: string, enum: [sales, cost_pct, margin, quantity, name], default: sales } }
        - { name: top, in: query, description: 'Number of items returned (1 to 1000, default 50). totals and ranges always cover all items.', schema: { type: integer, default: 50 } }
      responses:
        '200': { description: 'Totals, summary by range, and the first items', content: { application/json: { schema: { type: object } } } }
        '400': { $ref: '#/components/responses/BadRequest' }
        '403': { $ref: '#/components/responses/Forbidden' }

components:
  securitySchemes:
    bearerToken:
      type: http
      scheme: bearer
      description: Paste an access token obtained from /oauth/token (valid 1 hour).
    koustOAuth:
      type: oauth2
      description: Personal client created with /public_authentication/generate_user_client.
      flows:
        clientCredentials:
          tokenUrl: 'https://koustapp.com/ords/rest/oauth/token'
          scopes: {}
  parameters:
    date_from:
      name: date_from
      in: query
      description: Start date, inclusive (YYYY-MM-DD). Default first day of the current month.
      schema: { type: string, format: date }
    date_to:
      name: date_to
      in: query
      description: End date, inclusive (YYYY-MM-DD). Capped to yesterday. Default today.
      schema: { type: string, format: date }
    region:
      name: region
      in: query
      description: Region filter (`region_id` from /sites, 0 = no region).
      schema: { type: integer }
    groupids:
      name: groupids
      in: query
      description: Comma-separated establishment ids (`groupid` from /sites). Must be among your establishments.
      schema: { type: string, example: '12523,13310' }
    top:
      name: top
      in: query
      description: Number of rows (1 to 200).
      schema: { type: integer, minimum: 1, maximum: 200, default: 20 }
  responses:
    BadRequest:
      description: Invalid parameter
      content: { application/json: { example: { error: 'Période invalide : date de fin postérieure au début, 400 jours maximum.' } } }
    Unauthorized:
~');
  COMMIT;
END;
/

DECLARE
  l CLOB;
BEGIN
  SELECT texte INTO l FROM api_docs WHERE nom = 'koust_api_v2.openapi.yaml' FOR UPDATE;
  dbms_lob.writeappend(l, LENGTH(q'~      description: Missing or invalid token, or wrong credentials
    Forbidden:
      description: Establishment outside your access, or group access required
      content: { application/json: { example: { error: 'Établissement 3 hors de vos établissements.' } } }
~'), q'~      description: Missing or invalid token, or wrong credentials
    Forbidden:
      description: Establishment outside your access, or group access required
      content: { application/json: { example: { error: 'Établissement 3 hors de vos établissements.' } } }
~');
  COMMIT;
END;
/
