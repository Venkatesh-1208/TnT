# Security Exception & Deviation Register

| Exception ID | Application / Env | Control / Benchmark Ref | Deviation Description | Risk Rating | Compensating Controls | Accountable Owner | Approval Date | Review / Expiry Date | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| EXC-0001 | `example-dev` | CIS AKS Private API | Example: Public API server restricted to corporate IP CIDRs during initial setup | Low | `authorized_ip_ranges` + Entra ID + PIM + WAF | Platform Owner | YYYY-MM-DD | YYYY-MM-DD | Template |
