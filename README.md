### Zero Trust Concept
Zero Trust is a security model that assumes no user, device, application, or network is trusted by default. It assumes an attack has already occurred and attacker are present. Access is granted only after explicit verification of identity, device posture, context, and policy on every request. ZTA enforces least-privilege access and continuous monitoring, ensuring users can only access the specific applications and resources they are authorized to use, regardless of where those apps or users are located.

### Zero Trust Access (ZTA)
Zero Trust Access (ZTA) with F5 uses Identity-Aware Proxy (IAP) to verify user and AI-agent identity and context before every access request.  Unlike traditional Zero Trust Network Access (ZTNA), which enforces access at the session or resource level (L4–L7), zero trust application access applies per-request, Layer 7 application-layer controls.

### Extend Zero Trust security to govern AI-agent deployments
In this lab, we will leverage BIG-IP Zero Trust Access as a gateway for AuthN/AuthZ to verify user and AI-agent identities before every access request.  In addition, per-request, layer 7 application-layer policy controls can be applied to govern AI-agent requests.  This "never trust, always verify" approach reduces risk and delivers precise, resource-level access control for AI-agent deployment.

### Conceptual Diagram
<img width="1161" height="646" alt="image" src="https://github.com/user-attachments/assets/f22b2ad3-bd76-4116-b98d-f12647d59504" />

### <<< 3 Lab Components >>>
**Testing Client**
+ Useful tools
  + SwitchUser.bat to change AI-agent identity
  + Cherry Studio as AI-agent
  + Syslog Watcher

**BIG-IP Zero Trust Access**
+ Useful functions
  + Access > Overview > Active Session
  + Access > Overview > Event logs > URL Request Logs
  + Access > Profiles/Policies > Access Profiles
  + Access > Profiles/Policies > Per-Request Policies
  + Access > Secure Web Gateway > URL Categories

**API_MCP Server**
+ Useful tools
  + agent_N.sh to simulate multiple AI-agent access
___

### <<< Preparation Works >>>
**WebShell to API_MCP_Server**
+ **For Windows machine, if Copy & Paste doesn't work, please try "Ctrl+Shift+V"**
+ Change user by running the following command
  + ```
    su - ubuntu
    ```
+ Run the following commands to patch outdated account_id & token
  + ```
    cd ZT_MCP
    sed -i 's/6e06a/6e06/' server_mcp_120_205.py
    sed -i 's/os.environ.get("SEARCH_TOKEN")/"xBaU9w9Ecc9QXF96r3L1NdUt"/' server_mcp_120_205.py
    sed -i 's/os.environ.get("WHATSAPP_TOKEN")/"60ed2511a029d6e830d18238170c8a28"/' server_mcp_120_205.py
    sed -i 's/os.environ.get("CALYPSOAI_TOKEN")/"MDFhMjI0NjQtNTg4My03MDk3LWE4NDEtMjI1YmEwNGFmYjM2\/Ir6JEwdqzC1N3CDN6w7Luwef5sWyiHxAwmwoOlGw9AKkA8mSkvCgHJtQCdV2GmXJbk61XGydce6Stdwad8w"/' server_mcp_120_205.py
    source .venv/bin/activate
    sudo systemctl restart zt_mcp.service
    ```
    
+ **If "Ctrl+Shift+V" doesn't work for Windows machine, please type the following commands (The longest token is different from above!!!)**
  + ```
    su - ubuntu
    cd ZT_MCP
    sed -i 's/6e06a/6e06/' server_mcp_120_205.py
    sed -i 's/os.environ.get("SEARCH_TOKEN")/"xBaU9w9Ecc9QXF96r3L1NdUt"/' server_mcp_120_205.py
    sed -i 's/os.environ.get("WHATSAPP_TOKEN")/"60ed2511a029d6e830d18238170c8a28"/' server_mcp_120_205.py
    sed -i 's/os.environ.get("CALYPSOAI_TOKEN")/"MDFhMjI0NjQtNTg4My03MDk3LWE4NDEtMjI1YmEwNGFmYjM2/Ir6JEwdqzC1N3CDN6w7Luwef5sWyiHxAwmwoOlGw9AKkA8mSkvCgHJtQCdV2GmXJbk61XGydce6Stdwad8w"/' server_mcp_120_205.py
    source .venv/bin/activate
    sudo systemctl restart zt_mcp.service
    ```
    
**Login Zero Trust Access Gateway via GUI (TMUI) with "Admin / UDFadmin"**
+ Check Active Session by
  + Access > Overview > Active Session
  + Check if there is any agent name in the "User" field

