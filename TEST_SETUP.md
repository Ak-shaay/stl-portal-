## Test Database Setup

This project uses the `stl_ioir.sql` dump as the **canonical test database** schema and seed data.

### Prerequisites

- **MySQL or MariaDB** running locally
- A user with permission to create databases and import dumps

### 1. Create the test database

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS stl_ioir CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
```

Adjust the user (`root`) and connection options as needed for your local environment.

### 2. Import `stl_ioir.sql`

From the project root (where `stl_ioir.sql` lives), run:

```bash
mysql -u root -p stl_ioir < stl_ioir.sql
```

This will create all tables and insert sample data for local testing.

### 3. Configure environment for local testing

In your `.env` file (or environment configuration), point the app at the `stl_ioir` database:

```bash
DATABASE_URL=mysql://root:your_password@localhost:3306/stl_ioir
JWT_SECRET=test-secret-key-change-in-production
NODE_ENV=development
```

Update `your_password` and any other values as appropriate for your machine.

