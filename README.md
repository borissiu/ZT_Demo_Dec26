### Zero Trust Architecture
Zero Trust Architecture is a security model that assumes no user, device, application, or network is trusted by default. It assumes an attack has already occurred and attacker are present. Access is granted only after explicit verification of identity, device posture, context, and policy on every request. ZTA enforces least-privilege access and continuous monitoring, ensuring users can only access the specific applications and resources they are authorized to use, regardless of where those apps or users are located.

### Zero Trust Access 
Zero trust application access with F5 uses Identity-Aware Proxy (IAP) to verify user and AI-agent identity and context before every access request.  Unlike traditional Zero Trust Network Access (ZTNA), which enforces access at the session or resource level (L4–L7), zero trust application access applies per-request, Layer 7 application-layer controls.

### Extend Zero Trust security to govern AI-agent deployments
In this lab, we will leverage BIG-IP Zero Trust Access as a gateway for AuthN/AuthZ to verify user and AI-agent identities before every access request.  In addition, per-request, layer 7 application-layer policy controls can be applied to govern AI-agent requests.  This "never trust, always verify" approach reduces risk and delivers precise, resource-level access control for AI-agent deployment.

### Lab 1 - Authentication & Authorization

### Lab 2 - Per-Request Access Policy and Logging

### Lab 3 - Rate limiting AI-agent 

### Lab 4 - 

### Lab 5 - 
