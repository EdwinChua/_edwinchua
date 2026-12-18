---
name: acc-landing-zone-facts
description: "A*CC (A*STAR Computing Cloud) AWS landing zone — SSO profile `acc`, account 406982184189, measured SCP guardrails (region lock, no VPC/IGW, EC2 tag rule, no IdC) and central ingress/egress model, probed 2026-12-18"
metadata:
  node_type: memory
  type: reference
  originSessionId: 583f57ef-fdd4-4271-8220-634768ba1fa0
  modified: 2026-12-18T03:22:50.819Z
---

A*CC = A*STAR's Control Tower landing zone (org o-hopidd8fka, mgmt 236076207362, network 238844450128, log archive 439290899352). SSO start URL https://astarsso.awsapps.com/start (sso-session `acc`, profile `acc`, role AWSAdministratorAccess). Our workload account: 406982184189 "ACC-SIMTech-ADVISE-Platform-Workload".

Measured 2026-12-18 by live probes (SCP text itself is unreadable from the member):
- **p-b4mditox region lock**: only ap-southeast-1 for regional services; global ones (CloudFront, ACM/WAF in us-east-1, Route 53, IAM) exempt; even *reads* of us-east-1 Lambda/Logs denied → Lambda@Edge impossible. Bedrock `global.` inference profile still works.
- **p-5cu7opzk**: no CreateVpc / IGW / egress-only IGW; Identity Center (sso:*) denied in member. Vended VPC 10.17.188.0/24 as 3×/28 private subnets, 0/0 → central TGW. Internet-facing ALB/NLB impossible.
- **p-e549vukq**: ec2:RunInstances needs tags `env` ∈ {dev,qa,pre-prod,prod} + `entity` on instance and volume (breaks untagged Elastic Beanstalk/ASG launches). EB fix VERIFIED 2026-12-18: env-level tags are NOT enough (still 403 on launch template); add `.ebextensions` overriding `AWSEBEC2LaunchTemplate` (`Type: AWS::EC2::LaunchTemplate`) with LaunchTemplateData.TagSpecifications for instance+volume → internal load-balanced env went Green.
- **p-iuuwepqk**: reserves aws-controltower-*/AWSControlTower*/stacksets-exec-* role names.
- Egress: central NAT (13.213.247.235), open ports, NO TLS decryption, port 25 blocked. Ingress: only via central ALB/NLB (prefix lists AWS-Central-Ingress 10.17.216.0/21, AWS-Central-ALB 10.17.219.0/24); A*STAR public-IP prefix list hints central ingress may be A*STAR-only — unconfirmed.
- Allowed: public serverless endpoints (CloudFront, API GW, Function URL AuthType NONE, Amplify, public S3, Cognito managed login), IAM users/keys, github.com OIDC (landing zone ships a GHES `ghes.a-star.edu.sg` provider), unencrypted RDS, force_ssl=0.
- Detective: Security Hub FSBP + CIS 5.0 + NIST 800-171, Inspector continuous ECR scanning, Wiz, FMS admin = network acct. Org backup policy backs up anything tagged env=prod/test to central vaults.

Context: the plan is a wholesale move of our ADVISE org's accounts into A*CC, then enforce SCPs once compliant. Use AWS Organizations direct account transfer (Nov 2025) for members; sis-admin (mgmt) moves last. Full write-up: shared doc https://claude.ai/artifact/4pvoRQTh7UyH4eMeJiCkfa and vault note `aws/A-CC Migration - Measured Findings.md` (replaced the desk-based ingress/egress note, which the user said to ignore). See [[aws-sso-advise-profiles]], [[dsae-aws-knowledge-vault]].

Decision 2026-12-18: Green Compass gets its own databases (off `lcav2-production`), retiring the GC↔LCA VPC peering `pcx-0a696628339fc76e8` before the move, so no cross-account Transit Gateway route is needed. The TGW question was dropped from the A*CC email. Once done, `lcav2-production`'s force_ssl=0 may be revisitable (see [[lcav2-production-pg17-force-ssl]]).
