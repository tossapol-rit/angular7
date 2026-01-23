export const environment = {
  production: false,
  appName: 'angular7',
  vault: {
    address: 'http://localhost:8200',
    token: '',
    secretPath: 'secret/data/apps/angular7'
  },
  
  database: {
    type: 'mysql',
    host: process.env['DB_HOST'] || 'localhost',
    port: parseInt(process.env['DB_PORT'] || '3306'),
    database: 'testdb7',
    username: process.env['DB_USER'] || 'root',
    password: process.env['DB_PASSWORD'] || 'root'
  }
  
};