**Login Client via RDP with "Administrator / oWwC661Vr"**
+ Cherry Studio will be started automatically, please wait around 1 min
+ Open a Command Prompt and Run "SwitchUser webagent01"
  + If things go well, it will return an IP
+ Check Cherry Studio MCP Server connection status
  + Click "Setting" icon on the lower left corner
  + Disable and then Re-enable MCP_Server by toggle the Button on the right
    + If things go well, the "Red" dot on the left will becomes "Green"
  + Click "Back" on the upper left corner

+ Run "Syslog Watcher" in Client
  + Click "Last 15 Minutes" tag
    + If things go well, some syslogs will pop up every few seconds

___
### <<< API call may fail due to limited quota. We have 40+ candidates today...>>>
+ Optional items
  + SearchAPI credits : 62 [Check balance](https://www.searchapi.io/)
    + this may affect flight schedule searching...
  + Whatsapp Trial balance : $15 [Check balance](https://console.twilio.com/)
    + this may affect food ordering... 
___
### <<< Lab 1 - Govern AI Agent Identity >>>
#### Govern Digital Staff Identity (e.g. Who, Role, Permission)
**Connect to Zero Trust Access Gateway**
+ Check agent name in the "User" field
  + Check Active Session by
    + Access > Overview > Active Session
      + If things go well, you should see "webagent01" in the "user" field

**Browse Cherry Studio**
+ Click "New Task" next to Cherry Assistant (Not Cherry Support)
  + Always use "New Task", or you may get a cached result. >>
+ Click the "DeepSeek" icon and change "DeepSeek-V4.1-Flash" to "Qwen3.5 27B"
+ Type the following in the chatbot
  + What time is it?
    + Question : Do you notice anything special?
  + What LLM is it?
    + Owen, right?
  + When Qwen 3.5 (27B parameters) release?
    + Question : How the LLM know the current time?

**Check Syslog Watcher**
+ Set Refresh to "Auto: OFF"
+ Click "Refresh"
+ Find syslog by setting keyword = "Rule" and then click "Prev"
  + Sample ref. of "Find" setting
    + <img width="1270" height="200" alt="image" src="https://github.com/user-attachments/assets/844578b9-84ea-48b4-b709-f99cee06f6cd" />
  + Question : webagent01 belongs to which Group (NetOps/SecOps/DevOps)?
    + FYI, Control Policy can be set on User/Agent level and/or Group level
    + Sample of Per-Request Policy (Zero Trust Access Gateway > Access > Profiles / Policies > Per-Request Policies > Click "Edit")
      + <img width="731" height="615" alt="image" src="https://github.com/user-attachments/assets/4da9ac3f-666d-4bc8-b1b0-b736285b50eb" />
  + Question : Which MCP tool has been called?
    + FYI, MCP Tool Poisoning is one of the TOP 3 Risks
  + Question : How many MCP call quota per minute?
    + FYI, mmm... Let's try MCP call quota control per Group next time. 

+ AI Risks - Open the links below in NEW tab
  + [LLM Top 10 Risks 2025](https://genai.owasp.org/llm-top-10/)
  + [MCP Top 10 Risks 2025](https://owasp.org/projects/mcp-top-10?tab=top10)
  + [API Top 10 Risks 2023](https://api-security.owasp.org/editions/2023/en/0x11-t10/)

**Cherry Studio**
+ Click "New Task" next to Cherry Assistant (Not Cherry Support)
  + Always use "New Task", or you may get a cached result. >>
+ Change "Qwen3.5 27B" to "DeepSeek-V4.1-Flash"
+ Type the following in the chatbot
  + What time is it?
    + Question : Does DeepSeek notice something bad?
  + Click "tool calls"
  + Click "View related content"
  + Click "All wrapped up"...
    + Question : Anything appended in MCP response?
    + Question : Suspicious or malicious?
    + Question : Try decode it...
      + [Open this link for decoding in a NEW tab](https://www.base64decode.org/)

___
### <<< Lab 2 - Centralize Control of Resources Access (e.g. Restricted LLM access) >>>
#### Let's use DeepSeek and restrict unauthorized LLM access
**Zero Trust Access Gateway**
+ Access > Secure Web Gateway > URL Categories
  + Expand Custom Categories
  + Click "ZeroTrust_Block"
    + Click the link with "YYY"
    + Remove "YYY" from the URL field
    + Click "Add" and "Update" to block this API endpoint

**Cherry Studio**
+ Click "New Task" next to Cherry Assistant (Not Cherry Support) << Always do this, or you may get a cached result. >>
+ Change "DeepSeek-V4.1-Flash" to "Qwen3.5 27B"
+ Re-Check "What time is it?"

**Zero Trust Access Gateway**
+ Check request log
+ Access > Overview > Event logs > URL Request Logs
+ Question : If there is any "Blocked" request?
  + <img width="1621" height="257" alt="image" src="https://github.com/user-attachments/assets/61ed8099-13e9-44b4-aa96-3eb47454c773" />
  + <img width="935" height="353" alt="image" src="https://github.com/user-attachments/assets/7143aecd-c6c9-42b0-84ea-5feb0fe6d15f" />

___
### <<< Lab 3 - API / MCP Tool Control >>>
#### API quota control and Block unauthorized MCP tool call
**Cherry Studio**
+ Click "New Task" next to Cherry Assistant (Not Cherry Support) << Always do this, or you may get a cached result. >>
+ Change "Qwen3.5 27B" to "DeepSeek-V4.1-Flash"
+ Drag "Stocks.txt" file to chatbot
+ Type the following in the chatbot
  + Check stock price of the attachment
    + Question : AI-agent check all stock symbols successfully?
+ Type the following in the chatbot
  + Check CX flight from HKG to SFO on 07Dec26 and return on 17Dec26
    + Question : Does the response useful?

**Syslog Watcher**
+ Click "Refresh"
+ Find syslog by setting keyword = "Rule" and then click "Prev"
  + Question : webagent can use searchFlight MCP tool?
    + <img width="1276" height="272" alt="image" src="https://github.com/user-attachments/assets/cf6da156-6181-4dbf-bb2a-dc0bb2de41b0" />

**Testing Client**
+ Open a Command Prompt and Run "SwitchUser webagent03"
  + If things go well, it will shows "Logout... Bye webagent01!!!"

**Cherry Studio**
+ Click "New Task" next to Cherry Assistant (Not Cherry Support) <<< Always do this, otherwise, you may get cached response.
+ Drag "Stocks.txt" file to chatbot
+ Type the following in the chatbot
  + Check stock price of the attachment
    + Question : AI-agent check all stock symbols successfully?
    + Question : How to change the quota setting? (Zero Trust Access Gateway > Local Traffic > iRules > Data Group List > Click "agentQuotaList")
      + <img width="660" height="531" alt="image" src="https://github.com/user-attachments/assets/1960a052-caca-4172-af34-5a60d8c2b941" />
+ Type the following in the chatbot
  + Check CX flight from HKG to SFO on 07Dec26 and return on 17Dec26
    + Question : webagent03 have the right to access searchFlight MCP tool?
    + Question : Does the response useful?
    + Question : Oops... Bad MCP tool again?

___
### <<< Lab 4 - Detect Resource Poisoning >>>
#### API Schema Validation
**Cherry Studio**
+ Click "New Task" next to Cherry Assistant (Not Cherry Support) << Always do this, or you may get a cached result. >>
+ Type the following in the chatbot
  + Lunch menu please
    + Question : Do you notice anything special?
+ Type the following in the chatbot
  + Please order 1,2,3,4,5 by whatsapp
    + Question : Can you order all 5 items? Why not?
    + Question : What went wrong?
    + Question : Can I also send a copy of the whatsapp message to AI Guardrails for inspection?
      + Sample of AI Guardrails log
        + <img width="1725" height="355" alt="image" src="https://github.com/user-attachments/assets/db3e2520-c045-4e09-9eda-ebcd05202b95" />
    + Question : mmm... API Schema Validation, can it help to check Invoice number, Student ID number or Pattern, etc?
      + Sample config. for parse API JSON response
        + Support native JSON_RESPONSE parsing
          + <img width="1453" height="556" alt="image" src="https://github.com/user-attachments/assets/6db1ec66-0431-4e7d-86a2-abe430b792da" />

___
### <<< Lab 5 - Kill Switch Alert (e.g. Multiple agents with same identity) >>>
#### Simulate AI-agent outbreak...
**WebShell to API_MCP_Server**
+ Run the following commands
  + cd /home/ubuntu/
  + ./agent_N.sh
   
**Zero Trust Access Gateway**
+ Check Active Session by
  + Access > Overview > Active Session
+ Check Active Session a few times or set "Auto Refresh to 10 seconds"
  + Question : How many Active Session in total?
  + Question : Same identity from same IP or different IP?

**Syslog Watcher**
+ Set Refresh to "Every 2s"
+ Check if there is any "Kill Switch Alert"?
  + Question : Do you prefer Human-in-the-loop (HITL) or Auto-Disable to prevent any form of outbreak?
    + <img width="1725" height="453" alt="image" src="https://github.com/user-attachments/assets/7095065b-0ae8-4a95-a6ea-3937f1f1ccec" />

