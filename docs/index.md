# angular7

## Overview

test

## Technology Stack

- **Framework:** Angular 18
- **Database:** Mysql
- **Database Name:** testdb7
- **Secrets Management:** HashiCorp Vault
- **Vault Address:** http://localhost:8200

## Getting Started

### Prerequisites

- Node.js 18.x or later
- npm or yarn

### Installation

```bash
npm install
```

### Development

```bash
npm start
```

The application will be available at http://localhost:4200

## Project Structure

```
├── src/
│   ├── app/
│   │   ├── components/
│   │   └── services/
│   └── environments/
├── angular.json
├── package.json
└── README.md
```

## Configuration

### Environment Variables

Copy `.env.example` to `.env` and configure:

#### Database
- `DB_HOST`: Database host
- `DB_PORT`: Database port
- `DB_NAME`: Database name
- `DB_USER`: Database username
- `DB_PASSWORD`: Database password

#### Vault
- `VAULT_ADDR`: Vault server address
- `VAULT_TOKEN`: Vault access token

## Building

```bash
npm run build
```

## Testing

```bash
npm test
```

## Deployment

### Docker

```bash
docker build -t angular7 .
docker run -p 80:80 angular7
```

## Links

- [Repository](https://github.com/tossapol-rit/angular7)
- [CI/CD Pipeline](https://github.com/tossapol-rit/angular7/actions)
