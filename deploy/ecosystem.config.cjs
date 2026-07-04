// PM2 ecosystem config untuk Portal MUSCAB II PERADI SAI Medan
// Referensi: https://pm2.keymetrics.io/docs/usage/application-declaration/

const path = require("path");
const dotenv = require("dotenv");

const envFile = path.resolve("/var/www/peradi/.env");
const env = dotenv.config({ path: envFile }).parsed || {};

module.exports = {
  apps: [
    {
      name: "peradi-api",
      script: path.resolve("/var/www/peradi/artifacts/api-server/dist/index.mjs"),
      interpreter: "node",
      interpreter_args: "--enable-source-maps",

      // Env variables
      env: {
        NODE_ENV: "production",
        PORT: env.PORT || "8080",
        DATABASE_URL: env.DATABASE_URL,
        SESSION_SECRET: env.SESSION_SECRET,
        ADMIN_USERNAME: env.ADMIN_USERNAME,
        ADMIN_PASSWORD: env.ADMIN_PASSWORD,
      },

      // Cluster mode — 1 instance (bisa dinaikkan jika server punya banyak CPU)
      instances: 1,
      exec_mode: "fork",

      // Auto restart on crash
      autorestart: true,
      watch: false,
      max_memory_restart: "512M",

      // Logging
      out_file: "/var/log/peradi/out.log",
      error_file: "/var/log/peradi/error.log",
      log_date_format: "YYYY-MM-DD HH:mm:ss",
      merge_logs: true,

      // Graceful shutdown
      kill_timeout: 5000,
      listen_timeout: 10000,
    },
  ],
};
