# Precious Metals and Gemstone Authentication System

A comprehensive blockchain-based authentication and tracking system for precious metals and gemstones, built on the Stacks blockchain using Clarity smart contracts.

## Overview

This system provides end-to-end tracking and verification for precious metals and gemstones from mine to market, ensuring ethical sourcing, quality control, and transparent pricing.

## Core Features

### 1. Asset Registry (`asset-registry.clar`)
- Register precious metals and gemstones with unique identifiers
- Track ownership and basic asset information
- Manage asset transfers and ownership changes

### 2. Provenance Tracker (`provenance-tracker.clar`)
- Complete supply chain event logging
- Mine-to-market tracking with timestamps
- Immutable audit trail for regulatory compliance

### 3. Quality Controller (`quality-controller.clar`)
- Professional assessment and certification management
- Quality ratings and grading standards
- Certification authority verification

### 4. Market Coordinator (`market-coordinator.clar`)
- Asset listing and pricing mechanisms
- Fair trade premium calculations
- Market access coordination for small-scale miners

### 5. Ethics Verifier (`ethics-verifier.clar`)
- Conflict-free sourcing verification
- Ethical mining compliance tracking
- Support for artisanal mining cooperatives

## System Architecture

The system consists of five interconnected smart contracts that work together to provide comprehensive tracking and verification:

\`\`\`
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│  Asset Registry │────│Provenance Track │────│Quality Control │
└─────────────────┘    └─────────────────┘    └─────────────────┘
│                       │                       │
└───────────────────────┼───────────────────────┘
│
┌─────────────────┐    ┌─────────────────┐
│Market Coordinator│────│Ethics Verifier │
└─────────────────┘    └─────────────────┘
\`\`\`

## Key Benefits

- **Transparency**: Complete visibility into the supply chain
- **Ethical Sourcing**: Verification of conflict-free and ethical mining practices
- **Quality Assurance**: Professional certification and grading
- **Fair Trade**: Support for artisanal miners and cooperatives
- **Regulatory Compliance**: Immutable audit trails for authorities

## Getting Started

### Prerequisites
- Clarinet CLI installed
- Node.js and npm for testing
- Stacks wallet for deployment

### Installation
\`\`\`bash
git clone <repository-url>
cd precious-metals-auth
npm install
\`\`\`

### Testing
\`\`\`bash
npm test
\`\`\`

### Deployment
\`\`\`bash
clarinet deploy
\`\`\`

## Contract Interactions

### Registering an Asset
```clarity
(contract-call? .asset-registry register-asset 
  "GOLD-001" 
  "gold" 
  u1000 
  "24k gold bar from certified mine")
