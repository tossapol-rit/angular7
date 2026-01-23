# angular7

test

## Technology Stack

- **Angular Version:** 18
- **Database:** Mysql
- **Secrets Management:** HashiCorp Vault

## Getting Started

### Prerequisites

- Node.js (18.x or later)
- Angular CLI

### Installation

1. Clone the repository:
```bash
git clone https://github.com/tossapol-rit/angular7.git
cd angular7
```

2. Copy environment file:
```bash
cp .env.example .env
```

3. Install dependencies:
```bash
npm install
```

4. Configure database in `.env` file
5. **Initialize Vault secrets (IMPORTANT - Run this manually):**
```bash
chmod +x vault-init.sh
./vault-init.sh
```

**Note:** The GitHub Actions workflow will fail because Vault is running locally (localhost:8200).
GitHub Actions cannot access your local Vault. Always run `vault-init.sh` manually on your machine.

### Development Server

```bash
npm start
```

Navigate to `http://localhost:4200/`

## Vault Configuration

This application uses HashiCorp Vault for secrets management.

### Initial Secrets

No initial secrets were configured. You can add secrets manually:
```bash
export VAULT_ADDR=http://localhost:8200
export VAULT_TOKEN=
vault kv put secret/apps/angular7 key=value
```

### Setup

1. Configure Vault connection in `.env`:
```bash
VAULT_ADDR=http://localhost:8200
VAULT_TOKEN=
```

2. Vault secrets path: `secret/data/apps/angular7`

### Usage in Code

```typescript
import { VaultService } from './services/vault.service';

// Read secret
const secret = await this.vaultService.readSecret('my-secret');

// Write secret
await this.vaultService.writeSecret('my-secret', { key: 'value' });

// List secrets
const secrets = await this.vaultService.listSecrets('');
```

## Database Configuration

Database: **Mysql**
Database Name: **testdb7**

### Setup

1. Configure database connection in `.env`:
```bash
DB_HOST=localhost
DB_PORT=3306
DB_NAME=testdb7
DB_USER=root
DB_PASSWORD=password
```

### Usage

```typescript
import { DatabaseService } from './services/database.service';

// Execute query
const results = await this.databaseService.query('SELECT * FROM users');
```

## Build

```bash
npm run build
```

Build artifacts will be stored in the `dist/` directory.

## Running Tests

```bash
npm test
```

## Repository

- **GitHub:** https://github.com/tossapol-rit/angular7

## CI/CD

This project uses GitHub Actions for continuous integration:

### Workflows:
- **CI**: Runs on every push to main branch
  - Install dependencies
  - Lint code
  - Build application
  - Run tests

- **Initialize Vault Secrets**: Manual workflow only
  - ⚠️ Will fail if Vault is not publicly accessible
  - Use local `vault-init.sh` script instead for localhost Vault

### First-time Setup:
After the first push, the CI might fail. To fix:
1. Run `npm install` locally
2. Commit `package-lock.json` if generated
3. Push again
