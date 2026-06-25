require("dotenv").config();
const app = require("./app");
const admin = require("firebase-admin");
const parser = require("body-parser");


const port = process.env.PORT || 2020;

const server = app.listen(port, "0.0.0.0", () => {
  console.log(`Server running on port ${port}`);
});

function shutdown(signal) {
  console.log(`${signal} received. Shutting down gracefully.`);
  server.close(() => process.exit(0));
}

process.on("SIGTERM", () => shutdown("SIGTERM"));
process.on("SIGINT", () => shutdown("SIGINT"));
