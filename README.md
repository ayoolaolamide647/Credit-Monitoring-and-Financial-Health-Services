# Credit Monitoring and Financial Health Services

A comprehensive blockchain-based credit monitoring and financial health management system built with Clarity smart contracts.

## Overview

This system provides a decentralized platform for managing credit reports, tracking financial goals, monitoring financial health, and providing educational resources. All data is stored securely on the blockchain with user-controlled access permissions.

## Core Features

### 1. Credit Report Management (`credit-reports.clar`)
- Secure storage of credit report data
- Score tracking and historical analysis
- Access control and permission management
- Automated score updates and notifications

### 2. Financial Goal Tracking (`financial-goals.clar`)
- Goal creation and milestone tracking
- Progress monitoring and analytics
- Achievement rewards and incentives
- Deadline management and reminders

### 3. Financial Health Monitoring (`financial-health.clar`)
- Comprehensive health score calculation
- Risk assessment and analysis
- Improvement recommendation engine
- Trend analysis and reporting

### 4. Identity Protection (`identity-protection.clar`)
- Fraud detection and alert system
- Identity verification and monitoring
- Suspicious activity tracking
- Emergency response coordination

### 5. Financial Education (`financial-education.clar`)
- Educational content management
- Progress tracking and certification
- Personalized learning paths
- Achievement and reward system

## Architecture

The system consists of five independent smart contracts that work together to provide comprehensive financial health services:

\`\`\`
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│  Credit Reports │    │ Financial Goals │    │Financial Health │
│                 │    │                 │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
│                       │                       │
└───────────────────────┼───────────────────────┘
│
┌───────────────────────┼───────────────────────┐
│                       │                       │
┌─────────────────┐    ┌─────────────────┐
│Identity Protection│    │Financial Education│
│                 │    │                 │
└─────────────────┘    └─────────────────┘
\`\`\`

## Data Models

### Credit Report
- User ID (principal)
- Credit Score (uint)
- Report Date (uint)
- Payment History (uint)
- Credit Utilization (uint)
- Account Age (uint)
- Credit Mix (uint)
- New Credit (uint)

### Financial Goal
- Goal ID (uint)
- User ID (principal)
- Goal Type (string-ascii)
- Target Amount (uint)
- Current Amount (uint)
- Deadline (uint)
- Status (string-ascii)

### Health Metrics
- User ID (principal)
- Overall Score (uint)
- Debt-to-Income Ratio (uint)
- Emergency Fund Score (uint)
- Investment Score (uint)
- Last Updated (uint)

### Identity Alert
- Alert ID (uint)
- User ID (principal)
- Alert Type (string-ascii)
- Severity Level (uint)
- Description (string-ascii)
- Timestamp (uint)
- Status (string-ascii)

### Education Progress
- User ID (principal)
- Course ID (uint)
- Progress Percentage (uint)
- Completion Date (optional uint)
- Certification Earned (bool)

## Security Features

- **Access Control**: Only authorized users can access their own data
- **Data Integrity**: All financial data is cryptographically secured
- **Privacy Protection**: Sensitive information is properly encrypted
- **Audit Trail**: All transactions are logged and traceable
- **Permission Management**: Granular control over data sharing

## Getting Started

### Prerequisites
- Clarinet CLI installed
- Node.js and npm for testing
- Basic understanding of Clarity smart contracts

### Installation

1. Clone the repository
2. Install dependencies: `npm install`
3. Run tests: `npm test`
4. Deploy contracts: `clarinet deploy`

### Usage

Each contract provides specific functionality:

1. **Credit Reports**: Track and monitor credit scores
2. **Financial Goals**: Set and achieve financial objectives
3. **Health Monitoring**: Assess overall financial wellness
4. **Identity Protection**: Monitor for fraud and threats
5. **Education**: Learn and improve financial literacy

## Testing

The system includes comprehensive tests using Vitest:

\`\`\`bash
npm test                 # Run all tests
npm run test:credit     # Test credit report functionality
npm run test:goals      # Test financial goals
npm run test:health     # Test health monitoring
npm run test:identity   # Test identity protection
npm run test:education  # Test education system
\`\`\`

## API Reference

### Credit Reports Contract
- `add-credit-report`: Add new credit report
- `get-credit-score`: Retrieve current credit score
- `update-credit-score`: Update credit score
- `get-credit-history`: Get historical credit data

### Financial Goals Contract
- `create-goal`: Create new financial goal
- `update-goal-progress`: Update goal progress
- `complete-goal`: Mark goal as completed
- `get-user-goals`: Retrieve user's goals

### Financial Health Contract
- `calculate-health-score`: Calculate overall health score
- `update-health-metrics`: Update health metrics
- `get-health-report`: Generate health report
- `get-recommendations`: Get improvement suggestions

### Identity Protection Contract
- `create-alert`: Create security alert
- `resolve-alert`: Resolve security issue
- `get-active-alerts`: Get active alerts
- `update-alert-status`: Update alert status

### Financial Education Contract
- `enroll-course`: Enroll in education course
- `update-progress`: Update learning progress
- `complete-course`: Complete course
- `get-certifications`: Get earned certifications

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the GitHub repository.

