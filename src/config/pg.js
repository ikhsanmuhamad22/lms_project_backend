import { Pool } from "pg";
const pool = new Pool({
  host: process.env.HOST_DB,
  user: process.env.USER_DB,
  password: process.env.PASSWORD_DB,
  database: process.env.DB_NAME,
  port: process.env.PORT_DB,
});

export default pool;
