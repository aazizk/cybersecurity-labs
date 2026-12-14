# Videos

The book has a video course that follows it. The videos are in **chapter order**, so "Chapter 5" means the same thing in the book and in the video lists. Each chapter's labs are run on screen from this repository.

The book and the labs are complete on their own. The videos are an extra way to follow the same material.

**YouTube playlist:** [Cybersecurity from the Ground Up](https://www.youtube.com/playlist?list=PLdHZiz1jPvkw)

**Links:** each video's link is added below as it is published. A dash means it is not published yet.

## Chapter 1: Networking and the Web Protocol

Lab folder: `ch01-networking-and-web/`  
Labs: `http-status-codes`, `tls-capture`

| # | Title | Link |
|---|---|---|
| 1 | Networking Fundamentals Part 1: IP Addressing, CIDR, and Interfaces | — |
| 2 | Networking Fundamentals Part 2: local delivery vs routing | — |
| 3 | Networking Fundamentals Part 3: TCP, DNS, and the full request flow | — |
| 4 | HTTP Fundamentals: proving TLS matters with a packet capture | — |

## Chapter 2: Linux Security Basics

Lab folder: `ch02-linux-security-basics/`  
Labs: `cron-privesc-lab`

| # | Title | Link |
|---|---|---|
| 1 | Linux Fundamentals Part 1: permissions and the disguised-executable red flag | — |
| 2 | Linux Fundamentals Part 2: passwd, shadow, and process privilege | — |
| 3 | Linux Fundamentals Part 3: cron privilege escalation | — |

## Chapter 3: Reconnaissance and Enumeration

Lab folder: `ch03-reconnaissance-and-enumeration/`  
Labs: `recon-lab`, `enum-lab`

| # | Title | Link |
|---|---|---|
| 1 | Reconnaissance: passive recon and the "identical response" scan signal | — |
| 2 | Enumeration: Why a 403 and a 404 Can Look Identical | — |

## Chapter 4: Vulnerability Assessment

Lab folder: `ch04-vulnerability-assessment/`  
Labs: `nikto-lab`, `idor-lab`

| # | Title | Link |
|---|---|---|
| 1 | Vulnerability Assessment: CVSS Scoring, Scanner Mechanics, and Why "Patched" Banners Lie | — |
| 2 | Why a "clean" vulnerability scan can still miss a critical bug | — |
| 3 | Closing out vulnerability assessment: scoping, credentialed scanning, and report aggregation | — |

## Chapter 5: Injection and Cross-Site Scripting

Lab folder: `ch05-injection-and-xss/`  
Labs: `sqli-lab`, `xss-lab`

| # | Title | Link |
|---|---|---|
| 1 | SQL Injection: building, exploiting, and fixing a real login bypass | — |
| 2 | Cross-Site Scripting: Making the Victim's Own Browser Betray Them | — |

## Chapter 6: Request Forgery: CSRF and SSRF

Lab folder: `ch06-request-forgery/`  
Labs: `csrf-lab`, `ssrf-lab`

| # | Title | Link |
|---|---|---|
| 1 | CSRF: When the Victim's Own Browser Signs the Attacker's Check | — |
| 2 | SSRF: Making the Server Attack Itself | — |

## Chapter 7: Sessions and Their Defences

Lab folder: `ch07-sessions-and-their-defences/`  
Labs: `session-fixation-lab`, `cookie-theft-lab`, `samesite-lab`

| # | Title | Link |
|---|---|---|
| 1 | Session Hijacking via Session Fixation | — |
| 2 | Session Hijacking via XSS: Stealing a Cookie Instead of Stealing a Password | — |
| 3 | SameSite Cookies, CSRF Token Delivery, and Origin vs. Site | — |
| 4 | CEH Checkpoint #2: Stress-Testing Nine Days of Web Security Knowledge | — |

## Chapter 8: Identity and Credential Attacks

Lab folder: `ch08-identity-and-credential-attacks/`  
Labs: `dictionary-attack-lab`, `spray-lab`

| # | Title | Link |
|---|---|---|
| 1 | Authentication vs. Authorization, Privilege Escalation, and Credential Attacks | — |
| 2 | Dictionary Attacks, Exponential Backoff, and Why Password Spraying Still Wins | — |
| 3 | Password Spraying: How Attackers Beat Lockout Policies | — |
| 4 | CEH Checkpoint #3: Every Open Question, Closed | — |

## Chapter 9: Privilege Escalation

Lab: (uses the Chapter 2 lab)  
Labs: `cron-privesc-lab` again

| # | Title | Link |
|---|---|---|
| 1 | Root Shell From a World-Writable Cron Script | — |

## Chapter 10: Federated Identity

Lab: (no lab)  
Labs: concepts only

| # | Title | Link |
|---|---|---|
| 1 | AAA Framing and the SAML/OAuth/OIDC Mess | — |
| 2 | OAuth/OIDC: Fixing a Recurring Mistake, for Real This Time | — |

## Chapter 11: Cloud Fundamentals and Misconfigurations

Lab folder: `ch11-cloud-fundamentals-and-misconfigurations/`  
Labs: `bucket-private-lab`, `sg-audit-lab`

| # | Title | Link |
|---|---|---|
| 1 | Shared Responsibility Model + Real S3 Misconfiguration Lab | — |
| 2 | Cloud Misconfigurations: Security Groups & Exposed Secrets | — |

## Chapter 12: Cloud Identity and Access Management

Lab folder: `ch12-cloud-iam/`  
Labs: `iam-simulator-lab`

| # | Title | Link |
|---|---|---|
| 1 | AWS IAM: Users, Roles, and Policy Evaluation Logic | — |
| 2 | IAM Privilege Escalation: PassRole + CreateFunction | — |
| 3 | Phase 6 Wrap-Up + Phase 7 (Detection) Begins | — |

## Chapter 13: Detection

Lab folder: `ch13-detection/`  
Labs: `siem-rules-lab`

| # | Title | Link |
|---|---|---|
| 1 | SIEM Pipeline, Real Correlation, and Alert Triage | — |
| 2 | Writing a Real Detection Rule (And Watching It Cry Wolf) | — |
| 3 | CEH Checkpoint #4: The Strongest Core Showing Yet, and One Stubborn Repeat | — |
| 4 | Closing the IaaS/PaaS/SaaS Gap and Building a Sequence-Based SIEM Detection Rule | — |

## Chapter 14: The Incident Response Lifecycle and Evidence Handling

Lab folder: `ch14-ir-lifecycle-and-evidence/`  
Labs: `evidence-lab`

| # | Title | Link |
|---|---|---|
| 1 | Incident Response Lifecycle: Why "Pull the Plug" Is the Wrong First Instinct | — |
| 2 | Evidence Handling, Hashing, and Chain of Custody | — |

## Chapter 15: Classifying Incidents and Cleaning Up

Lab: (no lab)  
Labs: writing exercises

| # | Title | Link |
|---|---|---|
| 1 | Incident Classification and Severity Scoring | — |
| 2 | Respond to Planted Persistence (Real IR Lab) | — |
| 3 | Checkpoint #5: "Nothing found" doesn't mean nothing's there | — |

## Chapter 16: Findings, Executive Summaries and Reports

Lab: (no lab)  
Labs: writing exercises

| # | Title | Link |
|---|---|---|
| 1 | Telling the Story of an Incident: Reports, Timelines, and Honest Timestamps | — |
| 2 | Writing a Finding: Say Only What You Can Prove | — |
| 3 | Telling the Boss: Executive Summaries and the Fix You Haven't Proved | — |
| 4 | Writing the stolen-key report: verify every claim with a check that can fail | — |
| 5 | Checkpoint: Six Report Mistakes Even Careful People Make | — |

## Notes

- Chapter 9 reuses the Chapter 2 lab. Chapters 10, 15 and 16 have no code.
- The Chapter 13 video on the sequence-based detection rule also closes the cloud-service-model topic from Chapter 11.
- If a video and the book disagree, the book and this repository are correct. Please open an issue so it can be fixed.
